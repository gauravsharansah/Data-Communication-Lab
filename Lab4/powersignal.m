T = 2; % Fundamental period
t_step = 0.0001;

% Test increasing numbers of periods to observe the trend
n_periods_list = [1, 10, 100, 1000, 10000];

fprintf('Periods | Duration(s) | Energy(J) | Power(W)\n');
fprintf('--------|-------------|-----------|----------\n');

for n_periods = n_periods_list
    duration = n_periods * T;
    t = 0:t_step:duration - t_step;
    x = square(2 * pi * (1/T) * t);
    
    E = sum(abs(x).^2) * t_step;     
    P = E / duration;                
    
    fprintf('%7d | %11.1f | %9.3f | %8.4f\n', n_periods, duration, E, P);
end
