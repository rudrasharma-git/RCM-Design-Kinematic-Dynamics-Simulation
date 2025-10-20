clc; clear; close all;

%% Parameters
L_nominal = 100;              % Nominal link length in mm
error_range = [-1, -0.5, 0, 0.5, 1];  % Link length errors in mm
theta_range = linspace(0, pi/4, 100); % Joint angle range in radians

%% Storage
RCM_deviation = zeros(length(error_range), length(theta_range));

%% Ideal RCM point calculation
% For a perfect double-parallelogram, RCM stays fixed.
% Assume origin is at RCM, mechanism moves around it.

for i = 1:length(error_range)
    delta = error_range(i);
    
    for j = 1:length(theta_range)
        theta = theta_range(j);
        
        % Assume 4-bar with link error applied to one link on each parallelogram
        L1 = L_nominal + delta;     % Introduce error in one link
        L2 = L_nominal;
        L3 = L_nominal;
        L4 = L_nominal + delta;

        % Simulate the forward kinematics using geometry
        % For simplicity, assume planar motion and vertical parallelogram arrangement
        % Base points fixed, compute end effector intersection (virtual RCM point)

        % Points A (0,0) and B (0, L2)
        A = [0, 0];
        B = [0, L2];

        % Rotate links L1 and L4 by theta
        P1 = A + L1 * [cos(theta), sin(theta)];
        P2 = B + L4 * [cos(theta), -sin(theta)];

        % Ideal RCM would be at intersection of lines from A-P1 and B-P2
        % Use linear algebra to compute intersection
        % Line 1: A + t1*(P1 - A)
        % Line 2: B + t2*(P2 - B)
        % Solve A + t1*u = B + t2*v for t1 and t2

        u = P1 - A;
        v = P2 - B;
        M = [u', -v'];
        rhs = (B - A)';

        if rank(M) < 2
            % Parallel lines, no intersection
            RCM_actual = [NaN, NaN];
        else
            t = M \ rhs;
            RCM_actual = A + t(1)*u;
        end

        % Ideal RCM is at (0,0), deviation is distance from origin
        RCM_deviation(i,j) = norm(RCM_actual);
    end
end

%% Plotting
figure;
hold on; grid on;
colors = lines(length(error_range));
for i = 1:length(error_range)
    plot(rad2deg(theta_range), RCM_deviation(i,:), 'LineWidth', 2, 'DisplayName', ...
        sprintf('Error = %.1f mm', error_range(i)), 'Color', colors(i,:));
end
xlabel('Input Joint Angle (degrees)');
ylabel('RCM Deviation (mm)');
title('Sensitivity Analysis of RCM Deviation due to Link Length Errors');
legend('Location', 'northwest');
