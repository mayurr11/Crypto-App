function store = kmsAddKey(store, master)
% Make a new key-encryption key (KEK). Only its wrapped form is stored.
    version = numel(store.versions) + 1;
    store.versions(version).wrapped = keyWrap(randomBytes(32), master);
    store.versions(version).enabled = true;
    store = kmsLog(store, sprintf('CREATE KEK v%d', version));
    fprintf('[KMS] Created KEK version %d.\n', version);
end
