clear; clc;

% Ideal link lengths (mm)
L1 = 50; L2 = 50; L3 = 50; L4 = 50;

% Errors to test (mm)
error = [0, 0.1, 0.2, 0.3, 0.4, 0.5];

% Actuation joint range
theta1_range = linspace(-pi/6, pi/6, 100);

% Ideal RCM point
ideal_rcm = [0, 0, 150];

% Colors for plotting
colors = lines(length(error));

% Create figure
figure; hold on; grid on; view(3);
title('Curved Deviated RCM Trajectories');
xlabel('X (mm)'); ylabel('Y (mm)'); zlabel('Z (mm)');

% Plot the ideal RCM as a reference
plot3(ideal_rcm(1), ideal_rcm(2), ideal_rcm(3), 'ko', 'MarkerFaceColor', 'g', 'DisplayName', 'Ideal RCM');

% Loop through each error level
for e = 1:length(error)
    L1_dev = L1 + error(e);
    L2_dev = L2 + error(e);
    L3_dev = L3 + error(e);
    L4_dev = L4 + error(e);
    
    rcm_path = zeros(length(theta1_range), 3);
    
    for i = 1:length(theta1_range)
        theta1 = theta1_range(i);
        [x, y, z] = kinematic_model(L1_dev, L2_dev, L3_dev, L4_dev, theta1);
        rcm_path(i, :) = [x, y, z];
    end

    % Plot RCM trajectory
    plot3(rcm_path(:,1), rcm_path(:,2), rcm_path(:,3), '--', ...
          'Color', colors(e,:), 'LineWidth', 1.5, ...
          'DisplayName', ['Error = ', num2str(error(e)), ' mm']);
end

legend('show');
