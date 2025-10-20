syms t real
syms th1(t) th2(t) th1dot(t) th2dot(t) m1 m2 a1 a2 real

dL_dth1dot = m2*(a1*th1dot*cos(th1) + a2*cos(th1 + th2)*(th1dot + th2dot))*(a2*cos(th1 + th2) + a1*cos(th1)) + m2*(a1*th1dot*sin(th1) + a2*sin(th1 + th2)*(th1dot + th2dot))*(a2*sin(th1 + th2) + a1*sin(th1)) + a1^2*m1*th1dot*sin(th1)^2;
dL_dth2dot = a2*m2*sin(th1 + th2)*(a1*th1dot*sin(th1) + a2*sin(th1 + th2)*(th1dot + th2dot)) + a1^2*m1*th2dot*cos(th2)^2 + a2*m2*cos(th1 + th2)*(a1*th1dot*cos(th1) + a2*cos(th1 + th2)*(th1dot + th2dot));

d_dL_dth1dot_dt = diff(dL_dth1dot, t);
d_dL_dth2dot_dt = diff(dL_dth2dot, t);

rr_file = fopen('simple_diff','w');

fprintf(rr_file,'n1 = %s;\n', char(simplify(d_dL_dth1dot_dt)));
fprintf(rr_file,'n2 = %s;\n', char(simplify(d_dL_dth2dot_dt)));
fclose(rr_file);

