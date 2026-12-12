function [store, master] = kmsOpen(dataDir)
% Load the key store using its password, or create a new one.
    storeFile = fullfile(dataDir, 'kms_store.mat');

    if exist(storeFile, 'file')
        loaded = load(storeFile);
        store = loaded.store;
        password = input('KMS password: ', 's');
        master = deriveKey(password, store.salt, kdfIterations());
        if ~isequal(kmsTag(store, master), store.tag)
            error('Wrong password, or the key store was changed.');
        end
    else
        fprintf('No key store yet. Creating one.\n');
        password = input('New KMS password (8+ characters): ', 's');
        if numel(password) < 8
            error('The password is too short.');
        end
        if ~strcmp(password, input('Repeat password: ', 's'))
            error('The passwords do not match.');
        end
        store.salt = randomBytes(16);
        store.versions = struct('wrapped', {}, 'enabled', {});
        store.log = {};
        master = deriveKey(password, store.salt, kdfIterations());
        store = kmsAddKey(store, master);
        kmsSave(dataDir, store, master);
    end
end
