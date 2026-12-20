% Load the audio files
[audio1, fs1] = audioread('recorded_audio.wav');
[audio2, fs2] = audioread('recorded_audio1.wav');
[audio3, fs3] = audioread('recorded_audio2.wav');
[audio4, fs4] = audioread('recorded_audio3.wav');

% Concatenate the audio signals
audioMultiplexed = vertcat(audio1, audio2, audio3, audio4);

% Calculate the bandwidth
bandwidth = fs1;

% Display the bandwidth
disp(['Bandwidth of the multiplexed audio signal: ', num2str(bandwidth), ' Hz']);

% Save the multiplexed audio to a file
filename = 'multiplexed_audio.wav';
audiowrite(filename, audioMultiplexed, fs1);
disp(['Multiplexed audio saved to file: ', filename]);

% Play the multiplexed audio
sound(audioMultiplexed, fs1);
