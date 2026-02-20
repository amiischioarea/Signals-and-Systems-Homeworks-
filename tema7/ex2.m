clc
clear all
close all

u = @(n)(n==0);
x = @(n)(u(n) + 2.*u(n-1) - u(n-3));
h = @(n)(2.*u(n+1) + 2.*u(n-1));
sx = -2; ex = 4; dtx = sx:ex;
sh = -4; eh = 4; dth = sh:eh;

dty1 = sx + sh : ex;
y1 = conv(x(dtx),h(dth));

figure(2)
subplot(3, 3, 1);
stem(dtx,x(dtx),'LineWidth',2)
grid on
axis([-1 4 -1 2])
xlabel('n')
ylabel('x[n]')

subplot(3, 3, 2)
stem(dth,h(dth),'LineWidth',2)
grid on
axis([-2 2 0 2])
xlabel('n')
ylabel('h[n]')

subplot(3, 3, 3)
stem(dty1,y1(1:length(dty1)),'r','LineWidth',2)
grid on
axis([-2 4 -2 4])
xlabel('n') 
ylabel('y1[n]')


dty2 = sx + sh : ex;
y2 = conv(x(dtx+1),h(dth));

subplot(3, 3, 4);
stem(dtx,x(dtx+1),'-b','LineWidth',2)
grid on
axis([-1 4 -1 2])
xlabel('n')
ylabel('x[n+1]')

subplot(3, 3, 5);
stem(dth,h(dth+2),'LineWidth',2)
grid on
axis([-2 2 0 2])
xlabel('n')
ylabel('h[n]')

subplot(3, 3, 6);
stem(dty2,y2(1:length(dty2)),'r','LineWidth',2)
grid on
axis([-3 4 -2 4])
xlabel('n')
ylabel('y2[n]');



dty3 = sx+sh : ex
y3 = conv(x(dtx),h(dth+2))

subplot(3, 3, 7);
stem(dtx,x(dtx),'LineWidth',2)
grid on
axis([-1 4 -1 2])
xlabel('n')
ylabel('x[n]')

subplot(3, 3, 8);
stem(dth,h(dth+2),'-b','LineWidth',2)
grid on
axis([-4 0 0 2]) 
xlabel('n')
ylabel('h[n+2]')

subplot(3, 3, 9);
stem(dty3,y3(1:length(dty3)),'r','LineWidth',2)
grid on
axis([-4 3 -2 4])
xlabel('n')
ylabel('y3[n]');