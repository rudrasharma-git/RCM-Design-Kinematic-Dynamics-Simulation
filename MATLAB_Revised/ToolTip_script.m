% TOOL TIP TO BASE

syms a4 a5 a6 a7 a8 al4 al5 al6 al7 al8 d4 d5 d6 d7 d8 th4 th5 th6 th7 th8
syms e

[FTT]=Fkin_TT(5);

a4=0; a6=0; 
al4=deg2rad(-90); al5=0; al6=deg2rad(90); al7=deg2rad(90); al8=0;
d4=0; d7=0; d8=0;
th4=-(deg2rad(90)-e); th5=0; 

KCRCMtoTT = subs(FTT);
KCRCMtoTT = simplify(subs(FTT));

MTT = KC3btoRCM*KCRCMtoTT;
MTT = simplify(MTT);