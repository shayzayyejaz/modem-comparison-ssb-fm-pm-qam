% Create an audio recorder object
recorder = audiorecorder(Fs, 16, 1);

% Start recording the audio
record(recorder);

% Wait for the recording to finish (adjust the duration if needed)
duration = 5;  % Specify the duration of the recording in seconds
pause(duration);

% Stop the recording
stop(recorder);

% Retrieve the recorded audio data
audio_rec = getaudiodata(recorder);

% Save the recorded audio to a file
audiowrite('received_audio.wav', audio_rec, Fs);
