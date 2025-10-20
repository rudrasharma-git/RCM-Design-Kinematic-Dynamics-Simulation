% Sensitivity Analysis of RCM in a Double Parallelogram Mechanism
clear; clc;

% Define ideal link lengths (in mm)
L1 = 50; L2 = 50; L3 = 50; L4 = 50;

% Define link length error values (in mm)
error = [0, 0.1, 0.2, 0.3, 0.4, 0.5];  % 0 = ideal, others are deviations

% Actuation joint theta1 (in radians)
theta1_range = linspace(-pi/6, pi/6, 100);  % Sweep range for one DoF

% Ideal RCM point (fixed reference)
ideal_rcm = [0, 0, 150];  % RCM reference point in 3D

% Setup 3D plot
figure;
hold on;
grid on;
view(3);
title('RCM Deviation Due to Link Length Errors');
xlabel('X Position (mm)');
ylabel('Y Position (mm)');
zlabel('Z Position (mm)');

% Plot ideal RCM point
plot3(ideal_rcm(1), ideal_rcm(2), ideal_rcm(3), 'ko', ...
      'MarkerFaceColor', 'g', 'MarkerSize', 8, 'DisplayName', 'Ideal RCM');

% Generate distinct colors
colors = lines(length(error));

% Loop over each error level
for e = 1:length(error)
    % Apply uniform error to all links
    L1_dev = L1 + error(e);
    L2_dev = L2 + error(e);
    L3_dev = L3 + error(e);
    L4_dev = L4 + error(e);
    
    % Initialize trajectory array
    rcm_path = zeros(length(theta1_range), 3);
    
    % Compute RCM path
    for i = 1:length(theta1_range)
        theta1 = theta1_range(i);
        [x, y, z] = kinematic_model(L1_dev, L2_dev, L3_dev, L4_dev, theta1);
        rcm_path(i, :) = [x, y, z];
    end
    
    % Plot RCM trajectory
    if error(e) == 0
        % Ideal trajectory (typically a point or straight path)
        plot3(rcm_path(:,1), rcm_path(:,2), rcm_path(:,3), 'k:', ...
              'LineWidth', 1.5, 'DisplayName', 'Ideal Trajectory');
    else
        % Deviated arc trajectory
        plot3(rcm_path(:,1), rcm_path(:,2), rcm_path(:,3), '--', ...
              'Color', colors(e,:), 'LineWidth', 1.5, ...
              'DisplayName', ['Error = ', num2str(error(e)), ' mm']);
    end

    % Plot deviation lines (only every 10th point to reduce clutter)
    for i = 1:10:length(theta1_range)
        line_x = [ideal_rcm(1), rcm_path(i,1)];
        line_y = [ideal_rcm(2), rcm_path(i,2)];
        line_z = [ideal_rcm(3), rcm_path(i,3)];
        plot3(line_x, line_y, line_z, ':', 'Color', colors(e,:), 'LineWidth', 0.8);
    end
end

% Finalize plot
legend('show');
