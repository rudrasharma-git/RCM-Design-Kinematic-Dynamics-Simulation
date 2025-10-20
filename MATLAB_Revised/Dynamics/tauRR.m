syms th1 th2 th1dot th2dot th1ddot th2ddot a1 a2 m1 m2 g real

d_dL_dth1dot_dt = (a1^2*m1* th1ddot)/2 + a1^2*m2* th1ddot + a2^2*m2* th1ddot + a2^2*m2*th2ddot - (a1^2*m1*cos(2*th1)* th1ddot)/2 + 2*a1*a2*m2*cos(th2)* th1ddot + a1*a2*m2*cos(th2)*th2ddot + a1^2*m1*sin(2*th1)*th1dot*th1dot - 2*a1*a2*m2*sin(th2)*th1dot*th2dot - a1*a2*m2*sin(th2)*th2dot*th2dot;

d_dL_dth2dot_dt = a2^2*m2* th1ddot + a2^2*m2*th2ddot + a1^2*m1*cos(th2)^2*th2ddot + a1*a2*m2*cos(th2)* th1ddot - a1*a2*m2*sin(th2)*th1dot*th2dot - 2*a1^2*m1*cos(th2)*sin(th2)*th2dot*th2dot;

dL_dth1 = a1^2*m1*th1dot^2*cos(th1)*sin(th1) - g*m2*(a2*cos(th1 + th2) + a1*cos(th1));

dL_dth2 = a2*m2*cos(th1 + th2)*(a1*th1dot*sin(th1) + a2*sin(th1 + th2)*(th1dot + th2dot))*(th1dot + th2dot) - a1*g*m1*cos(th2) - a1^2*m1*th2dot^2*cos(th2)*sin(th2) - a2*m2*sin(th1 + th2)*(a1*th1dot*cos(th1) + a2*cos(th1 + th2)*(th1dot + th2dot))*(th1dot + th2dot) - a2*g*m2*cos(th1 + th2);

tau1 = d_dL_dth1dot_dt - dL_dth1;
tau2 = d_dL_dth2dot_dt - dL_dth2;

T1 = simplify(tau1);
T2 = simplify(tau2);
