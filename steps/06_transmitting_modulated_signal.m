% Load the modulated audio signal
[audio, Fs] = audioread('modulated_signal.wav');

% Create an audio player object
player = audioplayer(audio, Fs);

% Start playing the audio
play(player);
