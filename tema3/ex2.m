clc 
clear all
close all

%2a
figure(1)
x=@(t)(4*cos(5*pi*t)-pi/4)
subplot(3,3,1)
fplot(x, [-0.75 0.75]);
grid on
xlabel('t') 
ylabel('x(t)')

%2b
x=@(t)((t>=0) + 2 * sin (3 * t));
subplot(3,3,2)
fplot(x,[-5 5]) 
grid on
xlabel('t') 
ylabel('x(t)')

%2c
x=@(t)(3*cos(4*t)+sin(pi*t))
subplot(3,3,3)
fplot(x,[-4 4]) 
grid on 
xlabel('t') 
ylabel('x(t)')

%2d
x=@(t)(cos(2*pi*t)+2*cos(4*pi*t)+sin(pi*t));
subplot(3,3,4);
fplot(x,[-3 3])
grid on
xlabel('t') 
ylabel('x(t)')

%2e
x=@(t)(4*cos(3*pi*t+pi/2)+2*cos(8*pi*t+pi/2));
subplot(3,3,5)
fplot(x,[-2 2]) 
grid on 
xlabel('t') 
ylabel('x(t)')

%2f
x=@(t)(4*cos(3*pi*t+pi/2)+4*cos(10*pi*t-pi/2))
subplot(3,3,6)
fplot(x,[-1 1]) 
grid on 
xlabel('t')
ylabel('x(t)')

%2g
n = -2:0.1:2;
x = 4 * cos(pi * n - 2);
subplot(3,3,7);
stem(n,x) 
grid on 
xlabel('n') 
ylabel('x[n]')

%2h
n = -2:0.1:2
x = 2 * sin(3 * n)
subplot(3,3,8)
stem(n,x) 
grid on
xlabel('n') 
ylabel('x[n]')

%2i
n = -4:0.1:4;
x = 4 * cos(0.5 * pi * n + pi/4)
subplot(3,3,9)
stem(n,x)
grid on 
xlabel('n')
ylabel('x[n]');