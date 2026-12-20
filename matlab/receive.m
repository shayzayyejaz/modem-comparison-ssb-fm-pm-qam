% Set the duration and sample rate for recording
duration = 20; % Duration in seconds
sample_rate = 44100; % Sample rate in Hz

% Create an audiorecorder object
recorder = audiorecorder(sample_rate, 16, 1); % Mono recording

% Start recording
disp('Recording started. Press any key to stop...');
recordblocking(recorder, duration);

% Retrieve the recorded signal
received_signal = getaudiodata(recorder);

% Play the received signal
sound(received_signal, sample_rate);
