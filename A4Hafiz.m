%% BBT.HTI.501 Processing of Biosignals - Assignment 4
% Name: Hafizur Rahman Chowdhury
% Date: April 2026

clear; clc; close all;

%% 1. Data Loading and Variable Detection
vars = load('A4_data.mat'); 
fn = fieldnames(vars);
% Automatically assign the first variable in the file to data_samples
data_samples = vars.(fn{1}); 

fs = 128; % Digitized at 128 samples per second [cite: 8]
beat_times = data_samples / fs; % Convert samples to seconds [cite: 7]
rr_intervals = diff(beat_times); % RR intervals in seconds [cite: 11]
nn_intervals = rr_intervals * 1000; % Convert to ms for HRV analysis [cite: 22]
time_hours = beat_times(1:end-1) / 3600; % Time in hours for plotting

%% 2. Plotting (Task 1.1)
figure('Name', 'RR Interval Series');
plot(time_hours, rr_intervals);
xlabel('Time (h)'); ylabel('RR interval (s)');
title('Series of RR Intervals (Whole Recording)');
grid on;

%% 3. Time Domain Measures (Task 2)
% a) SDNN
sdnn = std(nn_intervals);
% b) SDANN (5-minute segments)
seg_ms = 5 * 60 * 1000; 
total_time = cumsum(nn_intervals);
num_segs = floor(total_time(end) / seg_ms);
segment_means = zeros(num_segs, 1);
for i = 1:num_segs
    mask = (total_time >= (i-1)*seg_ms) & (total_time < i*seg_ms);
    if any(mask), segment_means(i) = mean(nn_intervals(mask)); end
end
sdann = std(segment_means(segment_means > 0));
% c) rMSSD
rmssd = sqrt(mean(diff(nn_intervals).^2));
% d) pNN50
pnn50 = (sum(abs(diff(nn_intervals)) > 50) / length(diff(nn_intervals))) * 100;

fprintf('--- HRV Time Domain Results ---\n');
fprintf('SDNN: %.2f ms\nSDANN: %.2f ms\nrMSSD: %.2f ms\npNN50: %.2f%%\n', sdnn, sdann, rmssd, pnn50);

%% 4. Histogram (Task 3)
figure('Name', 'RR/NN Histogram');
histogram(nn_intervals);
xlabel('RR/NN-interval (ms)'); ylabel('Frequency');
title('Distribution of RR Intervals');

%% 5. Poincaré Plot (Task 5)
figure('Name', 'Poincaré Plot');
plot(nn_intervals(1:end-1), nn_intervals(2:end), '.', 'MarkerSize', 2);
xlabel('NN_i (ms)'); ylabel('NN_{i+1} (ms)');
title('Poincaré Plot of RR Intervals');
axis equal;