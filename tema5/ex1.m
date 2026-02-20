figure(1)
t=-2:0.001:2;
u=@(t)(t>=0);
x=@(u,t)((u(t+1)-u(t)).*(t+1)+(u(t)-u(t-1)).*(1-t));
y=@(u,t)((x(u,t)+x(u,t-1))./2);
subplot(2,1,1);plot(t,x(u,t));;grid on;
subplot(2,1,2);plot(t,y(u,t));grid on;

figure(2)
n=-1:6;
x=@(n)(n==0)
y=@(x,n)(3.*x(n-1)+6.*x(n-4)+x(n-2)+2.*x(n-5));
stem(n,y(x,n));