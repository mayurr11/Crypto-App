function env = envelopeSeal(data, name, kek, version)
% 1. new random data key  2. encrypt data with AES-GCM
% 3. wrap the data key with the KEK
    dataKey = randomBytes(32);
    env.name = name;
    env.kekVersion = version;
    env.iv = randomBytes(12);
    aad = uint8(sprintf('%s|%d', name, version));
    [env.cipher, env.tag] = gcmEncrypt(dataKey, env.iv, data, aad);
    env.wrappedKey = keyWrap(dataKey, kek);
end
