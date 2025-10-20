syms th1 th2 th1dot th2dot m1 m2 a1 a2 g real
PosC1 = [a1*cos(th1);
         a1*sin(th2);
         0];
PosC2 = [a1*cos(th1) + a2*cos(th1+th2);
         a1*sin(th1) + a2*sin(th1+th2);
         0];
VelC1 = [-a1*sin(th1)*th1dot;
        a1*cos(th2)*th2dot;
        0];

VelC2 = [- a2*sin(th1 + th2)*(th1dot + th2dot) - a1*sin(th1)*th1dot;
           a2*cos(th1 + th2)*(th1dot + th2dot) + a1*cos(th1)*th1dot;
           0];

KE = (1/2)*(m1*(VelC1')*(VelC1) + m2*(VelC2')*(VelC2));
PE = m1*g*PosC1(2) + m2*g*PosC2(2);

L = KE - PE;

dL_dth1 = diff(L, th1);
dL_dth2 = diff(L, th2);

dL_dth1dot = diff(L, th1dot);
dL_dth2dot = diff(L, th2dot);


