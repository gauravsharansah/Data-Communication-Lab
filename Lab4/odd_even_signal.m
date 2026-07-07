t_step = 0.05;
T = 40/3;
w0 = 0.15*pi;

n = -T/2:t_step:T/2;

% 1. Generate Signal
x = exp(1i * w0 * n);

% 2. Time-reversal: since n is symmetric about 0
x_flipped = fliplr(x);

% 3. Even/Odd Decomposition
x_even = 0.5 * (x + x_flipped);
x_odd  = 0.5 * (x - x_flipped);

% 4. Compare against analytic prediction
x_even_analytic = cos(w0 * n);
x_odd_analytic  = 1i * sin(w0 * n);

fprintf('Max error, even component vs cos(w0*t): %.2e\n', max(abs(x_even - x_even_analytic)));
fprintf('Max error, odd component vs j*sin(w0*t): %.2e\n', max(abs(x_odd - x_odd_analytic)));

% 5. Plotting
figure;
subplot(2,2,1); stem(n, real(x), 'k', 'filled'); title('Original Signal Re\{x(t)\}'); grid on;
subplot(2,2,2); stem(n, real(x_flipped), 'm', 'filled'); title('Flipped Signal Re\{x(-t)\}'); grid on;
subplot(2,2,3); stem(n, real(x_even), 'b', 'filled'); title('Even Component Re\{x_e(t)\} = cos(\omega_0 t)'); grid on;
subplot(2,2,4); stem(n, real(x_odd), 'r', 'filled'); title('Odd Component Im\{x_o(t)\} = sin(\omega_0 t)'); grid on;
