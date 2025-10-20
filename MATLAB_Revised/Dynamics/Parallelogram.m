%% 1. Symbolic declarations
syms t real
syms th1(t) th2(t)        % actuated: roll (x‐axis), pitch (z‐axis)
syms th3(t) th4(t)        % passive loop angles
syms L1 L2 L3 L4          % link lengths
syms m1 m2 m3 m4 g real   % masses, gravity

%% 2. Loop‐closure constraints
% Parallelogram: L1 // L3, L2 // L4
% Solve geometry for th3, th4 in terms of th1, th2 (example):
%   th3 = pi - th1;      % opposite link rotates 180° in plane
%   th4 = th2;           % parallel to the driven pitch link
%   (Adjust as your exact geometry requires.)
th3(t) = pi - th1(t);
th4(t) =       th2(t);

%% 3. Positions of each link’s CoM in world frame
% (assume CoM at link midpoints; you can shift if yours differ)

% Chain A: base–L1–L2–top
PosA1 = [ L1/2*cos(th1);   % link 1 rolling in plane ⇒ rotation about x 
          L1/2*sin(th1);
          0 ];
PosA2 = [ L1*cos(th1) + L2/2*cos(th1+th2);
          L1*sin(th1) + L2/2*sin(th1+th2);
          0 ];

% Chain B: base–L4 (vertical side)–L3 (top back to first vertex)
PosB4 = [ L4/2*cos(th4);
          L4/2*sin(th4);
          0 ];
PosB3 = [ L4*cos(th4) + L3/2*cos(th3);
          L4*sin(th4) + L3/2*sin(th3);
          0 ];

%% 4. Velocities by differentiation
VelA1 = diff(PosA1, t);
VelA2 = diff(PosA2, t);
VelB4 = diff(PosB4, t);
VelB3 = diff(PosB3, t);

%% 5. Kinetic energy (point masses at CoMs)
KE = 1/2*( m1*(VelA1.'*VelA1) + ...
           m2*(VelA2.'*VelA2) + ...
           m4*(VelB4.'*VelB4) + ...
           m3*(VelB3.'*VelB3) );

%% 6. Potential energy (gravity in –Y direction)
PE = m1*g*PosA1(2) + m2*g*PosA2(2) + ...
     m4*g*PosB4(2) + m3*g*PosB3(2);

%% 7. Lagrangian
L = KE - PE;

%% 8. Treat th1, th2, th1dot, th2dot as independent for partials
syms th1 th2 th1dot th2dot m1 m2 m3 m4 L1 L2 L3 L4 g real
% substitute time‐derivatives
Ld = subs(L, [ diff(th1(t),t), diff(th2(t),t) ], [ th1dot, th2dot ]);

% partials
dL_dth1    = diff(Ld, th1);
dL_dth2    = diff(Ld, th2);
dL_dth1dot = diff(Ld, th1dot);
dL_dth2dot = diff(Ld, th2dot);

%% 9. Total time‐derivatives of ∂L/∂tḣ_i
% first re-substitute back the functions for differentiation
dL1dot_t = subs(dL_dth1dot,   [th1,th2,th1dot,th2dot], [th1(t),th2(t),diff(th1(t),t),diff(th2(t),t)]);
dL2dot_t = subs(dL_dth2dot,   [th1,th2,th1dot,th2dot], [th1(t),th2(t),diff(th1(t),t),diff(th2(t),t)]);

d_dL1dot_dt = diff(dL1dot_t, t);
d_dL2dot_dt = diff(dL2dot_t, t);

%% 10. Euler–Lagrange → torques τ₁, τ₂ at the actuated base vertex
tau1 = simplify(d_dL1dot_dt - subs(dL_dth1, [th1,th2], [th1(t), th2(t)]));
tau2 = simplify(d_dL2dot_dt - subs(dL_dth2, [th1,th2], [th1(t), th2(t)]));

%% 11. Display
disp('Torque about roll axis (τ₁) ='), tau1
disp('Torque about pitch axis (τ₂)='), tau2
