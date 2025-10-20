clc;
clear all;
clf;

syms alpha d a theta
syms th1 th2 a1 a2 real
N = 3; %number of joints
DHTABLE = [0,0,th1,0;
           0,a1,th2,0;
           0,a2,0,0;];
%arm matrix
TDH = [cos(theta),               -sin(theta),               0,               a;
       
       sin(theta)*cos(alpha),    cos(theta)*cos(alpha),     -sin(alpha),     -d*sin(alpha);
       
       sin(theta)*sin(alpha),    cos(theta)*sin(alpha),      cos(alpha),     d*cos(alpha);
       
       0,                        0,                          0,              1];

A = cell(1,N);

for i = 1:N
    alpha = DHTABLE(i,1);
    a = DHTABLE(i,2);
    theta = DHTABLE(i,3);
    d = DHTABLE(i,4);
    A{i} = subs(TDH);
end

disp('direct kinematics of manipulator ')
disp(['Number of joints N = ', num2str(N)])

T = eye(4);

for i = 1:N
    T = T*A{i};
    T = simplify(T);
end

%transformation matrix
T01 = A{1};
T12 = A{2};
T23 = A{3};

T0N = T;

%Position vector, output 0N position
p = simplify(T(1:3,4));

%orientation n = normal s = sliding a = approach vector
n = T(1:3,1);
s = T(1:3,2);
a = T(1:3,3);

% Velocity Kinematics, Individual rotation matrices and position vectors
R01 = A{1}(1:3,1:3);
P01 = A{1}(1:3,4);

R12 = A{2}(1:3,1:3);
P12 = A{2}(1:3,4);

R23 = A{3}(1:3,1:3);
P23 = A{3}(1:3,4);

syms th1dot th2dot real

%angular velocity 
w0 = [0;0;0];
w1 = R01'*(w0) + [0;0;th1dot];
w2 = R12'*(w1) + [0;0;th2dot];
w3 = R23'*(w2);
%end eff ang vel wrt base frame
w03 = R01*R12*R23*w3;

% Linear velocity propogation

v0 = [0;0;0];
v1 = R01'*(v0+cross(w0,P01));
v2 = R12'*(v1+cross(w1,P12));
v3 = R23'*(v2+cross(w2,P23));

%end eff lin vel wrt Base frame
v03 = simplify(R01*R12*R23* v3);

% Dynamic mode
% location of COM of links
syms lc1 lc2 real
Pc1 = [a1;0;0];
Pc2 = [a2;0;0];
% Inertial values and accelaration variables
syms m1 m2 g th1ddot th2ddot real
% Angular acc vectors
al0 = [0;0;0];
al1 = R01' * (al0 + cross(w0,[0;0;th1dot])) + [0;0;th1ddot];
al2 = R12' * (al1 + cross(w1,[0;0;th2dot])) + [0;0;th2ddot];
al3 = R23' * (al2);
% linear acc vectors
a0 = [0,g,0];
a1 = R01' * (a0+cross(al0,P01) + cross(w0,cross(w0,P01)));
a2 = R12' * (a1+cross(al1,P12) + cross(w1,cross(w1,P12)));
a3 = R23' * (a2+cross(al2,P23) + cross(w2,cross(w2,P23)));
% Linear acceleration of centre of mass of links
ac1 = a1 + cross(al1,Pc1) + cross(w1,cross(w1,Pc1));
ac2 = a2 + cross(al2,Pc2) + cross(w2,cross(w2,Pc2));
% inertial forces of the links
F1 = m1*ac1;
F2 = m2*ac2;
%Now inverse propagation
%end effector forces and moments
f3 = [0 ; 0 ;0 ];

n3 = [0;0;0];
% joint forces
f2 = R23*f3+F2;
f1 = R12*f2+F1;
f0 = R01*f1;a
% joint moments
n2 = R23 * n3 + cross(Pc2,F2) + cross(P23,R23*f3);% 
n1 = R12 * n2 + cross(Pc1,F1) + cross(P12,R12*f2);% 
n0 = R01 * n1 + cross(P01,R01);% *f1
%vector of inputs
tau1 = simplify(n1(3));
tau2 = simplify(n2(3));

M = equationsToMatrix([tau1;tau2],[th1ddot,th2ddot])
g = equationsToMatrix([tau1;tau2], [g])