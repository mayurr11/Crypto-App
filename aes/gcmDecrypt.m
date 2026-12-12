function [plain, ok] = gcmDecrypt(key, iv, cipher, aad, tag)
% AES-GCM decryption. Returns no plaintext if the tag is wrong.
    [plain, expected] = gcmCore(key, iv, cipher, aad, false);
    ok = isequal(expected, uint8(tag(:).'));
    if ~ok
        plain = uint8([]);
    end
end
