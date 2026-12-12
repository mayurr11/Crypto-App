function [plainKey, ok] = keyUnwrap(wrapped, kek)
% Reverse of keyWrap. ok is false for a wrong key or changed data.
    roundKeys = aesKeyExpansion(kek);
    wrapped = reshape(uint8(wrapped), 8, []);
    check = wrapped(:, 1);
    blocks = wrapped(:, 2:end);
    count = size(blocks, 2);

    for round = 5:-1:0
        for b = count:-1:1
            step = count * round + b;
            stepBytes = uint8(mod(floor(step ./ 256 .^ (7:-1:0)), 256)).';
            mixed = aesDecryptBlocks([bitxor(check, stepBytes); blocks(:, b)], roundKeys);
            check = mixed(1:8);
            blocks(:, b) = mixed(9:16);
        end
    end
    ok = all(check == 166);
    plainKey = reshape(blocks, 1, []);
end
