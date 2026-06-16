t=-5:0.1:10;
x1=(t>=0);
x2= exp(t);
x3= 2.*(t>=0);
x4=sin(2*pi*5*t);

x5=x1+x3;
x6=x3.*x4;

figure;
subplot(4,2,1);
stem(t,x1);
xlabel('Time (t)');
ylabel('Unit Step');
grid on;
xlim([-5 5]);

subplot(4,2,2);
stem(t,x2);
xlabel('Time (t)');
ylabel('Exponential');
grid on;
xlim([-5 5]);

subplot(4,2,3);
stem(t,x3);
xlabel('Time (t)');
ylabel('Double Step');
grid on;
xlim([-5 5]);

subplot(4,2,4);
stem(t,x4);
xlabel('Time (t)');
ylabel('Sinusoidal');
grid on;
xlim([-2 2]);

subplot(4,2,5);
stem(t,x5);
xlabel('Time (t)');
ylabel('Addition of Step Signals');
grid on;
xlim([-5 5]);

subplot(4,2,6);
stem(t-5,x2);
xlabel('Time (t)');
ylabel('Shift Exponential by 5');
grid on;
xlim([-5 0]);

subplot(4,2,7);
stem(-t,x5);
xlabel('Time (t)');
ylabel('Folding added Signal');
grid on;
xlim([-5 5]);

subplot(4,2,8);
stem(t,x6);
xlabel('Time (t)');
ylabel('Double Step * Sine');
grid on;
xlim([-5 5]);
