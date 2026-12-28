"""Exact Boolean semantics for a bounded fragment of Lean-elaborated study items.

An integer denotes an ROBDD node. A tuple (arity, values) denotes an
extensional Boolean function or predicate. All argument lists use false-first
lexicographic rows. Only the public R table may internally reorder its slots.
"""
from itertools import product
from bdd import BDD


def shape(typ):
    """Return (# Bool arguments, result type), or None for propositions/other syntax."""
    n = 0
    while isinstance(typ,list) and len(typ)==3 and typ[:2]==['f','Bool']:
        n += 1
        typ = typ[2]
    return (n,typ) if typ in ('Bool','Prop') else None


def _bits(n):
    return product((0,1), repeat=n)


def _index(bits):
    i = 0
    for bit in bits:
        i = i*2 + bit
    return i


def _atom(x):
    if type(x) is not int:
        raise ValueError('Expected a Boolean value or proposition')
    return x


class Semantics:
    def __init__(self, m, first=False, has_s=False, max_nodes=250000, max_steps=2000000):
        if not (1 <= m <= 5):
            raise ValueError('Expected one to five inputs')
        self.m, self.first, self.has_s = m, first, has_s
        self.bdd = BDD(max_nodes,max_steps)
        self.calls = max_steps
        ns = 2 if has_s else 0
        self.n = ns + (1 << (m+1))
        self.s = list(range(ns))
        self.r = [ns+_index(x[1:]+x[:1] if first else x) for x in _bits(m+1)]
        self.environment = [(m+1,tuple(self.bdd.var(k) for k in self.r))]
        if has_s:
            self.environment.append((1,tuple(self.bdd.var(k) for k in self.s)))

    def close(self):
        self.bdd.neg.cache_clear()
        self.bdd.apply.cache_clear()

    def _table(self, f, args):
        if not isinstance(f,tuple) or len(args) > f[0]:
            raise ValueError('Invalid predicate or function application')
        if len(args) < f[0]:
            remaining = f[0] - len(args)
            return (remaining, tuple(self._table(f,args+list(row)) for row in _bits(remaining)))
        values = f[1]
        if all(a < 2 for a in args):
            return values[_index(args)]
        # Symbolic table lookup, e.g. R x (w x) inside an existential over w.
        b = self.bdd
        for a in reversed(args):
            if a < 2:
                values = values[a::2]
            else:
                values = [b.apply('or',b.apply('and',b.neg(a),lo),b.apply('and',a,hi))
                          for lo,hi in zip(values[0::2],values[1::2])]
        return values[0]

    def _binder(self, op, dom, body, env, i):
        typ = shape(dom)
        if typ is None:
            if op != 'and':
                raise ValueError('Unsupported existential domain')
            # Pi with proposition domain is implication. Any attempt to
            # inspect the proof parameter is rejected.
            left = _atom(self._expr(dom,env,i))
            right = _atom(self._expr(body,env+[None],i))
            return self.bdd.apply('or',self.bdd.neg(left),right)
        arity = typ[0]
        if arity == 0:
            return self.bdd.apply(op,*[_atom(self._expr(body,env+[x],i)) for x in (0,1)])
        if arity > 6 or i+(1<<arity) > 192:
            raise RuntimeError('Bound function table exceeds configured limit')
        j = i+(1<<arity)
        f = (arity,tuple(self.bdd.var(k) for k in range(i,j)))
        u = _atom(self._expr(body,env+[f],j))
        return self.bdd.quantify(u,i,j,op)

    def _expr(self, e, env, i):
        self.calls -= 1
        if self.calls < 0 or len(env)>64:
            raise RuntimeError('Evaluation exceeds configured limit')
        if e in ('Bool.true','True'):
            return 1
        if e in ('Bool.false','False'):
            return 0
        if not isinstance(e,list) or not e:
            raise ValueError('Unknown atom '+str(e)[:100])
        if e[0]=='v' and len(e)==2:
            index = e[1]
            if type(index) is not int or not 0<=index<len(env) or env[-index-1] is None:
                raise ValueError('Free or dependent proof variable')
            return env[-index-1]
        if e[0]=='f' and len(e)==3:
            return self._binder('and',e[1],e[2],env,i)
        if e[0]!='a' or not 3<=len(e)<=8:
            raise ValueError('Malformed expression '+str(e)[:100])
        head = e[1]
        arg = lambda k:_atom(self._expr(e[k],env,i))
        if isinstance(head,list):
            return self._table(self._expr(head,env,i),[arg(j) for j in range(2,len(e))])
        if head=='Exists' and len(e)==4 and e[3][:2]==['l',e[2]]:
            return self._binder('or',e[2],e[3][2],env,i)
        if head in ('And','Or','Iff') and len(e)==4:
            return self.bdd.apply(head.lower(),arg(2),arg(3))
        if head in ('Eq','Ne') and len(e)==5 and e[2] in ('Bool','Prop'):
            u = self.bdd.apply('iff',arg(3),arg(4))
            return u if head=='Eq' else self.bdd.neg(u)
        if head in ('Eq','Ne') and len(e)==5 and shape(e[2]) is not None:
            # Function extensionality and propositional extensionality.
            l, r = (self._expr(e[k],env,i) for k in (3,4))
            if not isinstance(l,tuple) or not isinstance(r,tuple) or l[0]!=r[0] or l[0]!=shape(e[2])[0]:
                raise ValueError("Invalid function equality")
            u = self.bdd.fold('and',(self.bdd.apply('iff',a,b) for a,b in zip(l[1],r[1])))
            return u if head=='Eq' else self.bdd.neg(u)
        if head=='Not' and len(e)==3:
            return self.bdd.neg(arg(2))
        raise ValueError('Unsupported operation '+str(head)[:100])

    def root(self, ast):
        """Compile a complete item definition, including all public binders."""
        for arity,_ in self.environment:
            if not isinstance(ast,list) or len(ast)!=3 or ast[0]!='l' or shape(ast[1]) != (arity,'Prop'):
                raise ValueError('Public parameter signature differs from the reference')
            ast = ast[2]
        return _atom(self._expr(ast,list(self.environment),self.n))

    def bits(self, R, S):
        out = [0]*self.n
        for k, row in zip(self.r,_bits(self.m+1)):
            out[k] = int(R(*row))
        for k in self.s:
            out[k] = int(S(k))
        return out

    def coordinate(self, u, negative=False):
        def check(j):
            def r(*row):
                x,y = (row[1:],row[0]) if self.first else (row[:-1],row[-1])
                return (x[j]==y) != negative
            return str(self.bdd.eval(u,self.bits(r,lambda _:True)))
        return ''.join(map(check,range(self.m)))

    def constants(self, u):
        return ''.join(str(self.bdd.eval(u,self.bits(lambda *row:b,lambda _:False))) for b in (0,1))

    def difference(self, u, v):
        if u == v:
            return dict(equivalent=True,R=None,S=None,gold_truth=None,candidate_truth=None)
        bits = self.bdd.separate(u,v,self.n)
        a,b = self.bdd.eval(u,bits),self.bdd.eval(v,bits)
        assert a!=b
        table = lambda indices:''.join(str(bits[i]) for i in indices)
        return dict(equivalent=False,R=table(self.r),S=table(self.s) if self.has_s else None,
                    gold_truth=a,candidate_truth=b)


def compare(gold_ast, candidate_ast, m, first=False, has_s=False, max_nodes=250000, max_steps=2000000):
    """Return equivalence or a separating interpretation for two Lean-elaborated definitions.

    m is the number of input variables. first selects the *reference* witness
    slot as first or last, purely as an internal BDD ordering heuristic.
    has_s indicates a second public unary predicate. R and S strings, when
    provided, retain the original argument order and use false-first rows.
    A limit, timeout or unsupported input is an abstention, never a difference.
    """
    sem = Semantics(m,first,has_s,max_nodes,max_steps)
    try:
        return sem.difference(sem.root(gold_ast),sem.root(candidate_ast))
    finally:
        sem.close()


def evaluate(ast, m, has_s, R, S=None, max_nodes=250000, max_steps=2000000):
    """Truth (0/1) at a given interpretation, with false-first lexicographic truth strings.

    R has exactly 2**(m+1) bits, S two bits if has_s else None.
    This version fixes public predicates before evaluating the formula.
    """
    sem = Semantics(m,False,has_s,max_nodes,max_steps)
    try:
        def table(n,s):
            if type(s) is not str or len(s)!=(1<<n) or not set(s)<=set('01'):
                raise ValueError('Invalid predicate table')
            return (n,tuple(map(int,s)))
        sem.environment = [table(m+1,R)]
        if has_s:
            sem.environment.append(table(1,S))
        elif S is not None:
            raise ValueError('Unexpected second predicate')
        return sem.root(ast)
    finally:
        sem.close()
