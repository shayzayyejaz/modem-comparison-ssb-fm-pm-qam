classdef receiver_exported < matlab.apps.AppBase

    % Properties that correspond to app components
    properties (Access = public)
        UIFigure           matlab.ui.Figure
        analysisButton     matlab.ui.control.Button
        demultiplexButton  matlab.ui.control.Button
        FMButton           matlab.ui.control.Button
        QAMButton          matlab.ui.control.Button
        PMButton           matlab.ui.control.Button
        SSBButton          matlab.ui.control.Button
        ReceiveButton      matlab.ui.control.Button
    end

    % Callbacks that handle component events
    methods (Access = private)

        % Button pushed function: analysisButton
        function analysisButtonPushed(app, event)
            %ANALYSIS FOR ALL

% Load the demodulated audio signal
[demodulatedSignal, fs] = audioread('multiplexed_audio.wav');

% Calculate the bandwidth
bandwidth = (length(demodulatedSignal) / fs);

% Calculate the noise power
noiseSignal = demodulatedSignal - mean(demodulatedSignal);
noisePower = mean(noiseSignal.^2);

% Calculate the signal power
signalPower = mean(demodulatedSignal.^2);

% Calculate the SNR
SNR = 10 * log10(signalPower / noisePower);

% Estimate the number of transmitted bits
numBits = round(bandwidth * length(demodulatedSignal) / fs); % Estimate based on bandwidth and signal duration

% Time duration in seconds
duration = length(demodulatedSignal) / fs;

% Calculate the data rate
dataRate = numBits / duration;

% Display the bandwidth, SNR, and data rate
disp(['Bandwidth of the demodulated signal: ', num2str(bandwidth), ' Hz']);
disp(['SNR of the demodulated signal: ', num2str(SNR), 'dB']);
disp(['Data Rate: ', num2str(dataRate), ' bits per second']);
        end

        % Button pushed function: demultiplexButton
        function demultiplexButtonPushed(app, event)
            %DEMULTIPLEXED 

% Load the demodulated audio signal
[audioMultiplexed, Fs] = audioread('multiplexed_audio.wav');

% Split the audio signal into four parts
len = length(audioMultiplexed);
len1 = round(len/4);
len2 = round(len1*2);
len3 = round(len1*3);

audio1 = audioMultiplexed(1:len1);
audio2 = audioMultiplexed(len1+1:len2);
audio3 = audioMultiplexed(len2+1:len3);
audio4 = audioMultiplexed(len3+1:len);

% Specify the file paths for saving the demultiplexed audio files
filename1 = 'demultiplexed_audio5.wav';
filename2 = 'demultiplexed_audio6.wav';
filename3 = 'demultiplexed_audio7.wav';
filename4 = 'demultiplexed_audio8.wav';

% Save the demultiplexed audio to files
audiowrite(filename1, audio1, Fs);
audiowrite(filename2, audio2, Fs);
audiowrite(filename3, audio3, Fs);
audiowrite(filename4, audio4, Fs);

disp('Demultiplexed audio saved to files');
        end

        % Button pushed function: PMButton
        function PMButtonPushed(app, event)
            [PM_audio, Fs] = audioread('PM.wav');

% Set the carrier frequency and modulation index
fc = 20000; % Carrier frequency
beta = 5; % Modulation index

% Calculate the time axis
t = (0:length(PM_audio)-1)/Fs;

% Generate the reference carrier signal
carrier_ref = cos(2*pi*fc*t);

% Multiply the modulated signal with the reference carrier signal
mult = PM_audio.*carrier_ref';

% LPF the multiplied signal
[b,a] = butter(10,0.2);
LPF = filter(b,a,mult);

% Differentiate the LPF output
diff_LPF = diff([0; LPF]);

% Perform phase demodulation
phi_hat = zeros(size(LPF));
epsilon = 1e-1; % A small constant to add to the denominator
for i=2:length(LPF)
    phi_hat(i) = phi_hat(i-1) + diff_LPF(i-1)/(LPF(i-1) + epsilon);
end

% Play the demodulated voice signal
soundsc(phi_hat, Fs);
        end

        % Button pushed function: FMButton
        function FMButtonPushed(app, event)
            [z, Fs] = audioread('FM.wav');
            % Specify modulation parameters
fc = 10000; % carrier frequency (Hz)
kf = 100; % frequency deviation (Hz)


% FM demodulation
demod_signal = fmdemod(z, fc, Fs, kf);

% Time vector
t = linspace(0, length(demod_signal)/Fs, length(demod_signal));

% Plot the waveform of the demodulated signal
figure;
plot(t, demod_signal);
xlabel('Time (s)');
ylabel('Amplitude');
title('Demodulated audio waveform');

% Play the demodulated audio signal
sound(demod_signal, Fs);

        end

        % Button pushed function: SSBButton
        function SSBButtonPushed(app, event)
            % Load the multiplexed audio signal
[audio, Fs] = audioread('SSB.wav');

% Set intermediate frequency (IF)
IF = 5000;   % Intermediate frequency in Hz

% Demodulate the signal using SSB modulation and downconversion
demodulated = audio .* exp(-1i*2*pi*IF*(0:length(audio)-1)'/Fs);

% Plotting the time domain signal
figure;
subplot(2,1,1);
plot((0:length(demodulated)-1)/Fs, real(demodulated));
xlabel('Time (s)');
ylabel('Amplitude');
title('Demodulated Signal (Time Domain)');

% Plotting the frequency domain signal
subplot(2,1,2);
N = length(demodulated);
f = (-Fs/2 : Fs/N : Fs/2 - Fs/N);
fft_demodulated = abs(fftshift(fft(demodulated, N)));
plot(f, fft_demodulated);
xlabel('Frequency (Hz)');
ylabel('Magnitude');
title('Demodulated Signal (Frequency Domain)');

% Save the demodulated signal to a file
filename = 'demodulated_signal.wav';
audiowrite(filename, real(demodulated), Fs);
disp(['Modulated signal saved to file: ', filename]);

% Play the demodulated audio signal
sound(real(demodulated), Fs);

        end

        % Button pushed function: ReceiveButton
        function ReceiveButtonPushed(app, event)
                           % Load the modulated audio signal
[audio, Fs] = audioread('FM.wav');

% Create an audio player object
player = audioplayer(audio, Fs);

% Start playing the audio
playblocking(player);
        end
    end

    % Component initialization
    methods (Access = private)

        % Create UIFigure and components
        function createComponents(app)

            % Create UIFigure and hide until all components are created
            app.UIFigure = uifigure('Visible', 'off');
            app.UIFigure.Position = [100 100 640 480];
            app.UIFigure.Name = 'MATLAB App';

            % Create ReceiveButton
            app.ReceiveButton = uibutton(app.UIFigure, 'push');
            app.ReceiveButton.ButtonPushedFcn = createCallbackFcn(app, @ReceiveButtonPushed, true);
            app.ReceiveButton.Position = [44 184 100 23];
            app.ReceiveButton.Text = 'Receive';

            % Create SSBButton
            app.SSBButton = uibutton(app.UIFigure, 'push');
            app.SSBButton.ButtonPushedFcn = createCallbackFcn(app, @SSBButtonPushed, true);
            app.SSBButton.Position = [184 254 100 23];
            app.SSBButton.Text = 'SSB';

            % Create PMButton
            app.PMButton = uibutton(app.UIFigure, 'push');
            app.PMButton.ButtonPushedFcn = createCallbackFcn(app, @PMButtonPushed, true);
            app.PMButton.Position = [184 196 100 23];
            app.PMButton.Text = 'PM';

            % Create QAMButton
            app.QAMButton = uibutton(app.UIFigure, 'push');
            app.QAMButton.Position = [184 134 100 23];
            app.QAMButton.Text = 'QAM';

            % Create FMButton
            app.FMButton = uibutton(app.UIFigure, 'push');
            app.FMButton.ButtonPushedFcn = createCallbackFcn(app, @FMButtonPushed, true);
            app.FMButton.Position = [184 73 100 23];
            app.FMButton.Text = 'FM';

            % Create demultiplexButton
            app.demultiplexButton = uibutton(app.UIFigure, 'push');
            app.demultiplexButton.ButtonPushedFcn = createCallbackFcn(app, @demultiplexButtonPushed, true);
            app.demultiplexButton.Position = [315 183 100 23];
            app.demultiplexButton.Text = 'demultiplex';

            % Create analysisButton
            app.analysisButton = uibutton(app.UIFigure, 'push');
            app.analysisButton.ButtonPushedFcn = createCallbackFcn(app, @analysisButtonPushed, true);
            app.analysisButton.Position = [455 183 100 23];
            app.analysisButton.Text = 'analysis';

            % Show the figure after all components are created
            app.UIFigure.Visible = 'on';
        end
    end

    % App creation and deletion
    methods (Access = public)

        % Construct app
        function app = receiver_exported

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