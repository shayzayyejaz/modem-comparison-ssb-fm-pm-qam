classdef transmitter_exported < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure         matlab.ui.Figure
        FMButton         matlab.ui.control.Button
        QAMButton        matlab.ui.control.Button
        PMButton         matlab.ui.control.Button
        SSBButton        matlab.ui.control.Button
        multiplexButton  matlab.ui.control.Button
        sound2Button     matlab.ui.control.Button
        sound4Button     matlab.ui.control.Button
        sound3Button     matlab.ui.control.Button
        sound1Button     matlab.ui.control.Button
    end

   

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: sound1Button
        function sound1ButtonPushed(app, event)
              % Load the modulated audio signal
[audio, Fs] = audioread('recorded_audio.wav');

% Create an audio player object
player = audioplayer(audio, Fs);

% Start playing the audio
playblocking(player);

        end

        % Button pushed function: sound2Button
        function sound2ButtonPushed(app, event)
                % Load the modulated audio signal
[audio, Fs] = audioread('recorded_audio1.wav');

% Create an audio player object
player = audioplayer(audio, Fs);

% Start playing the audio
playblocking(player);
        end

        % Button pushed function: sound3Button
        function sound3ButtonPushed(app, event)
                % Load the modulated audio signal
[audio, Fs] = audioread('recorded_audio2.wav');

% Create an audio player object
player = audioplayer(audio, Fs);

% Start playing the audio
playblocking(player);
        end

        % Button pushed function: sound4Button
        function sound4ButtonPushed(app, event)
                % Load the modulated audio signal
[audio, Fs] = audioread('recorded_audio3.wav');

% Create an audio player object
player = audioplayer(audio, Fs);

% Start playing the audio
playblocking(player);
        end

        % Button pushed function: multiplexButton
        function multiplexButtonPushed(app, event)
                % Load the modulated audio signal
[audio, Fs] = audioread('multiplexed_audio.wav');

% Create an audio player object
player = audioplayer(audio, Fs);

% Start playing the audio
playblocking(player);
        end

        % Button pushed function: SSBButton
        function SSBButtonPushed(app, event)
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

% Calculate the bandwidth
bandwidth = 2 * (length(usb) / Fs);

% Display the bandwidth
disp(['Bandwidth of the modulated signal: ', num2str(bandwidth), ' Hz']);

% Plotting the time domain signal
figure;
subplot(2,1,1);
plot(real(usb));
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
        end

        % Button pushed function: PMButton
        function PMButtonPushed(app, event)
           % Load the multiplexed audio signal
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
        end

        % Button pushed function: FMButton
        function FMButtonPushed(app, event)
            % Load audio file
[y, Fs] = audioread('multiplexed_audio.wav');

% Time vector
t = linspace(0, length(y)/Fs, length(y));

% Plot the waveform of the audio signal
figure;
subplot(2,1,1);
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
subplot(2,1,2);
plot(t, mod_signal);
xlabel('Time (s)');
ylabel('Amplitude');
title('FM modulated waveform');

% Play the modulated signal
sound(mod_signal, Fs);
%% 

% Save the recorded audio to a file
filename = 'modsignal.wav';
audiowrite(filename,mod_signal , Fs);
disp(['Recorded audio saved to file: ', filename]);

        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Position = [100 100 804 683];
            app.UIFigure.Name = 'MATLAB App';

            % Create sound1Button
            app.sound1Button = uibutton(app.UIFigure, 'push');
            app.sound1Button.ButtonPushedFcn = createCallbackFcn(app, @sound1ButtonPushed, true);
            app.sound1Button.Position = [40 522 111 40];
            app.sound1Button.Text = 'sound 1';

            % Create sound3Button
            app.sound3Button = uibutton(app.UIFigure, 'push');
            app.sound3Button.ButtonPushedFcn = createCallbackFcn(app, @sound3ButtonPushed, true);
            app.sound3Button.Position = [40 379 111 37];
            app.sound3Button.Text = 'sound 3';

            % Create sound4Button
            app.sound4Button = uibutton(app.UIFigure, 'push');
            app.sound4Button.ButtonPushedFcn = createCallbackFcn(app, @sound4ButtonPushed, true);
            app.sound4Button.Position = [40 313 111 35];
            app.sound4Button.Text = 'sound 4';

            % Create sound2Button
            app.sound2Button = uibutton(app.UIFigure, 'push');
            app.sound2Button.ButtonPushedFcn = createCallbackFcn(app, @sound2ButtonPushed, true);
            app.sound2Button.Position = [40 446 111 38];
            app.sound2Button.Text = 'sound 2';

            % Create multiplexButton
            app.multiplexButton = uibutton(app.UIFigure, 'push');
            app.multiplexButton.ButtonPushedFcn = createCallbackFcn(app, @multiplexButtonPushed, true);
            app.multiplexButton.Position = [228 402 135 73];
            app.multiplexButton.Text = 'multiplex';

            % Create SSBButton
            app.SSBButton = uibutton(app.UIFigure, 'push');
            app.SSBButton.ButtonPushedFcn = createCallbackFcn(app, @SSBButtonPushed, true);
            app.SSBButton.Position = [448 522 104 40];
            app.SSBButton.Text = 'SSB';

            % Create PMButton
            app.PMButton = uibutton(app.UIFigure, 'push');
            app.PMButton.ButtonPushedFcn = createCallbackFcn(app, @PMButtonPushed, true);
            app.PMButton.Position = [448 447 104 37];
            app.PMButton.Text = 'PM';

            % Create QAMButton
            app.QAMButton = uibutton(app.UIFigure, 'push');
            app.QAMButton.Position = [448 379 104 37];
            app.QAMButton.Text = 'QAM';

            % Create FMButton
            app.FMButton = uibutton(app.UIFigure, 'push');
            app.FMButton.ButtonPushedFcn = createCallbackFcn(app, @FMButtonPushed, true);
            app.FMButton.Position = [448 313 104 35];
            app.FMButton.Text = 'FM';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = transmitter_exported

            % Create UIFigure and components
            createComponents(app)

            % Register the app with App Designer
            registerApp(app, app.UIFigure)

            if nargout == 0
                clear app
            end
        end

        % Code that executes before app deletion
        function delete(app)

            % Delete UIFigure when app is deleted
            delete(app.UIFigure)
        end
    end
end