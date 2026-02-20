clc
clear all
close all

t=-2:0.01:3
u=@(t)(t>=0)
x=@(u,t)((u(t)-u(t-2)))
y=@(u,t)(t.*x(u,2*t)-(t-2).*x(u,2*t-2))

figure
subplot(2, 1, 1)
plot(t,x(u,t), 'LineWidth',1)
grid on

subplot(2, 1, 2)
plot(t,y(u,t), 'LineWidth',1)
grid on

