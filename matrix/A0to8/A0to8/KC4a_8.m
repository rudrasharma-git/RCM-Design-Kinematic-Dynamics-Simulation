function[FTT]=KC4a_8(n)
syms a4a a4 a5 a6 a7 a8 al4a al4 al5 al6 al7 al8 d4a d4 d5 d6 d7 d8 th4a th4 th5 th6 th7 th8 
al=[al4a, al4, al5, al6, al7, al8];
a=[a4a, a4, a5, a6, a7, a8];
d=[d4a, d4, d5, d6, d7, d8];
th=[th4a, th4, th5, th6, th7, th8];

FTT=eye(4);
for p=1:n
    A=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];
    FTT=simplify(FTT*A);
end
