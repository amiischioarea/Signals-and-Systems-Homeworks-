clc
clear all
close all

figure
x=@(t)(4*cos(pi*t-arccos(1/4)))
fplot(x, [-2, 3])
grid on
xlabel('t')
ylabel('x(n)')
