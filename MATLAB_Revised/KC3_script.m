% Kinematic Chain 3
syms a2ib a3ia a4i al2ib al3ia al4i d2ib d3ia d4i th2ib th3ia th4i
[FTT]=Fkin_KC3(3);
al2ib=0; al3ia=0; al4i=0; d2ib=0; d3ia=0; d4i=0; th2ib=0;
KC2ibto4i = subs(FTT);
KC2ibto4i = simplify(subs(FTT));
