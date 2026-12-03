% Dolphin kick frequency values (Hz)
frequency = 1.0:0.25:3.0;

% Model-predicted swimming velocity (m/s)
velocity = 1.60 - 0.30*(frequency - 2.0).^2;

% Display results
results = table(frequency', velocity', ...
    'VariableNames', {'Frequency_Hz', 'Velocity_m_s'});

disp(results);


% Plot frequency versus swimming velocity
figure;
plot(frequency, velocity, 'o-', 'LineWidth', 2);

xlabel('Dolphin Kick Frequency (Hz)');
ylabel('Swimming Velocity (m/s)');
title('Effect of Dolphin Kick Frequency on Swimming Velocity');

grid on;