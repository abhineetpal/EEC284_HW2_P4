length = 10; % seconds
Fs = 1000; % sampling frequency of 1 kHz (period = 1ms)

t = 0:1/Fs:(length - 1/Fs); % sampling time vector, discretized by the sampling frequency

% Part A

y1 = sin(2*pi*100 * t);
y2 = 10 * sin((2*pi*75 * t) + (pi/2));
y = y1 + y2;

% Time Domain Plot
figure;
plot(t(1:50), y(1:50));
xlabel("Seconds");
ylabel("Amplitude");
title("First 50 ms of Input Signal");

% Power Spectrum
[y_p, f] = pspectrum(y, Fs);

figure;
plot(f, 10*log10(y_p)); % Multiply by 10 instead of 20 since power is squared already
xlim([0, Fs/2 + 1]); % Ignore mirrored side
xlabel("Frequency (Hz)");
ylabel("Power (dB)");
title("Power Spectrum of Input Signal");

% Part B

variances = [0.1, 0.7, 1, 2];

figure;
Ys = cell(4, 1); % storage for noisy signals to find power spectrums later

for i = 1:4
    variance = variances(i);

    noise_term = sqrt(variance) * randn(size(t));
    y_noisy = y + noise_term;

    Ys{i} = y_noisy;

    subplot(4, 1, i);
    plot(t(1:50), y_noisy(1:50));

    xlabel("Seconds");
    ylabel("Amplitude");
    title(sprintf("First 50 ms of Noisy Signal (\\sigma = %.1f)", variance));
end

% Power Spectrum Plots

for i = 1:4
    y_noisy = Ys{i};

    [y_p, f] = pspectrum(y_noisy, Fs);

    subplot(4, 1, i);
    plot(f, 10*log10(y_p));
    xlim([0, Fs/2 + 1]);

    variance = variances(i);
    xlabel("Frequency (Hz)");
    ylabel("Power (dB)");
    title(sprintf("Noisy Signal Power Spectrum (\\sigma = %.1f)", variance));
end

% Part C

Ns = cell(3, 1);
figure;
hold on;

for i = 1:3
    noise = randn(size(t)); % variance is 1, sqrt(1) = 1
    Ns{i} = noise;

    [n_p, f] = pspectrum(noise, Fs);

    plot(f, 10*log10(n_p));
    xlim([0, Fs/2 + 1]);
    xlabel("Frequency (Hz)");
    ylabel("Power (dB)");
    title("Power Spectrums of Random Noises");
end

hold off;

figure;
hold on;

for i = 1:3
    [psd, f] = pwelch(Ns{i}, 250, 50, 500, Fs);

    plot(f, 10*log10(psd));
    xlim([0, Fs/2 + 1]);

    xlabel("Frequency (Hz)");
    ylabel("Power per Hertz (dB/Hz)");
    title("Power Spectral Density (PSD)");
end