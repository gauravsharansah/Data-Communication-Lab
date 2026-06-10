t = -10:0.001:10;
x = 5*exp(-0.2*t).*sin(2*pi*t);

figure;
plot(t, x, 'b', 'LineWidth', 1.5);
xlabel('Time (t)');
ylabel('Amplitude x(t)');
title('Signal: x(t) = 5*exp(-0.2*t).*sin(2*pi*t)');
grid on;
xlim([-10 10]);