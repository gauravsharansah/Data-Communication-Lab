tspan = [0 15];      % time interval in seconds
y0 = 2;               % initial condition

dydt = @(t, y) 2*cos(2*t) - 4*y;   % rearranged: dy/dt = 2cos(2t) - 4y

[t, y] = ode45(dydt, tspan, y0);

figure;
plot(t, y, 'b', 'LineWidth', 1.5);
grid on;
xlabel('Time, t (sec)');
ylabel('y(t)');
title('Solution of dy/dt + 4y(t) = 2cos(2t), y(0) = 2');
