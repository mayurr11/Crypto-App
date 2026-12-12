function state = aesDecryptBlocks(blocks, roundKeys)
% AES decryption: the inverse steps in reverse order. blocks is 16xN.
    T = aesTables();
    N = size(blocks, 2);
    Nr = size(roundKeys, 2) - 1;
    invShift = [1 14 11 8 5 2 15 12 9 6 3 16 13 10 7 4];

    state = bitxor(blocks, repmat(roundKeys(:, Nr+1), 1, N));
    for r = Nr:-1:1
        state = state(invShift, :);                               % InvShiftRows
        state = reshape(T.invSbox(double(state) + 1), 16, N);     % InvSubBytes
        state = bitxor(state, repmat(roundKeys(:, r), 1, N));     % AddRoundKey
        if r > 1                                                  % InvMixColumns
            s = reshape(state, 4, []);
            i = double(s) + 1;
            a = i(1, :); b = i(2, :); c = i(3, :); d = i(4, :);
            s(1, :) = bitxor(bitxor(T.m14(a), T.m11(b)), bitxor(T.m13(c), T.m9(d)));
            s(2, :) = bitxor(bitxor(T.m9(a), T.m14(b)), bitxor(T.m11(c), T.m13(d)));
            s(3, :) = bitxor(bitxor(T.m13(a), T.m9(b)), bitxor(T.m14(c), T.m11(d)));
            s(4, :) = bitxor(bitxor(T.m11(a), T.m13(b)), bitxor(T.m9(c), T.m14(d)));
            state = reshape(s, 16, N);
        end
    end
end
