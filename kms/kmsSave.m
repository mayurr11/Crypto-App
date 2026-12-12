function kmsSave(dataDir, store, master)
% Seal the store with a tag and write it to disk.
    store.tag = kmsTag(store, master);
    save(fullfile(dataDir, 'kms_store.mat'), 'store');
end
