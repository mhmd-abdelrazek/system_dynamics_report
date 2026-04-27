% Step Response & Error at the same plot

s = tf('s');     % Laplace variable
T = 1;

sys = 1 / (T*s + 1);

t = 0:0.001:25;

% step response
[c, t] = step(sys, t);

% error
e = 1 - c;

% plot both
plot(t, c, 'b', t, e, 'r')

grid on
title('Step Response and Error')
xlabel('Time (sec)')
ylabel('Amplitude')
legend('C(t)', 'Error e(t)')