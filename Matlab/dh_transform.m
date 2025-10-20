% DH Transformation Matrix Function
function T = dh_transform(a, alpha, d, theta)
    T = [cos(theta), -sin(theta)*cos(alpha), sin(theta)*sin(alpha), a*cos(theta);
         sin(theta),  cos(theta)*cos(alpha), -cos(theta)*sin(alpha), a*sin(theta);
              0,             sin(alpha),            cos(alpha),           d;
              0,                  0,                     0,              1];
end

% Simplified Kinematic Model
function [x, y, z] = kinematic_model(L1, L2, L3, L4, theta1)
    % Fixed joint angles for simplicity (can be made parametric)
    theta2 = deg2rad(45);
    theta3 = deg2rad(45);
    theta4 = deg2rad(45);

    % Basic DH-based kinematics
    T01 = dh_transform(L1, 0, 0, theta1);
    T12 = dh_transform(L2, 0, 0, theta2);
    T23 = dh_transform(L3, 0, 0, theta3);
    T34 = dh_transform(L4, 0, 0, theta4);

    T04 = T01 * T12 * T23 * T34;

    % Extract end-point (RCM) position
    x = T04(1,4);
    y = T04(2,4);
    z = T04(3,4);
end
