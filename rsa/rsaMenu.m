function rsaMenu(dataDir)
% Submenu for RSA
    fprintf('\n---------- RSA ----------\n');
    fprintf('  1. Generate keys\n  2. Encrypt (public key)\n');
    fprintf('  3. Decrypt (private key)\n  0. Back\n');

    switch strtrim(input('Enter choice: ', 's'))
        case '1'
            [publicKey, privateKey] = rsaGenerateKeys();
            saveKey(fullfile(dataDir, 'rsa_public.key'), publicKey);
            saveKey(fullfile(dataDir, 'rsa_private.key'), privateKey);
            fprintf('Public (e, n): %.0f, %.0f\n', publicKey);
        case '2'
            [data, name] = getInput();
            key = loadKey('Public key file: ', 2);
            saveResult(dataDir, name, rsaEncrypt(data, key), 'encrypt', 'rsa');
        case '3'
            [data, name] = getFile('Encrypted file path: ');
            key = loadKey('Private key file: ', 2);
            saveResult(dataDir, name, rsaDecrypt(data, key), 'decrypt', 'rsa');
        case '0'
        otherwise
            error('Invalid choice.');
    end
end
