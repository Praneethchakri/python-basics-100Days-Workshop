#fibinociseries
# 0 1 1 2 3 5 8 13......
# 0 1 2 3 4 5 6 7

def fib(n):
    if (n == 0) or (n == 1):  # <- Base case of Recursion to initiate the recursion flow
        return n

    return fib(n-2) + fib(n-1)

# fib(3)+fib(4)
# fib(1)+fib(2)+fib(2)+fib(3)
# fib(1)+fib(0)+fib(1)+fib(0)+fib(1)+fib(3)
# fib(1)+fib(0)+fib(1)+fib(0)+fib(1)+fib(1)+fib(2)
# fib(1)+fib(0)+fib(1)+fib(0)+fib(1)+fib(1)+fib(0)+fib(1)
# 1+0+1+0+1+1+0+1
# 5



1+0+1+0+0+1



print(fib(5))
# fib(3)+ fib(4)
# fib(1)+fib(2)+fib(4)
# fib(1)+fib(2)+fib(2)+fib(3)
# fib(1)+fib(2)+fib(2)+fib(1)+fib(2)
# fib(1)+fib(0)+fib(1)+fib(0)+fib(1)+fib(1)+fib(0)+fib(1)
# 1     + 0    + 1    + 0    + 1    + 1    + 0    + 1



# fib(0) = 0
# fib(1) = 1
# fib(2) = fib(0) + fib(1)
# fib(3) = fib(1) + fib(2)
# fib(4) = fib(2) + fib(3)
# fib(5) = fib(3) + fib(4)
# fib(6) = fib(4) + fib(5)

# fib(n) = fib(n-2) + fib(n-1)

# Manual Iteration to understand the recursion method flow

# fib(6) = 8 , fib(4)+fib(5) as per the formula
fib(4) + fib(5)
# fib(2)+fib(3)+fib(5)
# fib(0)+fib(1)+fib(3)+fib(5)
# 0+1+fib(1)+fib(2)+fib(5)
# 0+1+1+fib(0)+fib(1)+fib(3)+fib(4)
# 0+1+1+0+1+fib(1)+fib(2)+fib(2)+fib(3)
# 0+1+1+0+1+1+fib(0)+fib(1)+fib(0)+fib(1)+fib(1)+fib(2)
# 0+1+1+0+1+1+0+1+0+1+1+fib(0)+fib(1)
# 0+1+1+0+1+1+0+1+0+1+1+0+1 = 8





