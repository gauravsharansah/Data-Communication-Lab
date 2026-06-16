n = -2:10;
x = [1:7, 6:-1:1];     

[xf, nf]        = sigfold(x, n);           % xf(n) = x(-n)
[term1, nterm1] = sigshift(xf, nf, 3);     % term1(n) = xf(n-3) = x(3-n)

[xs2, ns2]      = sigshift(x, n, 2);       % xs2(n) = x(n-2)
[term2, nterm2] = sigmult(x, n, xs2, ns2); % term2(n) = x(n)*x(n-2)

[x2, n2] = sigadd(term1, nterm1, term2, nterm2);

figure;
plot(n2, x2);
grid on;
xlabel('n'); ylabel('x2(n)');
title('x2(n) = x(3-n) + x(n)x(n-2)');
xlim([-7 12]);

function [y, ny] = sigadd(x1, n1, x2, n2)
    ny = min(min(n1),min(n2)) : max(max(n1),max(n2));
    y1 = zeros(1, length(ny)); y2 = zeros(1, length(ny));
    y1((ny >= min(n1)) & (ny <= max(n1))) = x1;
    y2((ny >= min(n2)) & (ny <= max(n2))) = x2;
    y = y1 + y2;
end

function [y, ny] = sigshift(x, n, n0)
    y = x; ny = n + n0;
end

function [y, n] = sigfold(x, n)
    y = fliplr(x); n = -fliplr(n);
end

function [y, ny] = sigmult(x1, n1, x2, n2)
    ny = min(min(n1),min(n2)) : max(max(n1),max(n2));
    y1 = zeros(1,length(ny)); y2 = zeros(1,length(ny));
    y1((ny>=min(n1))&(ny<=max(n1))) = x1;
    y2((ny>=min(n2))&(ny<=max(n2))) = x2;
    y = y1 .* y2;
end
