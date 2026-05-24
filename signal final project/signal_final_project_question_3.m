clc;clear all;close all;
fs = 1000;
ts = 1/fs;

t = -2:ts:2;
f = (t + 2) .* (t >= -2 & t < 0) + 2 .* (t >= 0 & t <= 2);

nneg=-15:-1;
npos=1:15;

n = nneg;
Fnneg = (1 ./(pi.*pi.*n.*n)) - (((-1).^n) ./ (pi.*pi.*n.*n)) - (((-1).^n) ./ (pi.*n.*j));

n = npos;
Fnpos = (1 ./(pi.*pi.*n.*n)) - (((-1).^n) ./ (pi.*pi.*n.*n)) - (((-1).^n) ./ (pi.*n.*j));

F0 = 3/2;

n=[nneg,0,npos];
Fn=[Fnneg,F0,Fnpos];

k=0;
for t=-2:ts:2
k=k+1;
fapprox(k)=sum(Fn.*(exp(j*n*pi*t/2)));
end

t=-2:ts:2;
fexact=f;
plot(t,fapprox,t,fexact);