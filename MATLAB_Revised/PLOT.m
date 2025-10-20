clc; clear; close all;

% Nominal link lengths
L1 = 100; % mm
L2 = 100; % mm

% Link length errors to simulate
error_vals = 0.1:0.1:0.6; % mm
theta_range = linspace(-pi/6, pi/6, 200); % ±30 deg
theta_deg = theta_range * 180/pi;

N = length(theta_range);
M = length(error_vals);

% Preallocate deviation matrix
deviation_matrix = zeros(M, N);
RCM_ideal = zeros(N, 2);

% Compute ideal RCM points
for i = 1:N
    theta = theta_range(i);
    A = [0, 0];
    B = A + [L1*cos(theta), L1*sin(theta)];
    D = A + [0, L2];
    C = D + [L1*cos(theta), L1*sin(theta)];
    [xi, yi] = robust_intersection(A, B, C, D);
    RCM_ideal(i, :) = [xi, yi];
end

% Compute deviation for each error
for j = 1:M
    delta = error_vals(j);
    for i = 1:N
        theta = theta_range(i);
        % Introduce link errors
        L1_u = L1 + delta;
        L2_d = L2 - delta;
        A2 = [0, 0];
        B2 = A2 + [L1_u*cos(theta), L1_u*sin(theta)];
        D2 = A2 + [0, L2_d];
        C2 = D2 + [L1*cos(theta), L1*sin(theta)];
        [xi2, yi2] = robust_intersection(A2, B2, C2, D2);
        RCM_perturbed = [xi2, yi2];

        % Calculate Euclidean deviation (skip if NaNs)
        if all(~isnan(RCM_perturbed))
            deviation_matrix(j, i) = norm(RCM_perturbed - RCM_ideal(i, :));
        else
            deviation_matrix(j, i) = NaN;
        end
    end
end

% Prepare grid for surface plot
[ThetaGrid, ErrorGrid] = meshgrid(theta_deg, error_vals);

% Plot the 3D deviation surface
figure;
surf(ThetaGrid, ErrorGrid, deviation_matrix, 'EdgeColor', 'none', 'FaceAlpha', 0.9);
xlabel('Input Angle (degrees)', 'FontWeight', 'bold');
ylabel('Link Length Error (mm)', 'FontWeight', 'bold');
zlabel('RCM Deviation (mm)', 'FontWeight', 'bold');
title('RCM Deviation vs Input Angle and Link Error', 'FontWeight', 'bold');
colormap turbo;
colorbar;
view(45, 30);
grid on;

% ========== Robust 2D Line Intersection ==========
function [x, y] = robust_intersection(p1, p2, p3, p4)
    x1 = p1(1); y1 = p1(2);
    x2 = p2(1); y2 = p2(2);
    x3 = p3(1); y3 = p3(2);
    x4 = p4(1); y4 = p4(2);
    denom = (x1 - x2)*(y3 - y4) - (y1 - y2)*(x3 - x4);
    if abs(denom) < 1e-10
        x = NaN; y = NaN; return;
    end
    x = ((x1*y2 - y1*x2)*(x3 - x4) - (x1 - x2)*(x3*y4 - y3*x4)) / denom;
    y = ((x1*y2 - y1*x2)*(y3 - y4) - (y1 - y2)*(x3*y4 - y3*x4)) / denom;
end
