clc;clear all;close all;
fs=input('enter the samplying frequency (default value will be equal to 1000): ');
if isempty(fs)
    fs=1000;
end
t1=input('enter the start time (default value will be equal to 0) : ');
if isempty(t1)
    t1=0;
end
t2=input('enter the end time ( default value will be equal to starttime+6 ): ');
if isempty(t2)
    t2=t1+6;
end
n=input('enter the number of breakpoints (default value will be equal to 2) : ');
n=floor(n);
if isempty(n)
    n=2;
end
a=zeros(1,n);
for i= 1:n
    k=input('enter the postion of breakpoints');
    a(i)=k;
end
a=sort(a);
x=[];
t_total=[];
for i= 1:n+1
    t_start=0;t_end=0;
    if n==0
        t_start=t1;
        t_end=t2;
    elseif i==1
        t_start=t1;
        t_end=a(i);
    elseif i==n+1
        t_start=a(i-1);
        t_end=t2;
    else
        t_start=a(i-1);
        t_end=a(i);
    end
    fprintf("\n----------MENU OF SIGNALS----------\n");
    fprintf("1-DC SIGNAL\n");
    fprintf("2-RAMP\n");
    fprintf("3-POLYNOMIAL\n");
    fprintf("4-EXPONENTIAL\n");
    fprintf("5-SINUSOIDAL\n");
    fprintf("6-GAUSSIAN PULSE\n");
    fprintf("7-SAWTOOTH WAVE\n");
    choice=input("Enter the siganl you want: ");
    xs=0;
    t=0;
        switch choice
        case 1 %DC
        amp=input("Enter ampltuide of signal (default value 5): ");
        if isempty(amp)
            amp=5;
        end
            t=linspace(t_start,t_end,floor(t_end*fs)-floor(t_start*fs));
            xs=amp*ones(1,floor(t_end*fs)-floor(t_start*fs));
        case 2 %Ramp
            slope=input("Enter slope of signal (default value 1): ");
            if isempty(slope)
            slope=1;
            end
            intercept=input("Enter interception of signal (default value 0) : ");
            if isempty(intercept)
            intercept=0;
            end
            t=linspace(t_start,t_end,floor(t_end*fs)-floor(t_start*fs));
            xs=slope.*t+intercept;
        case 3 %Polynomial
            order=input("Enter user-defined-order of signal (default value 2) : ");
            if isempty(order)
            order=2;
            end
            amp=input("Enter ampltuide of signal (default value 5): ");
            if isempty(amp)
            amp=5;
            end 
            intercept=input("Enter interception of signal (default value 0) : ");
            if isempty(intercept)
            intercept=0;
            end
            t = linspace(t_start , t_end , floor(t_end*fs)-floor(t_start*fs));
            xs = amp.* (t.^order) + intercept;
        case 4 %Exponential
            amp=input("Enter ampltuide of signal (default value 5): ");
            if isempty(amp)
            amp=5;
            end
            exponent=input("Enter eponent of signal (default value 1): ");
            if isempty(exponent)
            exponent=1;
            end
            t=linspace(t_start,t_end,floor(t_end*fs)-floor(t_start*fs));
            xs=amp.*exp(exponent.*t);
        case 5 %Sinusoidal
            amp=input("Enter ampltuide of signal (default value 5): ");
            if isempty(amp)
            amp=5;
            end
            freq=input("Enter Frequency of signal (default value 1): ");
            if isempty(freq)
            freq=1;
            end
            t = linspace(t_start , t_end , floor(t_end*fs)-floor(t_start*fs));
            xs = amp .* sin(2*pi*freq.*t);
        case 6 %Gaussian
            amp=input("Enter ampltuide of signal (default value 1): ");
            if isempty(amp)
            amp=1;
            end
            mean=input("Enter mean value of signal(default value 0): ");
            if isempty(mean)
            mean=0;
            end
            width=input("Enter width value of signal (default value 2): ");
            if isempty(width)
            width=2;
            end
            t=linspace(t_start,t_end,floor(t_end*fs)-floor(t_start*fs));
            xs=amp * exp( -(t - mean ).^2 / (2 * width^2) );
        case 7 %Sawtooth
            amp=input("Enter ampltuide of signal (default value 1): ");
            if isempty(amp)
            amp=1;
            end
            freq=input("Enter Frequency of signal (default value 1): ");
            if isempty(freq)
            freq=1;
            end
            T = 1/freq;
            t = linspace(t_start , t_end , floor(t_end*fs)-floor(t_start*fs));
            xs = amp .* (2*((t./T)-floor(t./T))-1);
        end
    if i == 1 
        x = xs;
        t_total = t;
    else
        x = [x xs];
        t_total = [t_total , t];
    end
end
figure;
plot(t_total , x);
grid on;
title('original signal');
xlabel("T");
ylabel("X");
while true
fprintf("\n-----MENUE OF OPERATION-----\n");
fprintf("1-AMPLITUDE SCALING\n");
fprintf("2-TIME REVERSE\n");
fprintf("3-TIME SHIFT\n");
fprintf("4-EXPANSION\n");
fprintf("5-COMPERSION\n");
fprintf("6-ADDITION OF RANDOM NOISE\n");
fprintf("7-SMOOTHING USING MOVING AVERAGE\n");
fprintf("8-NONE\n");
w=input("ENTER YOUR CHOICE\n");
switch w
    case 1
        amp=input("Enter ampltuide of signal (default value 5): ");
        if isempty(amp)
            amp=5;
        end
        x=x.*amp;
    case 2
        tnew = zeros(1,length(t_total));
        xreversed=zeros(1,length(x));
        for i = 1:length(x)
            xreversed(i) = x(length(x) - i + 1);
        end
        x=xreversed;
        for i= 1:length(t_total)
            tnew(i)= -t_total(length(t_total)-i+1);
        end
        t_total=tnew;
    case 3
        shift=input("Enter time u want to shift signal with (default value 2): ");
        if isempty(shift)
            shift=2;
        end 
        t_total=t_total+shift;
    case 4 %Expansion
        exp1=input("Enter expansion of signal (default value 2): ");
        if isempty(exp1)
            exp1=2;
        end 
        t_total = t_total .* exp1;
    case 5 %compresion
        comp=input("Enter compression of signal (default value 2): ");
        if isempty(comp)
            comp=2;
        end  
        t_total= t_total ./ comp;
    case 6 %Addition a random noise
        snr=input('Enter SNR value in (linear) (default value 100)');
        if isempty(snr) 
            snr=100;
        end
        P_signal=0;
        for i = 1:length(x)
        P_signal = P_signal + x(i)^2;
        end
        P_signal = P_signal / length(x);
        P_noise = P_signal / snr;
        noise_std = sqrt(P_noise);   

        U1 = rand(1, length(x));  
        U2 = rand(1, length(x));
        gaussian_noise = sqrt(-2 * log(U1)) .* cos(2 * pi * U2);  

        noise = noise_std * gaussian_noise;

        x = x + noise;
    case 7 
        size_w=input('Enter moving average window size (default equal to 2): ');
        if isempty(size_w)
            size_w=2;
        end 
        N_points = length(x); 
        x_smooth = zeros(1, N_points); 
        for i = 1:N_points
            window_sum = 0;
            count = 0;
            for k = 0:size_w
                idx = i - k;
                if idx >= 1
                    window_sum = window_sum + x(idx);
                    count = count + 1;
                end
            end
            x_smooth(i) = window_sum / count;
        end
        x = x_smooth; 
    case 8
        break;

end
figure;
plot(t_total , x);
grid on;
title('Modified Signal');
xlabel("T");
ylabel("X");
end
fs=1000;
t1=-20;
t2=20;
for j=1:10
    break_points=floor(14*rand())+1;
    a=zeros(1,break_points);
    for i= 1:break_points
    a(i)=26*rand()-9;
    end
    a=sort(a);
    x=[];
    t_total=[];
    for i=1:break_points+1
            t_start=0;t_end=0;
    if break_points==0
        t_start=t1;
        t_end=t2;
    elseif i==1
        t_start=t1;
        t_end=a(i);
    elseif i==break_points+1
        t_start=a(i-1);
        t_end=t2;
    else
        t_start=a(i-1);
        t_end=a(i);
    end
    choice=floor(7*rand())+1;
    xs=0;
    t=0;
        switch choice
        case 1 %DC
            amp = -20 + (40) * rand();
            t=linspace(t_start,t_end,floor(t_end*fs)-floor(t_start*fs));
            xs=amp*ones(1,floor(t_end*fs)-floor(t_start*fs));
        case 2 %Ramp
            slope = -10 + (20) * rand();
            intercept = -5 + (10) * rand();
            t=linspace(t_start,t_end,floor(t_end*fs)-floor(t_start*fs));
            xs=slope.*t+intercept;
        case 3 %Polynomial
            order = floor(4*rand())+1;
            amp = -5 + (10) * rand(); 
            intercept = -2 + (4) * rand();
            t = linspace(t_start , t_end , floor(t_end*fs)-floor(t_start*fs));
            xs = amp.* (t.^order) + intercept;
        case 4 %Exponential
            amp = -10 + (20) * rand();
            exponent = -1.5 + (3) * rand();
            t=linspace(t_start,t_end,floor(t_end*fs)-floor(t_start*fs));
            xs=amp.*exp(exponent.*t);
        case 5 %Sinusoidal
            amp = 1 + (14) * rand();
            freq = 0.2 + (4.8) * rand();
            t = linspace(t_start , t_end , floor(t_end*fs)-floor(t_start*fs));
            xs = amp .* sin(2*pi*freq.*t);
        case 6 %Gaussian
            amp = 1 + (19) * rand();
            mean= t_start + (t_end - t_start) * rand();
            width = 0.1 + (2.4) * rand();
            t=linspace(t_start,t_end,floor(t_end*fs)-floor(t_start*fs));
            xs=amp * exp( -(t - mean ).^2 / (2 * width^2) );
        case 7 %Sawtooth
            amp = 1 + (9) * rand();
            freq = 0.1 + (2.9) * rand();
            T = 1/freq;
            t = linspace(t_start , t_end , floor(t_end*fs)-floor(t_start*fs));
            xs = amp .* (2*((t./T)-floor(t./T))-1);
        end
    if i == 1 
        x = xs;
        t_total = t;
    else
        x = [x xs];
        t_total = [t_total , t];
    end
    end
    figure;
    plot(t_total , x);
    grid on;
    xlabel("T");
    ylabel("X");
    title(['Automated Signal ' char(j-1+48)]);
end