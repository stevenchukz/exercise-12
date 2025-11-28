
% EXERCISE 12: Low-Pass FIR Filter Design and Order Comparison
% This script implements the ideal low-pass filter impulse response h_LP(n)
% for two different filter orders (M=20 and M=64) and compares their
% frequency responses to analyze the effect of filter order M on transition
% band and sharpness.

clear; close all;

% --- 1. Define Parameters ---
wc = 1;      % Cutoff frequency in radians (normalized, 0 < wc < pi)
N_fft = 1024; % FFT length for frequency response resolution
fs = 1;       % Normalized sampling frequency (not strictly needed, but good practice)

% --- 2. Design and Analysis for M = 20 ---
M20 = 20;
n20 = 0:M20;
h_LP20 = sin(wc*(n20 - M20/2)) ./ (pi*(n20 - M20/2));
% Handle the special case where n = M/2 using the limit: h(M/2) = wc/pi
h_LP20(n20 == M20/2) = wc/pi;

% Frequency response for M=20
H_LP20 = fft(h_LP20, N_fft);
w = linspace(-pi, pi, N_fft); % Frequency vector from -pi to pi

% --- Plot Impulse Response M=20 ---
figure('Name', 'Impulse Response M=20', 'Position', [50 50 600 400]);
stem(n20, h_LP20, 'filled', 'MarkerSize', 5, 'LineWidth', 1.5);
grid on;
title(sprintf('Impulse Response h_{LP}(n) for M = %d', M20));
xlabel('Sample Index n');
ylabel('h_{LP}(n)');
% Save figure (uncomment if saving to a folder is required)
% print('figures/hLP_M20', '-dpng', '-r300');


% --- 3. Design and Analysis for M = 64 ---
M64 = 64;
n64 = 0:M64;
h_LP64 = sin(wc*(n64 - M64/2)) ./ (pi*(n64 - M64/2));
% Handle the special case where n = M/2
h_LP64(n64 == M64/2) = wc/pi;

% Frequency response for M=64
H_LP64 = fft(h_LP64, N_fft);

% --- Plot Impulse Response M=64 ---
figure('Name', 'Impulse Response M=64', 'Position', [650 50 600 400]);
stem(n64, h_LP64, 'filled', 'MarkerSize', 5, 'LineWidth', 1.5);
grid on;
title(sprintf('Impulse Response h_{LP}(n) for M = %d', M64));
xlabel('Sample Index n');
ylabel('h_{LP}(n)');
% print('figures/hLP_M64', '-dpng', '-r300');


% --- 4. Compare Magnitude Responses ---
figure('Name', 'Magnitude Response Comparison', 'Position', [350 500 700 500]);
plot(w/pi, abs(fftshift(H_LP20)), 'LineWidth', 2, 'DisplayName', sprintf('M = %d', M20), 'Color', [0.85 0.33 0.1]);
hold on;
plot(w/pi, abs(fftshift(H_LP64)), 'LineWidth', 2, 'DisplayName', sprintf('M = %d', M64), 'Color', [0 0.45 0.74]);
hold off;

grid on;
title(sprintf('Magnitude Response Comparison |H_{LP}(e^{j\\omega})| (\\omega_c/\\pi = %.2f)', wc/pi));
xlabel('Normalized Frequency \omega/\pi');
ylabel('Magnitude |H_{LP}|');
legend('show', 'Location', 'NorthEast');
xlim([-1 1]); % Show the full range from -pi to pi
ylim([0 1.2]);
% print('figures/HLP_compare', '-dpng', '-r300');

disp('Script finished. Three figures generated: hLP M=20, hLP M=64, and HLP Comparison.');
