t=-5:0.001:5;
x1=(t>=0);
x2= exp(t);
x3= t.*(t>=0);
x4=sin(2*pi*5*t);

x5=x3+x4;
x6=x2.*x4;

figure;
subplot(4,2,1);
plot(t,x1);
xlabel('Time (t)');
ylabel('Unit Step');
grid on;

subplot(4,2,2);
plot(t,x2);
xlabel('Time (t)');
ylabel('Exponential');
grid on;

subplot(4,2,3);
plot(t,x3);
xlabel('Time (t)');
ylabel('Unit Ramp');
grid on;

subplot(4,2,4);
plot(t,x4);
xlabel('Time (t)');
ylabel('Sinusoidal');
grid on;
xlim([-2 2]);

subplot(4,2,5);
plot(t,x5);
xlabel('Time (t)');
ylabel('Sine + Ramp');
grid on;

subplot(4,2,6);
plot(t-5,x1);
xlabel('Time (t)');
ylabel('Shift Unit Step by 5');
grid on;

subplot(4,2,7);
plot(-t,x5);
xlabel('Time (t)');
ylabel('Folding added Signal');
grid on;

subplot(4,2,8);
plot(t,x6);
xlabel('Time (t)');
ylabel('Exponential * Sine');
grid on;
xlim([0 5]);
