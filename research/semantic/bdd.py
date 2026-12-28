"""Exact reduced ordered Boolean decision diagrams using the Python standard library."""
from functools import lru_cache


class BDD:
    def __init__(self, max_nodes=250_000, max_steps=2_000_000):
        # A terminal's index compares after any input slot.
        self.nodes = [(float('inf'), 0, 0), (float('inf'), 1, 1)]
        self.unique = {}
        self.max_nodes = max_nodes
        self.steps = max_steps
        self.apply = lru_cache(maxsize=300_000)(self._apply)
        self.neg = lru_cache(maxsize=300_000)(self._neg)

    def node(self, level, low, high):
        if low == high:
            return low
        key = (level, low, high)
        prior = self.unique.get(key)
        if prior is not None:
            return prior
        assert level < min(self.nodes[low][0], self.nodes[high][0])
        u = len(self.nodes)
        if u >= self.max_nodes:
            raise RuntimeError('BDD node limit')
        self.nodes.append(key)
        self.unique[key] = u
        return u

    def var(self, level):
        return self.node(level, 0, 1)

    def _neg(self, u):
        if u < 2:
            return 1 - u
        i, l, h = self.nodes[u]
        return self.node(i, self.neg(l), self.neg(h))

    def _apply(self, op, u, v):
        self.steps -= 1
        if self.steps < 0:
            raise RuntimeError('BDD step limit')
        if u > v:
            return self.apply(op, v, u)
        if op == 'and':
            if u == 0:
                return 0
            if u == 1 or u == v:
                return v
        elif op == 'or':
            if u == 1:
                return 1
            if u == 0 or u == v:
                return v
        elif op == 'iff':
            if u == v:
                return 1
            if u == 0:
                return self.neg(v)
            if u == 1:
                return v
        else:
            raise ValueError(op)
        i, a, b = self.nodes[u]
        j, c, d = self.nodes[v]
        if i < j:
            c = d = v
        if i > j:
            a = b = u
        return self.node(min(i, j), self.apply(op, a, c), self.apply(op, b, d))

    def fold(self, op, terms):
        assert op in ('and', 'or')
        u = int(op == 'and')
        for v in terms:
            u = self.apply(op, u, v)
            if u == int(op == 'or'):
                return u
        return u

    def quantify(self, u, low, high, op):
        """Eliminate all variables in the half-open interval [low,high)."""
        @lru_cache(None)
        def visit(x):
            i, a, b = self.nodes[x]
            if i >= high:
                return x
            a, b = visit(a), visit(b)
            if i < low:
                return self.node(i, a, b)
            return self.apply(op, a, b)
        return visit(u)

    def eval(self, u, bits):
        while u >= 2:
            i, lo, hi = self.nodes[u]
            u = hi if bits[i] else lo
        return u

    def separate(self, u, v, n):
        """Find the lexicographically first distinguishing assignment."""
        assert u != v
        bits = [0]*n
        while u >= 2 or v >= 2:
            i, a, b = self.nodes[u]
            j, c, d = self.nodes[v]
            if i < j:
                c = d = v
            if i > j:
                a = b = u
            if a == c:
                bits[min(i, j)] = 1
                u, v = b, d
            else:
                u, v = a, c
            assert u != v
        return bits

    def count(self, root, n):
        """Count exactly the satisfying assignments on all n public slots."""
        @lru_cache(None)
        def visit(u, level):
            if u < 2:
                return u << (n-level)
            i, a, b = self.nodes[u]
            assert level <= i < n
            return (visit(a, i+1) + visit(b, i+1)) << (i-level)
        return visit(root, 0)
