%6DOF Kinematic Chain

function[FTT]=Fkin_FinalKC(n)
syms a1 a2 a3a a3b a4 a5 a6 a7 a8
syms al1 al2 al3a al3b al4 al5 al6 al7 al8
syms d1 d2 d3a d3b d4 d5 d6 d7 d8
syms th1 th2 th3a th3b th4 th5 th6 th7 th8

a=[a1 a2 a3a a3b a4 a5 a6 a7 a8];
al=[al1 al2 al3a al3b al4 al5 al6 al7 al8];
d=[d1 d2 d3a d3b d4 d5 d6 d7 d8];
th=[th1 th2 th3a th3b th4 th5 th6 th7 th8];

FTT=eye(4);
for p=1:n
    A=[cos(th(1,p)),    -sin(th(1,p))*cos(al(1,p)),     sin(th(1,p))*sin(al(1,p)),      a(1,p)*cos(th(1,p));
       
       sin(th(1,p)),    cos(th(1,p))*cos(al(1,p)),      -cos(th(1,p))*sin(al(1,p)),     a(1,p)*sin(th(1,p));
       
       0,               sin(al(1,p)),                   cos(al(1,p)),                   d(1,p);
       
       0,               0,                              0,                              1];

    FTT=simplify(FTT*A);
end