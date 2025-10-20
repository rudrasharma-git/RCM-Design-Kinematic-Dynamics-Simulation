% Sensitivity Analysis of RCM in a Double Parallelogram Mechanism

% Clear workspace and command window
clear; clc;

% Define ideal link lengths (in mm)
L1 = 50; % Link 1 length
L2 = 125; % Link 2 length
L3 = 125; % Link 3 length
L4 = 50; % Link 4 length

% Define error in link lengths (in mm)
error = [0, 0.1, 0.2, 0.3, 0.4, 0.5]; % Example errors

% Define the range of theta1 (in radians)
theta1_range = linspace(-pi/4, pi/4, 100); % Actuation joint range

% Initialize arrays to store RCM positions
rcm_positions_ideal = zeros(length(theta1_range), 3);
rcm_positions_deviated = zeros(length(theta1_range), 3);

% Loop through each error value
for e = 1:length(error)
    % Calculate the deviated link lengths
    L1_deviated = L1 + error(e);
    L2_deviated = L2 + error(e);
    L3_deviated = L3 + error(e);
    L4_deviated = L4 + error(e);
    
    % Loop through each theta1 value
    for i = 1:length(theta1_range)
        theta1 = theta1_range(i);
        
        % Kinematic model for ideal link lengths
        [rcm_x_ideal, rcm_y_ideal, rcm_z_ideal] = kinematic_model(L1, L2, L3, L4, theta1);
        rcm_positions_ideal(i, :) = [rcm_x_ideal, rcm_y_ideal, rcm_z_ideal];
        
        % Kinematic model for deviated link lengths
        [rcm_x_deviated, rcm_y_deviated, rcm_z_deviated] = kinematic_model(L1_deviated, L2_deviated, L3_deviated, L4_deviated, theta1);
        rcm_positions_deviated(i, :) = [rcm_x_deviated, rcm_y_deviated, rcm_z_deviated];
    end
    
    % Plotting the results
    figure;
    plot3(rcm_positions_ideal(:, 1), rcm_positions_ideal(:, 2), rcm_positions_ideal(:, 3), 'g', 'LineWidth', 2);
    hold on;
    plot3(rcm_positions_deviated(:, 1), rcm_positions_deviated(:, 2), rcm_positions_deviated(:, 3), 'r--', 'LineWidth', 2);
    title(['Sensitivity Analysis with Error: ', num2str(error(e)), ' mm']);
    xlabel('X Position (mm)');
    ylabel('Y Position (mm)');
    zlabel('Z Position (mm)');
    legend('Ideal RCM', 'Deviated RCM');
    grid on;
    hold off;
end

% Function to calculate the kinematic model
function [x, y, z] = kinematic_model(L1, L2, L3, L4, theta1)
    % DH Parameters
    % Link lengths and joint angles
    a1 = L1; d1 = 0; alpha1 = 0; % Link 1
    a2 = L2; d2 = 0; alpha2 = 0; % Link 2
    a3 = L3; d3 = 0; alpha3 = 0; % Link 3
    a4 = L4; d4 = 0; alpha4 = 0; % Link 4
    
    % Transformation matrices
    T01 = dh_transform(a1, alpha1, d1, theta1);
    T12 = dh_transform(a2, alpha2, d2, 0); % Assuming theta2 = 0 for simplicity
    T23 = dh_transform(a3, alpha3, d3, 0); % Assuming theta3 = 0 for simplicity
    T34 = dh_transform(a4, alpha4, d4, 0); % Assuming theta4 = 0 for simplicity
    
    % Overall transformation
    T04 = T01 * T12 * T23 * T34;
    
    % Extract position of RCM
    x = T04(1, 4);
    y = T04(2, 4);
    z = T04(3, 4);
end

% Function to create DH transformation matrix
function T = dh_transform(a, alpha, d, theta)
    T = [cos(theta) -sin(theta)*cos(alpha) sin(theta)*sin(alpha) a*cos(theta);
         sin(theta) cos(theta)*cos(alpha) -cos(theta)*sin(alpha) a*sin(theta);
         0 sin(alpha) cos(alpha) d;
         0 0 0 1];
end