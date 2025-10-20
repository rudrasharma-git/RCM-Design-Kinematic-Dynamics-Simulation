% Kinematic chain 2 
function[FTT]=Fkin_KC2(n)
syms a1i a2ia al1i al2ia d1i d2ia th1i th2ia 
a=[a1i, a2ia];
al=[al1i, al2ia];
d=[d1i, d2ia];
th=[th1i, th2ia];

FTT=eye(4);
for p=1:n
    A=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];

    FTT=simplify(FTT*A);
end