function [data, name] = loadForMode(mode)
% Encrypt accepts text or a file. Decrypt always reads a saved file.
    if strcmp(mode, 'encrypt')
        [data, name] = getInput();
    else
        [data, name] = getFile('Encrypted file path: ');
    end
end
