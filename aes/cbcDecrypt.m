function out = cbcDecrypt(data, key, iv)
% Reverse of cbcEncrypt, then remove the padding.
    if isempty(data) || mod(numel(data), 16) ~= 0
        error('Ciphertext length must be a multiple of 16 bytes.');
    end
    roundKeys = aesKeyExpansion(key);
    blocks = reshape(uint8(data), 16, []);
    previous = [reshape(uint8(iv), 16, 1) blocks(:, 1:end-1)];
    plain = reshape(bitxor(aesDecryptBlocks(blocks, roundKeys), previous), 1, []);

    pad = double(plain(end));
    if pad < 1 || pad > 16 || any(plain(end-pad+1:end) ~= pad)
        error('Bad padding: wrong key or damaged data.');
    end
    out = plain(1:end-pad);
end
