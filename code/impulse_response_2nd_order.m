clc;
clear;
close all;

% Fixed parameters
L = 1;      % Henry
C = 1;      % Farad

% Different R values (different damping)
R_values = [0.5, 2, 5];

t = 0:0.01:10;

figure;
hold on;

legends = strings(1, length(R_values));

for i = 1:length(R_values)
    R = R_values(i);
    
    % Transfer function
    num = [1];
    den = [L*C  R*C  1];
    sys = tf(num, den);
    
    % Impulse response
    y = impulse(sys, t);
    plot(t, y, 'LineWidth', 2);
    
    % Damping ratio ζ
    zeta = (R/2) * sqrt(C/L);
    
    % Legend
    legends(i) = sprintf('R=%.1f, \\zeta=%.2f', R, zeta);
end

title('Impulse Response with Different Damping Ratios');
xlabel('Time (s)');
ylabel('Amplitude');
legend(legends, 'Location', 'best');
grid on;