% =========================================================================
% SCRIPT 1: DATA PREPROCESSING (Experiment 2 - F0056)
% =========================================================================

% 1. Import Raw Data
data = readmatrix('Measured Data.xlsx', 'Sheet', 'Exp_F0056'); 
t_raw = data(:, 1);   
u_raw = data(:, 2);   
y_raw = data(:, 3);   

% =========================================================================
% 2. SLICE THE DATA (Removes the messy resting edges)
% We only keep the data between 2s and 22s to grab the clean square waves
% =========================================================================
valid_idx = (t_raw >= 0.35) & (t_raw <= 22.5); 
t = t_raw(valid_idx);
u = u_raw(valid_idx);
y = y_raw(valid_idx);

% Reset time to start exactly at 0s
t = t - t(1); 

% =========================================================================
% 3. Handle missing values 
% =========================================================================
u = fillmissing(u, 'linear');
y = fillmissing(y, 'linear');

% =========================================================================
% 4. Determine sampling frequency
% =========================================================================
Ts = mean(diff(t));   
Fs = 1/Ts;            

% =========================================================================
% 5. Remove DC Offset (Zeroing the Baseline perfectly!)
% The square wave rests LOW between 2s and 4s on our new sliced timeline
% =========================================================================
low_phase_idx = (t >= 3) & (t <= 4);
u_dc = u - mean(u(low_phase_idx));
y_dc = y - mean(y(low_phase_idx));

% =========================================================================
% 6. Filter noise using Butterworth filter
% =========================================================================
fc = 10;                       
[b, a] = butter(4, fc/(Fs/2)); 
u_filt = filtfilt(b, a, u_dc); 
y_filt = filtfilt(b, a, y_dc);

% =========================================================================
% 7. Plot the Final Cleaned Data
% =========================================================================
figure('Name', 'Sliced & Preprocessed Signal (Exp 2)', 'Color', 'w');
hold on;

% Plot raw zeroed data lightly in the background 
plot(t, u_dc, 'Color', [0.8 0.8 0.8], 'DisplayName', 'Raw Input (Zeroed)');
plot(t, y_dc, 'Color', [0.8 0.8 0.8], 'DisplayName', 'Raw Output (Zeroed)');

% Plot filtered data
plot(t, u_filt, 'b', 'LineWidth', 1.5, 'DisplayName', 'Filtered Input');
plot(t, y_filt, 'r', 'LineWidth', 1.5, 'DisplayName', 'Filtered Output');

% Formatting
set(gca, 'Color', 'w');
grid on;
legend('Location', 'best');
xlabel('Time (s)');
ylabel('Voltage (V)');
title('Second-Order Step Response (Sliced cleanly from 2s to 22s)');
hold off;

% =========================================================================
% 8. Export to Excel
% =========================================================================
clean_table = table(t, u_filt, y_filt, 'VariableNames', {'Time_s', 'Clean_Input_V', 'Clean_Output_V'});
writetable(clean_table, 'Cleaned_Exp2_Data.xlsx');
disp('SUCCESS: Clean data exported to Cleaned_Exp2_Data.xlsx');