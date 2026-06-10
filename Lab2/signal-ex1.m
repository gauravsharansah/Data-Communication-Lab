t = -5:0.001:5;
x = 5*sin(2*pi*t).*cos(pi*t - 8);

figure;
plot(t, x, 'b', 'LineWidth', 1.5);
xlabel('Time (t)');
ylabel('Amplitude x(t)');
title('Signal: x(t) = 5sin(2\pit)cos(\pit - 8)');
grid on;
xlim([-5 5]);