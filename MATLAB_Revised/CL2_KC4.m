% Closed loop 2, KC mapping 3b on 0
syms a1 a2 a3a al1 al2 al3a d1 d2 d3a th1 th2 th3a
syms a3b al3b d3b th3b
KC0to3b = KC0to3a*KC3ato3b;
KC0to3b = simplify(KC0to3b);