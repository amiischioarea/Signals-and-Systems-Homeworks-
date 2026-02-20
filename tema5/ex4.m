clc
clear all
close all

t = -5:0.01:5
u = @(t)(t>=0)
x = @(u,t)(4*u(t) - 4*u(t-1))
y = @(u,t)((1-exp(-2*t)).*x(u,t))

figure(5)
plot(t, y(u,t), 'LineWidth',2)
grid on
axis([-5 5 0 3.5])
xlabel('t')
ylabel('x(t)')