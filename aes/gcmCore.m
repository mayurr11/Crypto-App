function [out, tag] = gcmCore(key, iv, input, aad, isEncrypt)
% Shared work for AES-GCM (NIST SP 800-38D), 96-bit IV.
    roundKeys = aesKeyExpansion(key);
    H = aesEncryptBlocks(zeros(16, 1, 'uint8'), roundKeys);
    iv = reshape(uint8(iv), 12, 1);
    input = uint8(input(:).');
    aad = uint8(aad(:).');

    % Counter blocks: IV followed by a 32-bit counter starting at 1
    count = ceil(numel(input) / 16) + 1;
    counter = mod(floor((1:count).' * [1/16777216 1/65536 1/256 1]), 256);
    blocks = [repmat(iv, 1, count); uint8(counter.')];
    stream = aesEncryptBlocks(blocks, roundKeys);

    keyStream = reshape(stream(:, 2:end), 1, []);
    out = bitxor(input, keyStream(1:numel(input)));

    if isEncrypt
        cipher = out;
    else
        cipher = input;
    end

    % The tag covers the extra data, the ciphertext and both lengths
    lengths = 8 * [numel(aad); numel(cipher)];
    lengthBytes = uint8(mod(floor(lengths * (1 ./ 256 .^ (7:-1:0))), 256));
    message = [aad zeros(1, mod(-numel(aad), 16), 'uint8') ...
           cipher zeros(1, mod(-numel(cipher), 16), 'uint8') ...
           reshape(lengthBytes.', 1, [])];
    tag = reshape(bitxor(ghash(H, message), stream(:, 1)), 1, []);
end
