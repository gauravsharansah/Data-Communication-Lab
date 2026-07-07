t_step1 = 0.001;
t = -50:t_step1:50;
x = sin(2*pi*5*t);

t_step2 = 0.01;
t2 = -50:t_step2:50;
x2 = sin(2*pi*5*t2);

energy_dt = sum(abs(x).^2) * t_step1;
energy_dt2 = sum(abs(x2).^2) * t_step2;

E_true = 50;

fprintf('t_step = %.3f -> Energy = %.5f, Error = %.10e\n', t_step1, energy_dt, abs(energy_dt - E_true));
fprintf('t_step = %.3f -> Energy = %.5f, Error = %.10e\n', t_step2, energy_dt2, abs(energy_dt2 - E_true));
