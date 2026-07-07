%x[n] = e^(j·0.15πn)
w0 = 0.15 * pi;
ratio = w0 / (2*pi);
[k, N] = rat(ratio);

if ratio == round(ratio) || isfinite(N)
    fprintf('w0/(2*pi) = %d/%d --> rational --> x[n] is periodic\n', k, N);
    fprintf('Fundamental period N = %d\n', N);
else
    fprintf('w0/(2*pi) is irrational --> x[n] is NOT periodic\n');
end
