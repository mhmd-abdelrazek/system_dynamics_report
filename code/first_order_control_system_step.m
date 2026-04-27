% Input: Step
s = tf('s');     % Laplace variable
T = 1;

sys = 1 / (T*s + 1);

t = 0:0.001:25;

step(sys, t)

grid on
title('Step Response')
xlabel('Time (sec)')
ylabel('C(t)')