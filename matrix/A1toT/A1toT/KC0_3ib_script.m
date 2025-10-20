syms a1 a2i a3ia a3ib al1 al2i al3ia al3ib d1 d2i d3ia d3ib th1 th2i th3ia th3ib
[FTT]=KC0_3ib(4);
a1=0; al1=deg2rad(90); al2i=0; al3ia=0; al3ib=0; d1=0; d2i=0; d3ia=0; d3ib=0; th3ib=0;
th3ia=(pi/2)-th2i;
KC0to3ib= subs(FTT);
KC0to3ib= simplify(subs(FTT));