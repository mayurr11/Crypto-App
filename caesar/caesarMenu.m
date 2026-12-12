function caesarMenu(dataDir)
% Submenu for the Caesar cipher
    mode = askMode('Caesar Cipher');
    if isempty(mode)
        return;
    end

    [data, name] = loadForMode(mode);

    shift = str2double(input('Shift key (1-255): ', 's'));
    if ~(shift >= 1 && shift <= 255 && shift == fix(shift))
        error('The shift must be a whole number from 1 to 255.');
    end

    result = caesarCipher(data, shift, mode);
    saveResult(dataDir, name, result, mode, 'caesar');
end
