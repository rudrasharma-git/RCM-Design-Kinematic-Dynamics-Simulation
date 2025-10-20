syms a4a a4 a5 a6 a7 a8 al4a al4 al5 al6 al7 al8 d4a  d4 d5 d6 d7 d8 th4a th4 th5 th6 th7 th8 
[FTT]=KC4a_8(6);
a4=0; a6=0; al4a=0; al4=deg2rad(-90); al5=0; al6=deg2rad(90); al7=deg2rad(90); al8=0; d4a=0; d4=0; d7=0; d8=0; th4=deg2rad(-(90-th4)); th5=0;
KC4ato8= subs(FTT);
KC4ato8= simplify(subs(FTT));

KC0to4a= [-cos(th1)*cos(th2i), cos(th1)*sin(th2i),  sin(th1), a2a*cos(th1)*cos(th2i);
 -cos(th2i)*sin(th1), sin(th1)*sin(th2i), -cos(th1), a2a*cos(th2i)*sin(th1);
         -sin(th2i),         -cos(th2i),         0,    a3a + a2a*sin(th2i);
                  0,                  0,         0,                      1];

KC0to8= KC0to4a * KC4ato8;
th2a=th2i;
%a8=a2a;
a2b=a4a;
th3ia=(pi/2)-th2a;
th3a=(pi/2)-th2a;
th4a=(pi/2)+th2a;
KC= subs(KC0to8);
KC= simplify(subs(KC0to8));

