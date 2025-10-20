function[FTT]=KC0_3ib(n)
syms a1 a2i a3ia a3ib al1 al2i al3ia al3ib d1 d2i d3ia d3ib th1 th2i th3ia th3ib
al=[al1, al2i, al3ia, al3ib];
a=[a1, a2i, a3ia, a3ib];
d=[d1, d2i, d3ia, d3ib];
th=[th1, th2i, th3ia, th3ib];

FTT=eye(4);
for p=1:n
    A=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];
    FTT=simplify(FTT*A);
end
