clc
clear all
close all

u = @(n)(n>=0);
x = @(n)(u(n)-u(n-2));
y = @(n)(0.2.^n .* u(n));

sx = 0; ex = 20; dtx = sx:ex;
sy = 0; ey = 19; dty = sy:ey;
dtv = sx + sy : ex;
v = conv(x(dtx), y(dty));


figure(1)
subplot(3, 1, 1)
stem(dtx,x(dtx),'LineWidth',2)
grid on
axis([0 5 0 2])
xlabel('n') 
ylabel('x[n]')

subplot(3, 1, 2)
stem(dtx,y(dtx),'LineWidth',2)
grid on 
axis([0 5 0 2])
xlabel('n')
ylabel('y[n]')

subplot(3, 1, 3)
stem(dtv,v(1:length(dtv)),'LineWidth',2)
grid on
axis([0 5 0 2])
xlabel('n')
ylabel('v[n]');