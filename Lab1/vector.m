k = 1:4;
f = [1, 4, -2, (4-2i)];
g = [-3, (5+7i), 6, 2];

r1 = f + g;
r2 = f .* g;
r3 = mean(f);
r4 = mean(abs(f).^2);
fprintf("Sum of vectors is\n")
disp(r1)
fprintf("Dot Product of vectors is\n")
disp(r2)
fprintf("Mean of vector f is\n")
disp(r3)
fprintf("Average energy of vector f is\n")
disp(r4)