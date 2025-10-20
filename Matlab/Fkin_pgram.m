function[FTT]=Fkin_pgram(n)
syms a1i a2i a3i a1ii a4 al1i al2i al3i al1ii al4 th1i th2i th3i th12 th4 d1i d2i d3i d1ii d4
al=[al1i, al2i, al3i, al1ii, al4];
a=[a1i, a2i, a3i, a1ii, a4];
th=[th1i, th2i, th3i, th12, th4];
d=[d1i, d2i, d3i, d1ii, d4];
FTT=eye(4);
for p=1:n
    M=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];
    FTT=simplify(FTT*M);
end
