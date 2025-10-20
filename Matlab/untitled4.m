% MATLAB Code for Sensitivity Analysis of RCM in Double Parallelogram Mechanism

clear; clc;

% Define ideal link lengths (in mm)
L2_a = 125;  % Link length a2a
L2_0 = 125;  % Link length a20

% Define joint variables (in radians)
theta1 = linspace(-pi/6, pi/6, 100); % Actuation joint (theta1)

% Define error values for link lengths (in mm)
errors = [0, 0.1, 0.2, 0.5, 0.75, 1.0]; % Different error values

% Initialize arrays to store RCM coordinates
RCM_x = zeros(length(theta1), length(errors));
RCM_y = zeros(length(theta1), length(errors));
RCM_z = zeros(length(theta1), length(errors)); % Not plotted, but retained

% Loop through each error value
for e = 1:length(errors)
    % Introduce errors in link lengths
    L2_a_err = L2_a + errors(e);
    L2_0_err = L2_0 + errors(e);
    
    % Calculate RCM coordinates for each theta1
    for i = 1:length(theta1)
        % Compute endpoints of both arms (mirrored)
        P1 = [L2_a_err * cos(theta1(i)), L2_a_err * sin(theta1(i))];
        P2 = [L2_0_err * cos(-theta1(i)), L2_0_err * sin(-theta1(i))];
        
        % RCM is the midpoint of arm tips
        x_RCM = 0.5 * (P1(1) + P2(1));
        y_RCM = 0.5 * (P1(2) + P2(2));
        z_RCM = 150; % Constant
        
        % Store
        RCM_x(i, e) = x_RCM;
        RCM_y(i, e) = y_RCM;
        RCM_z(i, e) = z_RCM;
    end
end

% Plotting the results
figure;
hold on;
colors = lines(length(errors)); % Distinct colors for each error

for e = 1:length(errors)
    if errors(e) == 0
        % Plot ideal case in thick black
        plot(RCM_x(:, e), RCM_y(:, e), 'k-', 'LineWidth', 2, 'DisplayName', 'Ideal RCM Trajectory');
    else
        % Plot error-induced deviation paths
        plot(RCM_x(:, e), RCM_y(:, e), 'LineWidth', 1.5, ...
             'DisplayName', ['±' num2str(errors(e)) ' mm error'], ...
             'Color', colors(e, :));
    end
end

% Add ideal RCM point at (0,0)
plot(0, 0, 'ro', 'MarkerSize', 10, 'LineWidth', 2, 'DisplayName', 'Fixed RCM (0,0)');

% Formatting
xlabel('X Coordinate (mm)');
ylabel('Y Coordinate (mm)');
title('Sensitivity Analysis of RCM Deviation with Link Length Errors');
legend('Location', 'northwest');
grid on;
axis equal;
hold off;

% Message
disp('Sensitivity analysis completed. All trajectories plotted.');
