[audio, Fs] = audioread('multiplexed_audio.wav');

% Set the carrier frequency and modulation index
fc = 20000; % Carrier frequency
fm = 1000; % Modulation frequency
beta = 5; % Modulation index

% Calculate the time axis
t = (0:length(audio)-1)/Fs;

% Generate the modulated signal
PM = cos(2*pi*fc*t + beta*sin(2*pi*fm*t));

% Multiply the modulated signal with the voice signal
PM_audio = PM'.*audio;

% Play the modulated voice signal
soundsc(PM_audio, Fs);