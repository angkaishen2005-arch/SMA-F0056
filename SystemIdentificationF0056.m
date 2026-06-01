% =========================================================================
% SCRIPT 2: SYSTEM IDENTIFICATION (Fixed Command Version)
% =========================================================================
clear; clc; close all;

% 1. Import the Cleaned Data from the Excel file
data = readtable('Cleaned_Exp2_Data.xlsx');

% 2. Extract the columns into MATLAB arrays so they are active in your workspace
t = data.Time_s;
u_filt = data.Clean_Input_V;
y_filt = data.Clean_Output_V;
Ts = mean(diff(t)); % Calculate sample time (0.01)

fprintf('Variables successfully loaded into the Workspace.\n');
fprintf('Opening the tool... Please follow the import instructions.\n');

% 3. Launch the App CLEANLY (No inputs inside parentheses to prevent the crash)
systemIdentification;