clc
clear all
close all

t=-3:0.01:4
u = @(t)(t>=0);
x1 = @(u,t)(u(t) - u(t-2));
x2 = @(u,t)(x1(u,t) + x1(u,t+1));
x3 = @(u,t)(x1(u,t-2) + x1(u,t+2));
x4 = @(u,t)(-3*x1(u,t+2));
x5 = @(u,t)(-x1(u,t));


figure(1)
subplot(3,2,1)
plot(t,x1(u,t),'LineWidth',2)
grid on
axis([-3 4 0 1])
xlabel('t')
ylabel('x1(t)')

subplot(3,2,2)
plot(t,x2(u,t),'LineWidth',2) 
grid on 
axis([-3 4 0 2])
xlabel('t') 
ylabel('x2(t)')

subplot(3,2,3)
plot(t,x3(u,t),'LineWidth',2) 
grid on
axis([-3 4 0 3]) 
xlabel('t')
ylabel('x3(t)')

subplot(3,2,4);
plot(t,x4(u,t),'LineWidth',2) 
grid on 
axis([-3 4 -3 0])
xlabel('t')
ylabel('x4(t)')

subplot(3,2,5)
plot(t,x5(u,t),'LineWidth',2) 
grid on
axis([-3 4 -1 0]) 
xlabel('t') 
ylabel('x5(t)')



y1 = @(u,t)(t.*x1(u,2*t) - (t-2).*x1(u,2*t-2));
y2 = @(u,t)(t.*x2(u,2*t) - (t-2).*x2(u,2*t-2));
y3 = @(u,t)(t.*x3(u,2*t) - (t-2).*x3(u,2*t-2));
y4 = @(u,t)(t.*x4(u,2*t) - (t-2).*x4(u,2*t-2));
y5 = @(u,t)(t.*x5(u,2*t) - (t-2).*x5(u,2*t-2));

figure(2)
subplot(3,2,1)
plot(t,y1(u,t),'LineWidth',2) 
grid on 
axis([-3 4 0 1]) 
xlabel('t')
ylabel('y1(t)')

subplot(3,2,2)
plot(t,y2(u,t),'LineWidth',2)
grid on 
axis([-3 4 -0.5 2])
xlabel('t')
ylabel('y2(t)')

subplot(3,2,3);
plot(t,y3(u,t),'LineWidth',2)
grid on 
axis([-3 4 -1 2])
xlabel('t') 
ylabel('y3(t)')

subplot(3,2,4)
plot(t,y4(u,t),'LineWidth',2) 
grid on 
axis([-3 4 -6 3])
xlabel('t') 
ylabel('y4(t)')

subplot(3,2,5)
plot(t,y5(u,t),'LineWidth',2)
grid on 
axis([-3 4 -1 0])
xlabel('t');
ylabel('y5(t)')

