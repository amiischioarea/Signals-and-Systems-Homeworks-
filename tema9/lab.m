clc
clear all
close all

%d
N=2
u=@(t)(t>=0)
n=-N:1:N
t=-3:0.01:3

T=1
f=1/T
dc=0.5

x=@(t)((mod(t+T/4,T)<dc*T))

plot(t,x(t), 'LineWidth', 2)
axis([-3 3 0 1.2])
grid 
legend('semnal pwm')


%2
%exemplul2
function ak=fsAnalysis()