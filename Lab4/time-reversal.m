n = 0:10;
x = (n >= 0) .* (0.7 .^ n);

% Step 1: Extend n to be symmetric about zero
n_full = -10:10;                   

% Step 2: Build the extended signal
x_full = zeros(size(n_full));
x_full(n_full >= 0) = x;          

% Step 3: NOW fliplr correctly computes x[-n], because n_full is symmetric
x_flipped = fliplr(x_full);

% Step 4: Even/odd decomposition
x_even = 0.5 * (x_full + x_flipped);
x_odd  = 0.5 * (x_full - x_flipped);

% Plot using n_full, NOT the original n
figure;
subplot(2,2,1); stem(n_full, x_full, 'k', 'filled'); title('Original x[n]'); grid on;
subplot(2,2,2); stem(n_full, x_flipped, 'm', 'filled'); title('Flipped x[-n]'); grid on;
subplot(2,2,3); stem(n_full, x_even, 'b', 'filled'); title('Even Component'); grid on;
subplot(2,2,4); stem(n_full, x_odd, 'r', 'filled'); title('Odd Component'); grid on;
