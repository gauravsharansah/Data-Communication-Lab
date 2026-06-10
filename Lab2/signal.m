t  = -5:0.001:5;
t2 = -10:0.001:10;

x = 5*sin(2*pi*t) .* cos(pi*t - 8);
y = 5*exp(-0.2*t2) .* sin(2*pi*t2);   

figure;
hold on;
plot(t,  x,  'r', 'LineWidth', 1.5);   % Signal i  — red
plot(t2, y,  'b', 'LineWidth', 1.5);   % Signal ii — blue
hold off;

xlabel('Time (t)');
ylabel('Amplitude');
title('Signals x(t) and y(t)');
legend('i', 'ii');
grid on;
xlim([-10 10]);