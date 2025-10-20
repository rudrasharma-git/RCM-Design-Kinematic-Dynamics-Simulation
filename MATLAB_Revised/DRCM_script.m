%DRCM to BASE
syms a1 a2 a3a al1 al2 al3a d1 d2 d3a th1 th2 th3a
syms a3b al3b d3b th3b
syms ar alr dr thr
%syms 
syms a1i a2ia al1i al2ia d1i d2ia th1i th2ia

[FTT]=Fkin_DRCM(1);

alr = 0; dr = 0; thr = 0;

%constraints
th2ia_expr = atan((a2 * cos(th2)) / (d1 - a2 * sin(th2))) + asin((a3a^2 - a2ia^2 - (a2^2 * cos(th2)^2 + (d1 - a2 * sin(th2))^2)) / (2 * a2ia * sqrt(d1^2 - 2 * a2 * d1 * sin(th2) + a2^2)));

th3a_expr = atan((d1 + a2ia * sin(th2ia) - a2 * sin(th2)) / (a2ia * cos(th2ia) - a2 * cos(th2))) - th2;

%real values
%th1 = 0; th2 = 0;
%d1 = 50; a2ia = 125; a2 = 125; a3a = 50; a3b = 150; ar = 125;


KC3btoRCM = subs(FTT);
KC3btoRCM = simplify(subs(FTT));

MDRCM = KC0to3b*KC3btoRCM;

MDRCM = subs(MDRCM, th3a, th3a_expr);
MDRCM = subs(MDRCM, th2ia, th2ia_expr);
MDRCM = subs(MDRCM, [th1, th2, d1, a2ia, a2, a3a, a3b, ar], [0, 0, 50, 125, 125, 50, 150, 125]);


MDRCM = simplify(MDRCM);
DRCM = simplify(MDRCM);

