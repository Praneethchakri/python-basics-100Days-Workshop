import math;
import requests;
import myUtils;


def factorial(n):
    if n == 0 or n == 1:
        return 1
    return factorial(n - 1) * n


print(factorial(5))


def fibinocis(n):
    if n == 0 or n == 1:
        return n
    return fibinocis(n - 1) + fibinocis(n - 2)


print(fibinocis(5))


def sum_of_digits(n):
    if n == 0:
        return 0
    return (n % 10) + sum_of_digits(n // 10)


print(sum_of_digits(7532))


def squarRoot(n):
    return math.sqrt(n)


print(squarRoot(144))


def trignaMetry(string, n):
    val = getattr(math, string)(math.radians(n))
    return val


print(trignaMetry("sin", 30))


def getGitData():
    a = requests.get("https://api.github.com")
    return a.json()


print(getGitData())


def increment():
    i = 0
    i += 1
    print(i)


increment()
increment()
increment()
increment()


def multiply(a, b):
    '''
    Use this method to do mulplication of numbers
    :param a: int number
    :param b: int number
    :return: multplication of a and b as a result , could be integer or floating number
    '''
    return a * b


print(multiply(5, 4))
help(multiply)


def safe_division(a, b):
    if b == 0:
        return f"Cannot division by Zero ,as b is {b}"
    else:
        c = a / b
        return c


print(safe_division(2, 0))


print(myUtils.evenOddCheckr(2))