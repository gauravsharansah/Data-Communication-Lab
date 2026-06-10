clc;
clear;

t = -5:0.001:5;
x1=(t==0)
x2=(t>=0)
x3= exp(t)
x4= t.*(t>=0)
x5=sin(2*pi*5*t)
x6=rand(size(t))

figure;
subplot(3,2,1);
plot(t,x1);
xlabel('Time (t)');
ylabel('Unit Impulse');
grid on;

subplot(3,2,2);
plot(t,x2);
xlabel('Time (t)');
ylabel('Unit Step');
grid on;

subplot(3,2,3);
plot(t,x3);
xlabel('Time (t)');
ylabel('Exponential');
grid on;

subplot(3,2,4);
plot(t,x4);
xlabel('Time (t)');
ylabel('Unit Ramp');
grid on;

subplot(3,2,5);
plot(t,x5);
xlabel('Time (t)');
ylabel('Sinusoidal');
grid on;
xlim([-2 2]);

subplot(3,2,6);
plot(t,x6);
xlabel('Time (t)');
ylabel('Random');
grid on;
xlim([-0.5 0.5]);
