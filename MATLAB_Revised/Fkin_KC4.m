% Kinematic Chain 4
function[FTT]=Fkin_KC4(n)
syms a3b al3b d3b th3b
al=[al3b];
a=[a3b];
d=[d3b];
th=[th3b];
FTT=eye(4);
for p=1:n
    A=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];
    FTT=simplify(FTT*A);
end
