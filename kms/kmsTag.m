function tag = kmsTag(store, master)
% HMAC over the whole key store, so edits to the file are detected.
    text = '';
    for k = 1:numel(store.versions)
        v = store.versions(k);
        text = [text sprintf('%d|%s|%d;', k, toHex(v.wrapped), v.enabled)]; %#ok<AGROW>
    end
    text = [text strjoin(store.log, ';')];
    tag = hmacSha256(master, uint8(text));
end
