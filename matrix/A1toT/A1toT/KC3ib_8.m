function[FTT]=KC3ib_8(n)
syms a3ib a4 a5 a6 a7 a8 al3ib al4 al5 al6 al7 al8 d3ib d4 d5 d6 d7 d8 th3ib th4 th5 th6 th7 th8
al=[al3ib, al4, al5, al6, al7, al8];
a=[a3ib, a4, a5, a6, a7, a8];
d=[d3ib, d4, d5, d6, d7, d8];
th=[th3ib, th4, th5, th6, th7, th8];

FTT=eye(4);
for p=1:n
    A=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];
    FTT=simplify(FTT*A);
end
