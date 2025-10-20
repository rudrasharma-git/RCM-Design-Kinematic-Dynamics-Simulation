syms t real
syms th1(t) th2(t) a1 a2 real

PosC1 = [a1*cos(th1);
         a1*sin(th2);
         0];
PosC2 = [a1*cos(th1) + a2*cos(th1+th2);
         a1*sin(th1) + a2*sin(th1+th2);
         0];

VelC1 = diff(PosC1, t);
VelC2 = diff(PosC2, t);