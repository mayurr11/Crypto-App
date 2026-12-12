function out = cbcEncrypt(data, key, iv)
% AES in CBC mode with PKCS7 padding.
    roundKeys = aesKeyExpansion(key);
    pad = 16 - mod(numel(data), 16);
    blocks = reshape([uint8(data) repmat(uint8(pad), 1, pad)], 16, []);

    previous = reshape(uint8(iv), 16, 1);
    for i = 1:size(blocks, 2)
        previous = aesEncryptBlocks(bitxor(blocks(:, i), previous), roundKeys);
        blocks(:, i) = previous;
    end
    out = reshape(blocks, 1, []);
end
