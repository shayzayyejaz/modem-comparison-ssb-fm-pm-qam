function multiplexGUI()
    % Create the GUI figure
    fig = figure('Name', 'Audio Multiplexer', 'NumberTitle', 'off', 'Position', [100, 100, 400, 300]);

    % Create buttons for selecting audio files
    for i = 1:4
        uicontrol('Style', 'pushbutton', 'String', sprintf('Select File %d', i), 'Position', [50, 250-50*i, 100, 30],...
            'Callback', {@selectFileCallback, i});
    end

    % Create a button to perform the multiplexing
    uicontrol('Style', 'pushbutton', 'String', 'Multiplex', 'Position', [250, 100, 100, 50], 'Callback', @multiplexCallback);

    % Create a text box to display the status
    statusText = uicontrol('Style', 'text', 'Position', [50, 50, 300, 30]);

    % Initialize audio data variables
    audioData = cell(1, 4);
    fileSelected = zeros(1, 4);

    % Callback function for selecting audio files
    function selectFileCallback(~, ~, index)
        [filename, filepath] = uigetfile('*.wav', sprintf('Select File %d', index));
        if isequal(filename, 0) || isequal(filepath, 0)
            return;
        end
        audioData{index} = audioread(fullfile(filepath, filename));
        fileSelected(index) = 1;
        set(statusText, 'String', sprintf('File %d selected.', index));
    end

    % Callback function for multiplexing the audio files
    function multiplexCallback(~, ~)
        if sum(fileSelected) < 4
            set(statusText, 'String', 'Please select all four files.');
            return;
        end

        % Perform the multiplexing
        multiplexedData = [audioData{1}; audioData{2}; audioData{3}; audioData{4}];

        % Write the multiplexed audio to a file
        [savefile, savepath] = uiputfile('*.wav', 'Save Multiplexed Audio');
        if isequal(savefile, 0) || isequal(savepath, 0)
            set(statusText, 'String', 'Multiplexing canceled.');
            return;
        end
        audiowrite(fullfile(savepath, savefile), multiplexedData, 44100);

        set(statusText, 'String', 'Multiplexing completed.');
    end
end
