
clc;clear all;close all;
fs=1000;
t=linspace(-10,10,20*fs);
x1=(sin(2*t)./(2*t)).*cos(3*pi*t);
x2=(t>=-2&t<=2).*cos(3*pi*t);
figure(1);
subplot(2,1,1)
plot(t,x1);
xlim([-10 10]);
xlabel("Time");
ylabel("Magnitude");
grid on;
title('X1(t)');
subplot(2,1,2);
plot(t,x2);
xlim([-10 10]);
xlabel("Time");
ylabel("Magnitude");
grid on;
title('X2(t)');
x1=fftshift(fft(x1));
x2=fftshift(fft(x2));
x1_mag=abs(x1)./fs;x1_phase=angle(x1);
x2_mag=abs(x2)./fs;x2_phase=angle(x2);
fvec=linspace(-500,500,20*fs);
fvec=fvec*2*pi;
figure(2);
subplot(2,2,1)
plot(fvec,x1_mag);
xlim([-20 20]);
ylim([0 0.9]);
xlabel("(rad\sec)");
ylabel("Magnitude");
title('X1-Magnitute specturme');
grid on;
subplot(2,2,2)
plot(fvec,x1_phase);
xlim([-15 15]);
xlabel("(rad\sec)");
ylabel("Magnitude");
title('X1-phase specturme');
grid on;
subplot(2,2,3)
plot(fvec,x2_mag);
xlim([-20 20]);
ylim([0 2.5]);
xlabel("rad\sec");
ylabel("Magnitude");
title('X2-Magnitute specturme');
grid on;
subplot(2,2,4)
plot(fvec,x2_phase);
xlim([-20 20]);
xlabel("rad\sec");
ylabel("Magnitude");
title('X2-phase specturme');
grid on;
