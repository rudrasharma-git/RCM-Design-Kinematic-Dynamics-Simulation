%KC 1 
syms a1 a2a al1 al2a d1 d2a th1 th2a
[FTT]=Fkin_pgram(2);
a1=0; d1=0; 
al1=deg2rad(90); al2a=0; d2a=0;
KC0to2a = subs(FTT);
KC0to2a = simplify(subs(FTT));

%KC2
syms a1i a2i a3ia al1i al2i al3ia d1i d2i d3ia th1i th1 th2i th3ia
[FTT]=Fkin_KC2_pgram(3)
a1i=0; al1i=deg2rad(90); al2i=0; d1i=(-d1i); d2i=0; al3ia=0; d3ia=0;
th1i=th1;
KC0to3ia = subs(FTT);
KC0to3ia = simplify(subs(FTT));

%KC3
syms a2b a3a a4a al2b al3a al4a d2b d3a d4a th2b th3a th4a
[FTT]=Fkin_KC3_pgramm(3);
al2b=0; al3a=0; al4a=0; d2b=0; d3a=0; d4a=0; th2b=0;
KC2bto4a = subs(FTT);
KC2bto4a = simplify(subs(FTT));

%KC4
syms a3ib al3ib d3ib th3ib
[FTT]=Fkin_KC4_pgramm(1);
al3ib=0; d3ib=0; th3ib=0;
KC3ib = subs(FTT);
KC3ib = simplify(subs(FTT));

%KC 0 to 4
syms th2
KC0to4 = KC0to2a*KC0to3ia*KC2bto4a;
%conditions
th2i=th2;
th3ia=((pi/2) - th2i);
th3a=((pi/2) - th2);
th4a=((pi/2) + th2);

KC = subs(KC0to4);
KC = simplify(subs(KC0to4));
