% Input: Impulse 
s = tf('s');        % define Laplace variable
T = 1;              % time constant

sys = 1 / (T*s + 1);   % transfer function

t = 0:0.001:25;     % time vector

impulse(sys, t)     % impulse response

grid on
title('Impulse Response')
xlabel('Time (sec)')
ylabel('C(t)')