% Parameters
L1 = 2; % Length of the first arm
L2 = 2; % Length of the second arm
L3 = 2; % Length of the third arm
L4 = 2; % Length of the fourth arm

% Initial positions
theta1 = pi/4; % Angle for the first arm
theta2 = pi/4; % Angle for the second arm

% Calculate the positions of the joints
A = [0, 0]; % Base joint
B = [L1*cos(theta1), L1*sin(theta1)]; % Joint B
C = [B(1) + L2*cos(theta2), B(2) + L2*sin(theta2)]; % Joint C
D = [C(1) - L3*cos(theta2), C(2) - L3*sin(theta2)]; % Joint D
E = [A(1) + L4*cos(theta1), A(2) + L4*sin(theta1)]; % Joint E

% Plotting the robot
figure;
hold on;
grid on;
axis equal;

% Draw the arms
plot([A(1), B(1)], [A(2), B(2)], 'b', 'LineWidth', 2); % Arm AB
plot([B(1), C(1)], [B(2), C(2)], 'r', 'LineWidth', 2); % Arm BC
plot([C(1), D(1)], [C(2), D(2)], 'g', 'LineWidth', 2); % Arm CD
plot([D(1), E(1)], [D(2), E(2)], 'm', 'LineWidth', 2); % Arm DE
plot([E(1), A(1)], [E(2), A(2)], 'c', 'LineWidth', 2); % Arm EA

% Mark the joints
plot(A(1), A(2), 'ko', 'MarkerFaceColor', 'k'); % Joint A
plot(B(1), B(2), 'ko', 'MarkerFaceColor', 'k'); % Joint B
plot(C(1), C(2), 'ko', 'MarkerFaceColor', 'k'); % Joint C
plot(D(1), D(2), 'ko', 'MarkerFaceColor', 'k'); % Joint D
plot(E(1), E(2), 'ko', 'MarkerFaceColor', 'k'); % Joint E

% Labels
text(A(1), A(2), ' A', 'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right');
text(B(1), B(2), ' B', 'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right');
text(C(1), C(2), ' C', 'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right');
text(D(1), D(2), ' D', 'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right');
text(E(1), E(2), ' E', 'VerticalAlignment', 'bottom', 'HorizontalAlignment', 'right');

title('Closed-Loop Parallelogram Robot');
xlabel('X-axis');
ylabel('Y-axis');
hold off;