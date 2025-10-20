function[FTT]=KC_1(n)
syms a1 a2i a3ia al1 al2i al3ia d1 d2i d3ia th1 th2i th3ia
al=[al1, al2i, al3ia];
a=[a1, a2i, a3ia];
d=[d1, d2i, d3ia];
th=[th1, th2i, th3ia];
FTT=eye(4);
for p=1:n
    A=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];
    FTT=simplify(FTT*A);
end