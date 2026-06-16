n = -2:10;
x = [1:7, 6:-1:1];

[x1s, n1s] = sigshift(x, n, 5);     % gives x(n-5)
[x2s, n2s] = sigshift(x, n, -4);    % gives x(n+4)

[y, ny] = sigadd(2*x1s, n1s, -3*x2s, n2s);   % 2x(n-5) - 3x(n+4)

figure;
plot(ny, y);
grid on;
xlabel('n'); ylabel('y(n)');
title('y(n) = 2x(n-5) - 3x(n+4)');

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
