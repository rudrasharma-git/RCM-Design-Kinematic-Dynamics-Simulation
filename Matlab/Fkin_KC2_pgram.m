% Closed loop 1, includes Kinematic chain 1 and Kinematic chain 2
function[FTT]=Fkin_KC2_pgram(n)
syms a1i a2i a3ia al1i al2i al3ia d1i d2i d3ia th1i th1 th2i th3ia
al=[al1i, al2i, al3ia];
a=[a1i, a2i, a3ia];
th=[th1i, th2i, th3ia];
d=[d1i, d2i, d3ia];
FTT=eye(4);
for p=1:n
    A=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];

    FTT=simplify(FTT*A);
end