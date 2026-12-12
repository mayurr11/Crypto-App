function kmsMenu(dataDir)
% Submenu for key management
    fprintf('\n---------- Key Management ----------\n');
    fprintf('  1. Rotate (create new key)\n  2. Disable a key\n');
    fprintf('  3. List keys\n  4. Show audit log\n  0. Back\n');
    choice = strtrim(input('Enter choice: ', 's'));
    if strcmp(choice, '0')
        return;
    end
    if ~any(strcmp(choice, {'1', '2', '3', '4'}))
        error('Invalid choice.');
    end

    [store, master] = kmsOpen(dataDir);

    if strcmp(choice, '1')
        store = kmsAddKey(store, master);
        kmsSave(dataDir, store, master);
    elseif strcmp(choice, '2')
        version = str2double(input('Version to disable: ', 's'));
        kmsGetKey(store, master, version);          % checks it is valid
        store.versions(version).enabled = false;
        store = kmsLog(store, sprintf('DISABLE KEK v%d', version));
        kmsSave(dataDir, store, master);
        fprintf('[KMS] Version %d disabled.\n', version);
    elseif strcmp(choice, '3')
        states = {'DISABLED', 'ENABLED'};
        for k = 1:numel(store.versions)
            fprintf('KEK v%d : %s\n', k, states{store.versions(k).enabled + 1});
        end
    else
        fprintf('%s\n', store.log{:});
    end
end
