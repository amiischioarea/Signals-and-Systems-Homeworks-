clc
clear all
close all

%1
figure(1)

%1a
u0=@(t)(t>=0)
A = 2
t = -10:0.1:10
i = -A *  u0(t)
subplot(3, 3, 1)
plot(t, i, 'LineWidth', 1)
grid on


%1b
u0=@(t)(t>=0)
A = 2
T = 2
t = -10:0.1:10
i = -A* u0(t + T)
subplot(3, 3, 2)
plot(t, i, 'LineWidth', 1)
grid on


%1c
u0=@(t)(t>=0)
A = 2
T = 2
t = -10:0.1:10
i = -A* u0(t - T)
subplot(3, 3, 3)
plot(t, i, 'LineWidth', 1)
grid on


%1d
u0=@(t)(t>=0)
A = 2
t = -10:0.1:10
i = A* u0(-t)
subplot(3, 3, 4)
plot(t, i, 'LineWidth', 1)
grid on

%1e
u0=@(t)(t>=0)
A = 2
T = 2
t = -10:0.1:10
i = A* u0(-t + T)
subplot(3, 3, 5)
plot(t, i, 'LineWidth', 1)
grid on

%1f
u0=@(t)(t>=0)
A = 2
T = 2
t = -10:0.1:10
i = A* u0(-t + T)
subplot(3, 3, 6)
plot(t, i, 'LineWidth', 1)
grid on

%1g
u0=@(t)(t>=0)
A = 2
t = -10:0.1:10
i = -A* u0(-t )
subplot(3, 3, 7)
plot(t, i, 'LineWidth', 1)
grid on


%1h
u0=@(t)(t>=0)
A = 2
T = 2
t = -10:0.1:10
i = -A* u0(-t + T)
subplot(3, 3, 8)
plot(t, i, 'LineWidth', 1)
grid on


%1i
u0=@(t)(t>=0)
A = 2
T = 2
t = -10:0.1:10
i = -A* u0(- t - T)
subplot(3, 3, 9)
plot(t, i, 'LineWidth', 1)
grid on


%3-prim
figure(2)
n=-6:6
u0=@(n)(n>=0)
x=@(n)(n/2 .*  (u0(n + 4) - u0(n - 5)))
stem(n, x(n), 'Linewidth', 1)
grid on
xlabel('n')
ylabel('x[n]')


%3-secund
figure(3)
subplot(3, 3, 1)
stem(n, x(2-n), 'Linewidth', 1)
grid on

subplot(3, 3, 2)
stem(n, x(2+n), 'Linewidth', 1)
grid on

u0=@(n)(n>=0)
subplot(3, 3, 3)
stem(n, x(-n).*u0(n)+x(n), 'LineWidth', 1)
grid on

subplot(3, 3, 4)
stem(n, x(2+n)+x(-1-n), 'Linewidth', 1)
grid on

u0=@(n)(n>=0)
subplot(3, 3, 5)
stem(n, x(3 * n) .* u0(n - 1), 'Linewidth', 1)
grid on

u0=@(n)(n>=0)
subplot(3, 3, 6)
stem(n, x(1 + n) .* (u0(n + 3) - u0(-n)), 'Linewidth', 1)
grid on

u0=@(n)(n>=0)
subplot(3, 3, 7)
stem(n, x(n) .* ( u0(n - 4) - u0(n - 3)), 'Linewidth', 1)
grid on
