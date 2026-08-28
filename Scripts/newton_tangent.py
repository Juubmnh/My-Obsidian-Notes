import math

def f(x):
    return (1 + math.exp(x)) / (1 - math.exp(x)) + x / 2
i = 2
j = 3

while True:
    t = f(i) - f(j)
    if t == 0:
        break
    k = j - f(j) * (i - j) / t
    print("%.16f" % k)
    if abs(j - k) < math.pow(10, -16):
        break
    else:
        i = j
        j = k

print("f(x) = %.32f" % f(j))
