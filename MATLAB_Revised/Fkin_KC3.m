% Kinematic Chain 3
function[FTT]=Fkin_KC3(n)
syms a2ib a3ia a4i al2ib al3ia al4i d2ib d3ia d4i th2ib th3ia th4i
al=[al2ib, al3ia, al4i];
a=[a2ib, a3ia, a4i];
d=[d2ib, d3ia, d4i];
th=[th2ib, th3ia, th4i];
FTT=eye(4);
for p=1:n
    A=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];
    FTT=simplify(FTT*A);
end
