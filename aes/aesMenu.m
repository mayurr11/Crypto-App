function aesMenu(dataDir)
% AES-256-CBC with a password, protected by HMAC (encrypt-then-MAC).
% File layout: salt(16) + iv(16) + ciphertext + tag(32)
    mode = askMode('AES Block Cipher');
    if isempty(mode)
        return;
    end

    [data, name] = loadForMode(mode);
    password = input('Password: ', 's');
    if isempty(password)
        error('The password cannot be empty.');
    end

    if strcmp(mode, 'encrypt')
        salt = randomBytes(16);
        iv = randomBytes(16);
    else
        if numel(data) < 80
            error('This is not an AES file from this program.');
        end
        salt = data(1:16);
        iv = data(17:32);
    end

    % One password gives two separate keys
    master = deriveKey(password, salt, kdfIterations());
    encKey = hmacSha256(master, uint8('encrypt'));
    macKey = hmacSha256(master, uint8('authenticate'));

    if strcmp(mode, 'encrypt')
        body = [salt iv cbcEncrypt(data, encKey, iv)];
        result = [body hmacSha256(macKey, body)];
    else
        body = data(1:end-32);
        if ~isequal(hmacSha256(macKey, body), data(end-31:end))
            error('Wrong password, or the file was changed.');
        end
        result = cbcDecrypt(body(33:end), encKey, iv);
    end

    saveResult(dataDir, name, result, mode, 'aes');
end
