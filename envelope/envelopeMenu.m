function envelopeMenu(dataDir)
% Sender seals a file; receiver opens it with the KMS password.
    fprintf('\n---------- Secure Send / Receive ----------\n');
    fprintf('  1. Send (encrypt)\n  2. Receive (decrypt)\n');
    fprintf('  3. Tamper test\n  0. Back\n');
    choice = strtrim(input('Enter choice: ', 's'));
    if strcmp(choice, '0')
        return;
    end

    if strcmp(choice, '1')
        [data, name] = getInput();
        [store, master] = kmsOpen(dataDir);
        enabled = find([store.versions.enabled]);
        if isempty(enabled)
            error('No enabled key. Rotate a new one in Key management.');
        end
        version = enabled(end);
        env = envelopeSeal(data, name, kmsGetKey(store, master, version), version);
        envFile = fullfile(dataDir, [name '.envelope.mat']);
        save(envFile, 'env');
        fprintf('Saved: %s\n', envFile);
        store = kmsLog(store, sprintf('SEAL with KEK v%d', version));
        kmsSave(dataDir, store, master);

    elseif strcmp(choice, '2') || strcmp(choice, '3')
        loaded = load(strtrim(input('Envelope file path: ', 's')));
        env = loaded.env;
        [store, master] = kmsOpen(dataDir);
        kek = kmsGetKey(store, master, env.kekVersion);

        if strcmp(choice, '2')
            data = envelopeOpen(env, kek);
            [~, base, ext] = fileparts(env.name);
            saveResult(dataDir, [base ext], data, 'decrypt', 'envelope');
            store = kmsLog(store, sprintf('OPEN with KEK v%d', env.kekVersion));
            kmsSave(dataDir, store, master);
        else
            env.cipher(1) = bitxor(env.cipher(1), uint8(1));   % flip one bit
            try
                envelopeOpen(env, kek);
                fprintf('WARNING: the change was NOT detected.\n');
            catch err
                fprintf('One bit was changed. Result: %s\n', err.message);
            end
        end
    else
        error('Invalid choice.');
    end
end
