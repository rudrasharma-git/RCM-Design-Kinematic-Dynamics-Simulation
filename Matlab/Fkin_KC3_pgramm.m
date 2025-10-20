function[FTT]=Fkin_KC3_pgramm(n)
syms a2b a3a a4a al2b al3a al4a d2b d3a d4a th2b th3a th4a
al=[al2b, al3a, al4a];
a=[a2b, a3a, a4a];
d=[d2b, d3a, d4a];
th=[th2b, th3a, th4a];
FTT=eye(4);
for p=1:n
    A=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];
    FTT=simplify(FTT*A);
end
