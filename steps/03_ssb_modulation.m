% Load the multiplexed audio signal
[audio, Fs] = audioread('multiplexed_audio.wav');

% Set the carrier frequency and time vector
fc = 10000;    % carrier frequency in Hz
t = (0:length(audio)-1)'/Fs;

% Set block size
blockSize = 10000;

% Initialize the modulated signal
usb = zeros(size(audio));

% Modulate the signal block by block
for i = 1:blockSize:length(audio)
    % Get the current block of samples
    block = audio(i:min(i+blockSize-1, length(audio)));
    
    % Modulate the block using SSB modulation
    usb(i:min(i+blockSize-1, length(audio))) = block .* exp(1i*2*pi*fc*t(i:min(i+blockSize-1, length(audio))));
end

% Calculate the baseband signal bandwidth
baseband_bw = Fs/2;

% Calculate the carrier frequency bandwidth
carrier_bw = fc;

% Calculate the total bandwidth
bandwidth = baseband_bw + carrier_bw;

% Display the bandwidth
disp(['Bandwidth of the modulated signal: ', num2str(bandwidth), ' Hz']);

% Plotting the time domain signal
figure;
subplot(2,1,1);
plot(t, real(usb));
xlabel('Time (s)');
ylabel('Amplitude');
title('Modulated Signal (Time Domain)');

% Plotting the frequency domain signal
subplot(2,1,2);
f = linspace(-Fs/2, Fs/2, length(usb));
usb_fft = abs(fftshift(fft(usb)));
plot(f, usb_fft);
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Modulated Signal (Frequency Domain)');

% Save the modulated signal to a file
filename = 'modulated_signal.wav';
audiowrite(filename, real(usb), Fs);
disp(['Modulated signal saved to file: ', filename]);

% Play the modulated signal
sound(real(usb), Fs);
