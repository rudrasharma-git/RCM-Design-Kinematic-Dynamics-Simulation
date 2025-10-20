% Kinematic chain 2
syms a1i a2ia al1i al2ia d1i d2ia th1i th2ia 
[FTT]=Fkin_KC2(2);
a1i=0; al1i=deg2rad(90); al2ia=0; d1i=(d1); d2ia=0;
KC0to2ia = subs(FTT);
KC0to2ia = simplify(subs(FTT));