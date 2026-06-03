from sympy import symbols, solve, simplify, im, re, I

z = symbols('z')
equation = z**3 - ( 4 - 11*I)*z**2 -(22 + 30*I)*z + 68 + 54*I

# Q1
print(simplify(equation.subs(z, 2 + I)) == 0)

# Q2
solutions = solve(equation, z)
print('\n', solutions)

# Q3
solutions_complex = sorted([complex(re(sol), im(sol)) for sol in solutions], key=lambda x : x.imag)

zA, zB, zC = solutions_complex[2], solutions_complex[1], solutions_complex[0]
print('\n', zA, zB, zC)

# Q4
zD = 2 * zC - zB
print('\n', zD)

# Q5
AB = abs(zA - zB)
AC = abs(zA - zC)
BC = abs(zB - zC)

is_right_triangle = (
    abs(AC**2 - AB**2 - BC**2) < 1e-10 or
    abs(AB**2 - AC**2 - BC**2) < 1e-10 or
    abs(BC**2 - AB**2 - AC**2) < 1e-10
)

if is_right_triangle:
    print("ce triangle est rectangle : ", is_right_triangle)
else:
    print("ce triangle n'est pas rectangle : ", is_right_triangle)
    
# Q6
coords = [(zA.real, zA.imag), (zB.real, zB.imag), (zC.real, zC.imag), (zD.real, zD.imag)]
aire_surface = abs(sum(coords[i][0] * coords[(i+1)%4][1] - coords[(i+1)%4][0] * coords[i][1] for i in range(4)))/2

print("l'aire de la surface de ce quadrilatere est : ", aire_surface)# Revise le Jour 3
