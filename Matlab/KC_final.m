syms a1 a2a a2b a3a a4a al1 al2a al2b al3a al4a d1 d2a d2b d3a d4a th1 th2a th2b th3a th4a
[FTT]=Fkinnn_pgram(5);
a1=0; al1= deg2rad(90); al2a=0; al2b=0; al3a=0; al4a=0; d1=0; d2a=0; d2b=0; d3a=0; d4a=0;th2b=0;
%th2=th2i;
a2b=a4a;
th3ia= (pi/2)-th2a;
th3a= (pi/2)-th2a;
th4a= (pi/2)+th2a;
KC0to4a = subs(FTT);
KC0to4a = simplify(subs(FTT));