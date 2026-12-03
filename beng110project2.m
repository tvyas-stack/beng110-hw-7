
clear;
clc;
close all;

% Hypothetical trial data
f = 1:0.25:3;

vA = [1.28 1.42 1.51 1.58 1.61 1.59 1.54 1.45 1.32];
vB = [1.15 1.29 1.40 1.49 1.55 1.62 1.64 1.60 1.55];

% Fit second-degree polynomial to each swimmer
pA = polyfit(f, vA, 2);
pB = polyfit(f, vB, 2);

% Extract quadratic coefficients
AA = pA(1);
BA = pA(2);
CA = pA(3);

AB = pB(1);
BB = pB(2);
CB = pB(3);

% Calculate optimal frequencies
foptA = -BA/(2*AA);
foptB = -BB/(2*AB);

% Check that the vertices are valid maxima
assert(AA < 0 && foptA >= min(f) && foptA <= max(f), ...
    'No valid interior maximum for Swimmer A');

assert(AB < 0 && foptB >= min(f) && foptB <= max(f), ...
    'No valid interior maximum for Swimmer B');

% Calculate maximum predicted velocities
vmaxA = polyval(pA, foptA);
vmaxB = polyval(pB, foptB);

% Generate smooth fitted curves
f_smooth = linspace(1, 3, 200);

vfitA = polyval(pA, f_smooth);
vfitB = polyval(pB, f_smooth);

% Plot trial data and fitted curves
figure;
hold on;

scatter(f, vA, 50, 'b', 'filled');
scatter(f, vB, 50, 'r', 'filled');

plot(f_smooth, vfitA, 'b-', 'LineWidth', 2);
plot(f_smooth, vfitB, 'r-', 'LineWidth', 2);

% Mark predicted optimal frequencies
plot(foptA, vmaxA, 'bp', 'MarkerSize', 14);
plot(foptB, vmaxB, 'rp', 'MarkerSize', 14);

xlabel('Dolphin Kick Frequency (Hz)');
ylabel('Forward Swimming Velocity (m/s)');
title('Effect of Dolphin Kick Frequency on Swimming Velocity');

legend('Swimmer A Data', 'Swimmer B Data', ...
    'Swimmer A Fit', 'Swimmer B Fit', ...
    'Swimmer A Optimum', 'Swimmer B Optimum', ...
    'Location', 'best');

grid on;
hold off;

% Display fitted coefficients
disp('Swimmer A coefficients [A B C]:');
disp(pA);

disp('Swimmer B coefficients [A B C]:');
disp(pB);

% Display calculated results
fprintf('Swimmer A optimal frequency: %.3f Hz\n', foptA);
fprintf('Swimmer A maximum velocity: %.3f m/s\n', vmaxA);

fprintf('Swimmer B optimal frequency: %.3f Hz\n', foptB);
fprintf('Swimmer B maximum velocity: %.3f m/s\n', vmaxB);
