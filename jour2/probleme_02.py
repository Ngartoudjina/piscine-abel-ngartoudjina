from scipy.stats import hypergeom

N = 200
K = 120
n = 3

loi = hypergeom(N, K, n)

# Q1 : P(X = 3)
print(f"\n P(X = 3) : {loi.pmf(3) : .4f}")

# Q2 : P(X = 2)
print(f"\n P(X = 2) : {loi.pmf(2) : .4f}")

# Q3 : E(X) et V(X)
print("\n la moyenne E(X) est : ", loi.mean())
print("\n la variance V(X) est : ", loi.var())

# Q4 : P(X >= 2)
print(f"\n P(X >= 2) : {loi.pmf(2) + loi.pmf(3) : .4f}")