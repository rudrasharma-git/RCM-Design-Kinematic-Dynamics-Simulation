function[FTT]=Fkinnn_pgram(n)
syms a1 a2a a2b a3a a4a al1 al2a al2b al3a al4a d1 d2a d2b d3a d4a th1 th2a th2b th3a th4a
al=[al1, al2a, al2b, al3a, al4a];
a=[a1, a2a, a2b, a3a, a4a];
th=[th1, th2a, th2b, th3a, th4a];
d=[d1, d2a, d2b, d3a, d4a];
FTT=eye(4);
for p=1:n
    A=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];
FTT=simplify(FTT*A);
end