% Self test: compares the code with published standard test values.
baseDir = fileparts(fileparts(mfilename('fullpath')));
folders = {'utils','caesar','onetimepad','stream','aes','hashing', ...
           'rsa','dh','envelope','kms'};
for i = 1:numel(folders)
    addpath(fullfile(baseDir, folders{i}));
end

msg = uint8('Test message 123');
plain = fromHex('00112233445566778899aabbccddeeff').';
rk128 = aesKeyExpansion(uint8(0:15));
rk256 = aesKeyExpansion(uint8(0:31));
[c, t] = gcmEncrypt(zeros(1,16,'uint8'), zeros(1,12,'uint8'), zeros(1,16,'uint8'), []);
[pub, priv] = rsaGenerateKeys();
[a, A] = dhKeyPair();
[b, B] = dhKeyPair();
kek = uint8(0:31);
env = envelopeSeal(msg, 'a.txt', kek, 1);

names = {'SHA-256 (FIPS 180)', 'HMAC (RFC 4231)', 'AES-128 (FIPS 197)', ...
         'AES-256 (FIPS 197)', 'AES decrypt', 'GCM (NIST)', 'Key wrap (RFC 3394)', ...
         'CBC round trip', 'Stream round trip', 'RSA round trip', 'DH same key', ...
         'Envelope round trip'};
results = [
    strcmp(toHex(sha256(uint8('abc'))), 'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad')
    strcmp(toHex(hmacSha256(uint8('Jefe'), uint8('what do ya want for nothing?'))), '5bdcc146bf60754e6a042426089575c75a003f089d2739839dec58b964ec3843')
    strcmp(toHex(aesEncryptBlocks(plain, rk128)), '69c4e0d86a7b0430d8cdb78070b4c55a')
    strcmp(toHex(aesEncryptBlocks(plain, rk256)), '8ea2b7ca516745bfeafc49904b496089')
    isequal(aesDecryptBlocks(aesEncryptBlocks(plain, rk256), rk256), plain)
    strcmp(toHex(c), '0388dace60b6a392f328c2b971b2fe78') && strcmp(toHex(t), 'ab6e47d42cec13bdf53a67b21257bddf')
    strcmp(toHex(keyWrap(fromHex('00112233445566778899aabbccddeeff000102030405060708090a0b0c0d0e0f'), kek)), '28c9f404c4b810f4cbccb35cfb87f8263f5786e2d80ed326cbc7f0e71a99f43bfb988b9b7a02dd21')
    isequal(cbcDecrypt(cbcEncrypt(msg, kek, uint8(1:16)), kek, uint8(1:16)), msg)
    isequal(streamCipher(streamCipher(msg, kek, uint8(1:16)), kek, uint8(1:16)), msg)
    isequal(rsaDecrypt(rsaEncrypt(msg, pub), priv), msg)
    isequal(dhSharedKey(a, B), dhSharedKey(b, A))
    isequal(envelopeOpen(env, kek), msg)
];

labels = {'FAIL', 'PASS'};
for i = 1:numel(names)
    fprintf('%s  %s\n', labels{results(i) + 1}, names{i});
end
fprintf('%d of %d tests passed.\n', sum(results), numel(results));
