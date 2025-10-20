% Kinematic chain 1
syms a1 a2 a3a al1 al2 al3a d1 d2 d3a th1 th2 th3a
[FTT] = Fkin_KC1(3);
a1=0; al1=deg2rad(90); al2=0; al3a=0; d1=0; d2=0;  d3a=0;
th1i=th1;
KC0to3a = subs(FTT);
KC0to3a = simplify(subs(FTT));