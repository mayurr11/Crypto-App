function streamMenu(dataDir)
% Submenu for the stream cipher. File layout: nonce(16) + ciphertext
    mode = askMode('Stream Cipher');
    if isempty(mode)
        return;
    end

    [data, name] = loadForMode(mode);
    key = uint8(input('Secret key: ', 's'));
    if isempty(key)
        error('The key cannot be empty.');
    end

    if strcmp(mode, 'encrypt')
        nonce = randomBytes(16);
        result = [nonce streamCipher(data, key, nonce)];
    else
        if numel(data) <= 16
            error('This is not a stream cipher file.');
        end
        result = streamCipher(data(17:end), key, data(1:16));
    end

    saveResult(dataDir, name, result, mode, 'stream');
end
