syms a3ib a4 a5 a6 a7 a8 al3ib al4 al5 al6 al7 al8 d3ib d4 d5 d6 d7 d8 th3ib th4 th5 th6 th7 th8
[FTT]=KC3ib_8(6);
a4=0; a6=0; al3ib=0; al4=deg2rad(-90);al5=0; al6=deg2rad(90); al7=deg2rad(90); al8=0; d3ib=0; d4=0; d7=0; d8=0; th3ib=0;
th4=deg2rad(-(90-th4)); th5=0; 
KC3ibto8 = subs(FTT);
KC3ibto8 = simplify(subs(FTT));

KC0to3ib= [0, -cos(th1),  sin(th1),      a2i*cos(th1)*cos(th2i);
           0, -sin(th1), -cos(th1),      a2i*cos(th2i)*sin(th1);
           1,         0,         0, a3ia + a3ib + a2i*sin(th2i);
           0,         0,         0,                           1];

KC0to8 = KC0to3ib * KC3ibto8;
KCC = subs(KC0to8);
KCC = simplify(subs(KC0to8));