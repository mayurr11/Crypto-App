function [cipher, tag] = gcmEncrypt(key, iv, plain, aad)
% AES-GCM encryption. Never reuse an IV with the same key.
    [cipher, tag] = gcmCore(key, iv, plain, aad, true);
end
