syms a1i a2i a3i a1ii a4 al1i al2i al3i al1ii al4 th1i th2i th3i th12 th4 d1i d2i d3i d1ii d4
[FTT]=Fkin_pgram(3);
d1i=0; d2i=0; d3i=0; d1ii=0; d4=0;
al1i=0; al2i=0; al3i=0; al1ii=0; al4=0;
th4=0;
KC0to3i = subs(FTT);
KC0to3i = simplify(subs(FTT));

KC3ito4 = [1, 0, 0, a4;
           0, 1, 0, 0;
           0, 0, 1, 0;
           0, 0, 0, 1];

KC0to4 = KC0to3i* KC3ito4;
a2i=a1ii;
a3i=a1i;
th3i=(pi-th12+th1i);
th2i=(th12-th1i);
KC = subs(KC0to4);
KC = simplify(subs(KC0to4));