function otpMenu(dataDir)
% Submenu for the one-time pad
    mode = askMode('One-Time Pad');
    if isempty(mode)
        return;
    end

    [data, name] = loadForMode(mode);

    if strcmp(mode, 'encrypt')
        key = randomBytes(numel(data));     % new pad every time
        writeBytes(fullfile(dataDir, [name '.otpkey']), key);
    else
        key = getFile('Pad key file path: ');
    end

    result = oneTimePad(data, key, mode);
    saveResult(dataDir, name, result, mode, 'otp');
end
