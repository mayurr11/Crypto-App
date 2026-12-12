function Y = ghash(H, data)
% GHASH for GCM: multiply-and-XOR in GF(2^128).
% H is 16x1. data length must be a multiple of 16.
% A lookup table (16 byte positions x 256 values) makes it fast.
    powers = zeros(16, 128, 'uint8');        % H * x^i
    V = double(H(:));
    for i = 1:128
        powers(:, i) = V;
        carry = mod(V(16), 2);
        V = floor(V / 2) + [0; mod(V(1:15), 2) * 128];
        if carry
            V(1) = bitxor(V(1), 225);        % reduce by 0xE1
        end
    end

    lookup = zeros(16, 256, 16, 'uint8');
    for k = 1:16
        for j = 1:8
            has = bitand(0:255, 2^(8-j)) > 0;
            column = powers(:, 8*(k-1) + j);
            lookup(:, has, k) = bitxor(lookup(:, has, k), repmat(column, 1, 128));
        end
    end
    lookup = reshape(lookup, 16, []);

    blocks = reshape(uint8(data), 16, []);
    Y = zeros(16, 1, 'uint8');
    offsets = 256 * (0:15);
    for n = 1:size(blocks, 2)
        X = bitxor(Y, blocks(:, n));
        M = lookup(:, double(X).' + 1 + offsets);
        M = bitxor(M(:, 1:8), M(:, 9:16));
        M = bitxor(M(:, 1:4), M(:, 5:8));
        M = bitxor(M(:, 1:2), M(:, 3:4));
        Y = bitxor(M(:, 1), M(:, 2));
    end
end
