figure(1)
T0 = 1;
w0 = 2*pi/T0;
Ts = 0.0005;
t = -1:Ts:2;
x = t-0.1-round(t);
plot(t, x)

N = 8;
ak = fsAnalysis(x, t, T0, Ts, N);


figure(2)
T0 = 1;
w0 = 2*pi/T0;
Ts = 0.01;
t = -1:Ts:2;
x = t-0.1-round(t);
plot(t, x)

N = 8;
ak = fsAnalysis(x, t, T0, Ts, N);