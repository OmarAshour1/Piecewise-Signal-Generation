clc; clear all; close all;
fs = 1000;
ts = 1/fs;

t1 = 0:ts:(2-ts); 
x1 = exp(-2*t1);
t2 = 2:ts:20; 
x2 = exp(-0.5*t2) .* cos(4*pi*t2);

x = [x1 x2];
t = [t1 t2];

figure;
subplot(2 ,2 ,1);
plot(t,x);
title("x(t)");
xlabel("Time (s)");

X = fftshift(fft(x))*ts;
N = length(x);
f = (-N/2:N/2-1)*(fs/N);
w = 2*pi*f;

subplot(2,2,3);
plot(w , abs(X));
title("|X(w)|");
xlim([-50 50]);
xlabel("w (rad/s)");

subplot(2,2,4);
plot(w,angle(X));
title("angle X(w)");
xlim([-50 50]);
xlabel("w (rad/s)");
n = N;
% --- Unshifted FFT for bandwidth calculation ---
X = fft(x) * (1/fs);

Nhalf = floor(n/2) + 1;
f_pos = (0:Nhalf-1) * (fs/n);
w_pos = 2*pi*f_pos;

% --- One-sided ESD ---
ESD = zeros(1, Nhalf);
for k = 1:Nhalf
    ESD(k) = 2 * abs(X(k))^2;
end

ESD(1) = ESD(1) / 2;   % DC term

if n/2 == floor(n/2)
    ESD(end) = ESD(end) / 2;   % Nyquist term for even n
end

% --- Cumulative energy ---
dF = f_pos(2) - f_pos(1);

cum_energy = zeros(1, Nhalf);
running_energy = 0;
for k = 1:Nhalf
    running_energy = running_energy + ESD(k) * dF;
    cum_energy(k) = running_energy;
end

E_total = cum_energy(end);

% --- Find 95% bandwidth edge ---
threshold = 0.95 * E_total;
idx_bw = 1;
for k = 1:Nhalf
    if cum_energy(k) >= threshold
        idx_bw = k;
        break;
    end
end

BW_Hz  = f_pos(idx_bw);  
BW_rad = 2*pi*BW_Hz;       
FULL_BW_rad = 2 * BW_rad;   

fprintf('95%% Energy Bandwidth = %.4f rad/s\n', BW_rad);