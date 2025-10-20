%6DOF Kinematic Chain

syms a1 a2 a3a a3b a4 a5 a6 a7 a8
syms al1 al2 al3a al3b al4 al5 al6 al7 al8
syms d1 d2 d3a d3b d4 d5 d6 d7 d8
syms th1 th2 th3a th3b th4 th5 th6 th7 th8 
syms e

[FTT]=Fkin_FinalKC(9);

a1=0; a4=0; a6=0;
al1=deg2rad(90); al2=0; al3a=0; al3b=0; al4=deg2rad(-90); al5=0; al6=deg2rad(90); al7=deg2rad(90); al8=0;
d1=0; d2=0; d3a=0; d3b=0; d4=0; d7=0; d8=0;
th3b=0; th4=deg2rad(90-e); th5=0; 

KC3ato3ib = subs(FTT);
KC3ato3ib = simplify(subs(FTT));