%% Newton-Euler Dynamic Model of a 2-Link Manipulator
% Clear workspace and command window
clear; clc;
syms q1 q2 dq1 dq2 ddq1 ddq2 real;     % Joint angles, velocities, and accelerations
syms m1 m2 L1 L2 lc1 lc2 I1 I2 g real;    % Masses, link lengths, COM distances, inertias, gravity

%--------------------------------------------------------------------------
% Step 1: Define Base Conditions (Frame 0)
%--------------------------------------------------------------------------
% For the base (link 0), we assume:
w0 = 0;          % Base angular velocity
dw0 = 0;         % Base angular acceleration
a0 = [0; 0];     % Base linear acceleration (assume base fixed)
% Gravity vector (assume gravity acts downward along the negative y-axis)
g_vec = [0; -g];

%--------------------------------------------------------------------------
% Step 2: Forward Recursion (kinematics)
%--------------------------------------------------------------------------
% Link 1:
% The rotation matrix from frame 0 to frame 1:
R01 = [cos(q1), -sin(q1); sin(q1), cos(q1)];

% Angular velocity and acceleration for link 1:
w1 = dq1;                 % scalar (planar rotation)
dw1 = ddq1;               % scalar

% Position vector of COM of link 1 in frame 1:
r1_com = [lc1; 0];        % COM in its own frame (assuming along the x-axis)

% Linear acceleration of COM of link 1:
% a1_com = a0 (base acceleration) + acceleration due to rotation + gravity in base frame.
% The formula (in vector form): a_com = R01 * ( -w1^2*r1_com + dw1*[ -r1_com(2); r1_com(1)] )
% plus the base acceleration and then add gravity.
a1_com = a0 + R01 * ( -w1^2 * r1_com + dw1 * [ -r1_com(2); r1_com(1)] ) + g_vec;

% Also, position of joint 2 (end of link 1) in base frame:
r1_end = [L1; 0];        % in frame 1 coordinates
p1_end = R01 * r1_end;    % in base frame

% Link 2:
% Rotation from frame 1 to frame 2 is given by q2.
R12 = [cos(q2), -sin(q2); sin(q2), cos(q2)];
% Overall rotation from base to link 2:
R02 = R01 * R12;

% Angular velocity and acceleration for link 2:
% For planar case, the scalar angular velocity of link 2 is the sum:
w2 = dq1 + dq2;
dw2 = ddq1 + ddq2;

% Position vector of COM of link 2 in its own frame:
r2_com = [lc2; 0];      % COM measured along x in frame 2

% Position of joint 2 (origin of frame 2) in base frame is p1_end.
% So, the COM of link 2 in base frame:
p2_com = p1_end + R02 * r2_com;

% To compute the acceleration of the COM of link 2,
% we differentiate its position with respect to time. For simplicity, we use the recursive
% formula that accounts for rotation effects.
% First, compute the acceleration at joint 2 (p1_end):
% a1_end = a0 + R01*( -w1^2*r1_end + dw1 * [ -r1_end(2); r1_end(1)] ) + g_vec;
a1_end = a0 + R01*( -w1^2 * r1_end + dw1 * [ -r1_end(2); r1_end(1)] ) + g_vec;
% Then, the acceleration of COM of link 2 relative to joint 2:
a2_rel = -w2^2 * r2_com + dw2 * [ -r2_com(2); r2_com(1) ];
% Thus, total acceleration of COM of link 2:
a2_com = a1_end + R02 * a2_rel;

%--------------------------------------------------------------------------
% Step 3: Backward Recursion (dynamics)
%--------------------------------------------------------------------------
% Compute forces on each link due to inertia.
F2 = m2 * a2_com;   % Force on link 2's COM

% For link 2, the net moment about its COM is due to its angular acceleration:
N2 = I2 * dw2;     % Moment (torque) about COM of link 2

% Now, compute the force and moment (torque) at joint 2.
% For a planar system, the moment due to force F2 is the scalar z-component of the cross product.
% Let r2 = vector from joint 2 to link2 COM in base frame:
r2 = R02 * r2_com;  % from joint 2 to COM of link 2 (in base frame)
% The torque contributed by the force at link 2 is: cross(r2, F2). For 2D, this is a scalar:
tau2_from_F2 = simplify(r2(1)*F2(2) - r2(2)*F2(1));
% Total joint torque at joint 2 (τ2) is then the sum of the moment due to inertia (N2) and the moment from F2:
tau2 = simplify(N2 + tau2_from_F2);

% For link 1, first compute the force on link 1's COM:
F1 = m1 * a1_com;   % Force due to link 1 inertia

% Also, link 1 has to support the force from link 2.
% The force transmitted from link 2 appears at joint 2. We add F2 (transformed if needed) to link 1.
% In a serial chain, the force at joint 1 is the sum of the force on link 1 plus the force transmitted from link 2.
F_total_1 = F1 + F2;  % This is the net force acting on link 1 (at its COM or as transmitted to the joint).

% Next, compute the moment for link 1.
% Moment due to link 1's own inertia:
N1 = I1 * dw1;
% The moment due to force F1 acting at link 1 COM (r1 from joint 1 to COM in base frame):
r1 = R01 * [lc1; 0];  % from joint 1 to COM of link 1
tau1_from_F1 = simplify(r1(1)*F1(2) - r1(2)*F1(1));

% Also, link 1 must support the torque coming from link 2.
% The force F2 acts at joint 2, which is located at p1_end relative to joint 1.
% Its moment is computed from the vector from joint 1 to joint 2:
r12 = p1_end; % since joint 1 is the base of link1 in base frame.
tau1_from_F2 = simplify(r12(1)*F2(2) - r12(2)*F2(1));
% And add the joint torque from link 2 (tau2) transmitted upward.
% Thus, the total joint torque at joint 1 is:
tau1 = simplify(N1 + tau1_from_F1 + tau1_from_F2 + tau2_from_F2); 
% Note: Depending on convention, tau2 may already include the moment due to F2.
% Here, we add contributions to show the complete backward propagation.

%--------------------------------------------------------------------------
% Step 4: Display the Results
%--------------------------------------------------------------------------
disp('Joint torque τ2 (at joint between link1 and link2):');
pretty(tau2)
disp('Joint torque τ1 (at base joint):');
pretty(tau1)

% End of code.
