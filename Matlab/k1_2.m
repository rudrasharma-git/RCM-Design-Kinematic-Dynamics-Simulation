clc; clear all; close all;

syms theta
Xrot = [1 0 0; 0 cos(theta) -sin(theta); 0 sin(theta) cos(theta)]
Yrot = [cos(theta) 0 sin(theta); 0 1 0; -sin(theta) 0 cos(theta)]
Zrot = [cos(theta) -sin(theta) 0; sin(theta) cos(theta) 0; 0 0 1]

syms theta1 theta2 theta3 l4 theta5 theta6
x1 = 1; x2 = 2; x3 = 0.5; z1 = 2; z2 = 1.5;
H1 = [subs(Zrot, theta, theta1) [0;0;0]; 0 0 0 1] 
H2 = [subs(Yrot, theta, theta2) [x1;0;z1]; 0 0 0 1]
H3 = [subs(Yrot, theta, theta3) [-x2;0;z2]; 0 0 0 1]
H4 = [subs(Yrot, theta, theta5)*subs(Xrot, theta, theta6) [l4;0;0]; 0 0 0 1]
H5 = [eye(3) [x3;0;0]; 0 0 0 1]

FK = H1*H2*H3*H4*H5

t1 = 20/180*pi;
t2 = 10/180*pi;
t3 = 5/180*pi;
length4 = 3;
t5 = 30/180*pi;
t6 = -20/180*pi;

FK_val = double(subs(FK,{theta1, theta2, theta3, l4, theta5, theta6},{t1, t2, t3, length4, t5, t6}))