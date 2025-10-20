%% Dynamic Model of a 2-Link Manipulator Using Lagrangian Approach
% Clear workspace and command window
clear; clc;

%% Step 1: Define symbolic variables and parameters
% Define the joint variables and their time derivatives as symbolic variables.
syms q1 q2 dq1 dq2 ddq1 ddq2 real;  % Joint angles, velocities, and accelerations
syms m1 m2 L1 L2 lc1 lc2 I1 I2 g real; % m: masses, L: link lengths, lc: center-of-mass distances, I: inertias, g: gravity

% For many manipulators, we take lc1 = L1/2 and lc2 = L2/2.
% Uncomment these lines if desired:
% lc1 = L1/2;
% lc2 = L2/2;

%% Step 2: Compute the positions of the centers of mass (COM)
% For link 1 (rotates by q1):
x1 = lc1 * cos(q1);       % x-coordinate of COM for link 1
y1 = lc1 * sin(q1);       % y-coordinate of COM for link 1

% For link 2 (attached at the end of link 1 and rotates by q2 relative to link 1):
x2 = L1 * cos(q1) + lc2 * cos(q1 + q2);  % x-coordinate of COM for link 2
y2 = L1 * sin(q1) + lc2 * sin(q1 + q2);  % y-coordinate of COM for link 2

%% Step 3: Compute velocities of the centers of mass
% Differentiate positions with respect to time using the chain rule.
% Note: dq1 and dq2 represent time derivatives of q1 and q2.

% Velocity of COM for link 1:
v1x = diff(x1, q1)*dq1;
v1y = diff(y1, q1)*dq1;
v1_sq = simplify(v1x^2 + v1y^2);  % squared speed of link 1

% Velocity of COM for link 2:
v2x = diff(x2, q1)*dq1 + diff(x2, q2)*dq2;
v2y = diff(y2, q1)*dq1 + diff(y2, q2)*dq2;
v2_sq = simplify(v2x^2 + v2y^2);  % squared speed of link 2

%% Step 4: Compute the Kinetic Energy (T) and Potential Energy (V)
% Kinetic Energy for each link:
% Link 1: Translational KE + Rotational KE (angular velocity = dq1)
T1 = (1/2)*m1*v1_sq + (1/2)*I1*dq1^2;

% Link 2: Translational KE + Rotational KE (angular velocity = dq1+dq2)
T2 = (1/2)*m2*v2_sq + (1/2)*I2*(dq1 + dq2)^2;

% Total Kinetic Energy:
T = simplify(T1 + T2);

% Potential Energy for each link (assuming gravitational potential energy V = m*g*y)
V1 = m1 * g * y1;
V2 = m2 * g * y2;

% Total Potential Energy:
V = simplify(V1 + V2);

%% Step 5: Form the Lagrangian (L = T - V)
Lagrangian = T - V;
disp('Lagrangian:');
pretty(Lagrangian)

%% Step 6: Derive the Euler-Lagrange Equations for each coordinate
% The Euler-Lagrange equation for coordinate qi is:
%   d/dt(∂L/∂dqi) - ∂L/∂qi = τi

% For q1:
% Compute partial derivative with respect to dq1
dL_ddq1 = diff(Lagrangian, dq1);
% Compute partial derivative with respect to q1
dL_dq1 = diff(Lagrangian, q1);

% Compute the total time derivative of dL_ddq1 using the chain rule:
% d/dt(dL_ddq1) = (∂(dL_ddq1)/∂q1)*dq1 + (∂(dL_ddq1)/∂q2)*dq2 + (∂(dL_ddq1)/∂dq1)*ddq1 + (∂(dL_ddq1)/∂dq2)*ddq2
d_dt_dL_ddq1 = diff(dL_ddq1, q1)*dq1 + diff(dL_ddq1, q2)*dq2 + ...
               diff(dL_ddq1, dq1)*ddq1 + diff(dL_ddq1, dq2)*ddq2;

% Euler-Lagrange equation for q1:
eq1 = simplify(d_dt_dL_ddq1 - dL_dq1);

% For q2:
dL_ddq2 = diff(Lagrangian, dq2);
dL_dq2 = diff(Lagrangian, q2);

d_dt_dL_ddq2 = diff(dL_ddq2, q1)*dq1 + diff(dL_ddq2, q2)*dq2 + ...
               diff(dL_ddq2, dq1)*ddq1 + diff(dL_ddq2, dq2)*ddq2;

eq2 = simplify(d_dt_dL_ddq2 - dL_dq2);

%% Step 7: Display the Dynamic Equations (Equations of Motion)
% The Euler-Lagrange equations give the joint torques:
% eq1 = τ1 and eq2 = τ2.
disp('Dynamic Equation for q1 (τ1):');
pretty(eq1)
disp('Dynamic Equation for q2 (τ2):');
pretty(eq2)

% End of code.
