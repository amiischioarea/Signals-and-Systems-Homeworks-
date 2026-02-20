clc
clear all
close all

%2a
n = 0:0.2:10
x = zeros(size(n))
x = 4 * cos(pi .* n)
subplot(3, 2, 1)
stem(n, x)
grid on
xlabel('n')
ylabel('x[n]')
title('2a')


%2b
x = 2 * sin(3 .* n);
subplot(3,2,2);
stem(n,x) 
grid on
xlabel('n')
ylabel('x[n]')
title('2.b')

%2c
x = 0.9 .^ n .* cos((pi .* n)/10);
subplot(3,2,3);
stem(n,x) 
grid on
xlabel('n')
ylabel('x[n]')
title('2.c')

%2d
t = 0:1:40
x = 4 * sin(5 .* pi .* t - pi/4)
subplot(3,2,4);
plot(t,x)
grid on
xlabel('t')
ylabel('x(t)')
title('2.d')

%2e
x = 2 * sin(8 .* pi .* t) + cos(4 .* pi)
subplot(3,2,5);
plot(t,x)
grid on
xlabel('t')
ylabel('x(t)')
title('2.e')

%2f
x = sin(5 .* pi .* t) + 3 * sin(pi/4)
subplot(3,2,6);
plot(t,x)
grid on
xlabel('t')
ylabel('x(t)')
title('2.f')