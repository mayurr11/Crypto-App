function wrapped = keyWrap(plainKey, kek)
% AES Key Wrap (RFC 3394): encrypt one key with another.
    roundKeys = aesKeyExpansion(kek);
    blocks = reshape(uint8(plainKey), 8, []);
    count = size(blocks, 2);
    check = repmat(uint8(166), 8, 1);              % 0xA6 A6 ...

    for round = 0:5
        for b = 1:count
            mixed = aesEncryptBlocks([check; blocks(:, b)], roundKeys);
            step = count * round + b;
            stepBytes = uint8(mod(floor(step ./ 256 .^ (7:-1:0)), 256)).';
            check = bitxor(mixed(1:8), stepBytes);
            blocks(:, b) = mixed(9:16);
        end
    end
    wrapped = [check.' reshape(blocks, 1, [])];
end
