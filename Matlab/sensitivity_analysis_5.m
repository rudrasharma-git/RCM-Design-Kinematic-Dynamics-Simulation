% MATLAB Code for Sensitivity Analysis of RCM in Double Parallelogram Mechanism

% Clear workspace and command window
clear; clc;

% Define ideal link lengths (in mm)
L2_a = 125; % Link length a2a
L2_0 = 125; % Link length a20
L3_a = 50;  % Link length a3a
L3_0 = 50;  % Link length a30
L4_a = 50;  % Link length a4a
L5 = 14.625; % Link length a5

% Define joint variables (in radians)
theta1 = linspace(-pi/6, pi/6, 100); % Actuation joint (theta1)

% Define error values for link lengths (in mm)
errors = [0, 0.1, 0.2, 0.5, 1.0]; % Different error values

% Initialize arrays to store RCM coordinates
RCM_x = zeros(length(theta1), length(errors));
RCM_y = zeros(length(theta1), length(errors));
RCM_z = zeros(length(theta1), length(errors));

% Loop through each error value
for e = 1:length(errors)
    % Introduce errors in link lengths
    L2_a_err = L2_a + errors(e);
    L2_0_err = L2_0 + errors(e);
    L3_a_err = L3_a + errors(e);
    L3_0_err = L3_0 + errors(e);
    L4_a_err = L4_a + errors(e);
    
    % Calculate RCM coordinates for each theta1
    for i = 1:length(theta1)
        % Kinematic model calculations (example based on DH parameters)
        % Assuming a simple planar mechanism for demonstration
        % You may need to adjust the calculations based on your specific mechanism
        
        % Forward kinematics for RCM
        x_RCM = L2_a_err * cos(theta1(i)) + L2_0_err * cos(theta1(i));
        y_RCM = L2_a_err * sin(theta1(i)) + L2_0_err * sin(theta1(i));
        z_RCM = 150; % Assuming a constant z-coordinate for simplicity
        
        % Store RCM coordinates
        RCM_x(i, e) = x_RCM;
        RCM_y(i, e) = y_RCM;
        RCM_z(i, e) = z_RCM;
    end
end

% Plotting the results
figure;
hold on;
colors = lines(length(errors)); % Generate distinct colors for each error
for e = 1:length(errors)
    plot(RCM_x(:, e), RCM_y(:, e), 'DisplayName', ['Error: ' num2str(errors(e)) ' mm'], 'Color', colors(e, :));
end

% Add ideal RCM point at (0,0)
plot(0, 0, 'ro', 'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'Ideal RCM (0,0)');

% Formatting the plot
xlabel('X Coordinate (mm)');
ylabel('Y Coordinate (mm)');
title('Sensitivity Analysis of RCM Deviation with Link Length Errors');
legend show;
grid on;
axis equal;
hold off;

% Display completion message
disp('Sensitivity analysis completed. Check the plot for RCM deviations.');
