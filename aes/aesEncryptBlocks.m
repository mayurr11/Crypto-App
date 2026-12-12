function state = aesEncryptBlocks(blocks, roundKeys)
% AES encryption (FIPS 197). blocks is 16xN: one block per column.
    T = aesTables();
    N = size(blocks, 2);
    Nr = size(roundKeys, 2) - 1;
    shiftRows = [1 6 11 16 5 10 15 4 9 14 3 8 13 2 7 12];

    state = bitxor(blocks, repmat(roundKeys(:, 1), 1, N));
    for r = 1:Nr
        state = reshape(T.sbox(double(state) + 1), 16, N);     % SubBytes
        state = state(shiftRows, :);                           % ShiftRows
        if r < Nr                                              % MixColumns
            s = reshape(state, 4, []);
            i = double(s) + 1;
            a = s(1, :); b = s(2, :); c = s(3, :); d = s(4, :);
            s(1, :) = bitxor(bitxor(T.m2(i(1,:)), T.m3(i(2,:))), bitxor(c, d));
            s(2, :) = bitxor(bitxor(T.m2(i(2,:)), T.m3(i(3,:))), bitxor(a, d));
            s(3, :) = bitxor(bitxor(T.m2(i(3,:)), T.m3(i(4,:))), bitxor(a, b));
            s(4, :) = bitxor(bitxor(T.m2(i(4,:)), T.m3(i(1,:))), bitxor(b, c));
            state = reshape(s, 16, N);
        end
        state = bitxor(state, repmat(roundKeys(:, r+1), 1, N)); % AddRoundKey
    end
end
