clc 
clear all
close all

figure(1)
%1a
x=@(t)(2*cos(pi*t-acos(-1/2)))
subplot(2, 2, 1)
fplot(x, [-3,3])
grid on
xlabel('t')
ylabel('x(t)')

%1b
x=@(t)(t>=0)+sin((2*t*pi/3))
subplot(2, 2, 2)
fplot(x, [-6,6]); 
grid on
xlabel('t') 
ylabel('x(t)')

%1c
n=-5:5;
x=cos(pi*n)
subplot(2, 2, 3)
stem(n,x)
grid on

%1d
t = 5:0.05:36
x = 5 - mod(t, 10)
subplot(2,2,4)
plot(t,x)
grid on
