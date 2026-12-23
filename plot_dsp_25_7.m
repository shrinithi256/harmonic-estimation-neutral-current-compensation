Ineutral = out.NeutralCurrent.Data;
t = out.NeutralCurrent.Time;
size(Ineutral)
size(t)
figure
plot(t,Ineutral,'LineWidth',1.5)
grid on
xlabel('Time (s)')
ylabel('Neutral Current (A)')
title('Neutral Current')
Fs = 1/(t(2)-t(1));      % Sampling frequency
L = length(Ineutral);

Y = fft(Ineutral);

P2 = abs(Y/L);

P1 = P2(1:L/2+1);

P1(2:end-1)=2*P1(2:end-1);

f = Fs*(0:(L/2))/L;

figure
plot(f,P1,'LineWidth',1.5)
grid on
xlabel('Frequency (Hz)')
ylabel('Magnitude')
title('FFT of Neutral Current')
xlim([0 1000])
fundamental = 60;

[~,idxFund] = min(abs(f-fundamental));

FundAmp = P1(idxFund);

harmonics = P1;

harmonics(idxFund)=0;

THD = sqrt(sum(harmonics.^2))/FundAmp*100;

fprintf('THD = %.2f %%\n',THD);
