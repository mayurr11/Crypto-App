function caesarMenu(dataDir)
% Submenu for the Caesar cipher
    fprintf('\n---------- Caesar Cipher ----------\n');
    fprintf('  1. Encrypt\n  2. Decrypt\n  0. Back\n');
    choice = strtrim(input('Enter choice: ', 's'));

    if strcmp(choice, '0')
        return;
    elseif strcmp(choice, '1')
        mode = 'encrypt';
    elseif strcmp(choice, '2')
        mode = 'decrypt';
    else
        error('Invalid choice.');
    end

    [data, name] = getInput();

    shift = str2double(input('Shift key (1-255): ', 's'));
    if ~(shift >= 1 && shift <= 255 && shift == fix(shift))
        error('The shift must be a whole number from 1 to 255.');
    end

    result = caesarCipher(data, shift, mode);

    if strcmp(mode, 'encrypt')
        outName = [name '.caesar'];
        fprintf('First bytes (hex): %s\n', sprintf('%02X ', result(1:min(16, end))));
    else
        outName = ['decrypted_' regexprep(name, '\.caesar$', '')];
        fprintf('Result as text: %s\n', char(result));
    end

    writeBytes(fullfile(dataDir, outName), result);
end
