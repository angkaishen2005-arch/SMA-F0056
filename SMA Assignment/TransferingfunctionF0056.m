% =========================================================================
% SCRIPT: Bulletproof Simulation (Nuclear Option)
% =========================================================================

% 1. WIPE THE WORKSPACE CLEAN (This fixes 99% of weird MATLAB bugs!)
clear; clc; close all;

% 2. Build the Transfer Function using the algebraic 's' method
% This forces MATLAB to treat it as a real mathematical equation, not a matrix
s = tf('s');
sys = 15.46 / (s^2 + 3.12*s + 38.94);

% 3. Set up the simulation time and the 10V multiplier
t = 0:0.01:4; 
A = 10; 

% 4. Simulate the System Response
[y, t_out] = step(A * sys, t);

% 5. Plot the Results
figure('Name', 'Estimated System Response', 'Color', 'w');
hold on;

% Plot the 10V input command line
plot(t, A * ones(size(t)), 'b--', 'LineWidth', 1.5, 'DisplayName', '10V Step Input');

% Plot the simulated hardware output
plot(t_out, y, 'r-', 'LineWidth', 2, 'DisplayName', 'Estimated Output');

% Formatting
set(gca, 'Color', 'w');
grid on;
title('Simulated Step Response (Calculated from Hardware Data)');
xlabel('Time (s)');
ylabel('Voltage (V)');
legend('Location', 'best');
hold off;

% Print the math check to the command window
fprintf('\n--- SIMULATION SUCCESS ---\n');
fprintf('Max Peak Reached: %.2f V\n', max(y));
fprintf('Final Settling Voltage: %.2f V\n', y(end));