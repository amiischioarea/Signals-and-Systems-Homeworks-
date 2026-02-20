clc
clear all
close all

alfa = pi/8;
u = @(n)(n>=0)
dir = @(n)(n==0)
h1 = @(n)(alfa.^n .* u(n))
h2 = @(n)(sin(8.*n))
x = @(n)(dir(n) - alfa .* dir(n-1))

sh1 = 0; eh1 = 20; dh1 = sh1:eh1;
sh2 = 0; eh2 = 20; dh2 = sh2:eh2;
sx = 0; ex = 20; dtx = sx:ex;

dh1x = sh1+sx : eh1
h1x = conv(x(dtx+1),h1(dh1+1))

dh2x = sh1+sx+sh2 : eh1
h2x = conv(h1x,h2(dh2+1))

figure(3)
subplot(3, 1, 1)
plot(dh1x,h1x(1:length(dh1x)),'LineWidth',2)
axis([0 10 -0.15 0])
grid on
xlabel('n')
ylabel('h1[n]')

subplot(3, 1, 2);
plot(dh2x,h2x(1:length(dh2x)),'LineWidth',2)
axis([0 10 -0.2 0.2])
grid on
xlabel('n')
ylabel('h2[n]')

subplot(3, 1, 3);
plot(dtx,x(1:length(dtx)),'LineWidth',2)
axis([0 10 -0.4 0])
grid on
xlabel('n')
ylabel('x[n]')