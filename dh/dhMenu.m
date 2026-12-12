function dhMenu(dataDir)
% Two people: each makes a key pair and swaps PUBLIC key files.
    fprintf('\n---------- Diffie-Hellman ----------\n');
    fprintf('  1. Create my key pair\n  2. Encrypt for the other person\n');
    fprintf('  3. Decrypt from the other person\n  0. Back\n');
    choice = strtrim(input('Enter choice: ', 's'));

    if strcmp(choice, '0')
        return;
    elseif strcmp(choice, '1')
        person = regexprep(input('Your name: ', 's'), '[^A-Za-z0-9]', '');
        if isempty(person)
            error('Enter a name using letters or numbers.');
        end
        [privateKey, publicKey] = dhKeyPair();
        saveKey(fullfile(dataDir, [person '_dh_private.key']), privateKey);
        saveKey(fullfile(dataDir, [person '_dh_public.key']), publicKey);
        return;
    elseif strcmp(choice, '2')
        mode = 'encrypt';
    elseif strcmp(choice, '3')
        mode = 'decrypt';
    else
        error('Invalid choice.');
    end

    [data, name] = loadForMode(mode);
    myPrivate = loadKey('MY private key file: ', 1);
    theirPublic = loadKey('THEIR public key file: ', 1);
    key = dhSharedKey(myPrivate, theirPublic);

    % Use the shared key with the stream cipher
    if strcmp(mode, 'encrypt')
        nonce = randomBytes(16);
        result = [nonce streamCipher(data, key, nonce)];
    else
        if numel(data) <= 16
            error('This is not a DH encrypted file.');
        end
        result = streamCipher(data(17:end), key, data(1:16));
    end
    saveResult(dataDir, name, result, mode, 'dh');
end
