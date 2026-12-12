function kek = kmsGetKey(store, master, version)
% Return a KEK, only if that version exists and is enabled.
    if ~(version >= 1 && version <= numel(store.versions) && version == fix(version))
        error('No KEK with that version number.');
    end
    if ~store.versions(version).enabled
        error('KEK version %d is disabled.', version);
    end
    [kek, ok] = keyUnwrap(store.versions(version).wrapped, master);
    if ~ok
        error('The KEK could not be unwrapped.');
    end
end
