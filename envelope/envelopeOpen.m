function data = envelopeOpen(env, kek)
% 1. unwrap the data key  2. decrypt and check the GCM tag
    [dataKey, ok] = keyUnwrap(env.wrappedKey, kek);
    if ~ok
        error('The data key could not be unwrapped.');
    end
    aad = uint8(sprintf('%s|%d', env.name, env.kekVersion));
    [data, ok] = gcmDecrypt(dataKey, env.iv, env.cipher, aad, env.tag);
    if ~ok
        error('Tag check failed: the data was changed.');
    end
end
