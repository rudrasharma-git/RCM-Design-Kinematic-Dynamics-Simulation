% Kinematic Chain 4
syms a3b al3b d3b th3b
[FTT]=Fkin_KC4(1);
al3b=0; d3b=0; th3b=0;
KC3ato3b = subs(FTT);
KC3ato3b = simplify(subs(FTT));