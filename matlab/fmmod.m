% Load audio file
[y, Fs] = audioread('multiplexed_audio.wav');

% Time vector
t = linspace(0, length(y)/Fs, length(y));

% Plot the waveform of the audio signal
figure;
plot(t, y);
xlabel('Time (s)');
ylabel('Amplitude');
title('Audio waveform');

% Specify modulation parameters
fc = 10000; % carrier frequency (Hz)
kf = 100; % frequency deviation (Hz)

% FM modulation
mod_signal = fmmod(y, fc, Fs, kf);

% Plot the waveform of the modulated signal
figure;
plot(t, mod_signal);
xlabel('Time (s)');
ylabel('Amplitude');
title('FM modulated waveform');

% Play the modulated signal
sound(mod_signal, Fs);




