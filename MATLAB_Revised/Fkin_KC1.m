% Kinematic chain 1
function[FTT]=Fkin_KC1(n)
syms a1 a2 a3a al1 al2 al3a d1 d2 d3a th1 th2 th3a
al=[al1, al2, al3a];
a=[a1, a2, a3a];
th=[th1, th2, th3a];
d=[d1, d2, d3a];
FTT=eye(4);
for p=1:n
    A=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];

    FTT=simplify(FTT*A);
end