% =========================================================================
% SCRIPT: Simulate Estimated TF over ALL TIME (Estimated Data Only)
% =========================================================================

% 1. Clean the workspace
clear; clc; close all;

% 2. Load the experimental time and input data
% (We only load the Input so we can push it through the math equation)
data = readtable('Cleaned_Exp2_Data.xlsx');
t = data.Time_s;
u = data.Clean_Input_V; 

% 3. Define the manually calculated Transfer Function G(s)
s = tf('s');
sys = 15.46 / (s^2 + 3.12*s + 38.94);

% 4. Simulate the system for the entire timeline
% The 'lsim' command calculates the estimated output for all 20+ seconds
y_est = lsim(sys, u, t);

% 5. Plot the Data
% 'Color', 'w' makes the window background perfectly white
figure('Name', 'Full Time Estimation', 'Color', 'w');
hold on;

% Plot the Input Command as a solid blue line
plot(t, u, 'b-', 'LineWidth', 1.5, 'DisplayName', 'Input Command (u)');

% Plot the estimated math data as a solid red line
plot(t, y_est, 'r-', 'LineWidth', 2, 'DisplayName', 'Estimated Output (G(s))');

% Formatting
set(gca, 'Color', 'w'); % Forces the inside of the graph to be perfectly white
grid on;
title('Simulated Response of the Estimated Transfer Function (All Time)');
xlabel('Time (s)');
ylabel('Voltage (V)');
legend('Location', 'best');
hold off;