function roundKeys = aesKeyExpansion(key)
% Expand a 16, 24 or 32 byte key into one 16-byte key per round.
    T = aesTables();
    Nk = numel(key) / 4;
    if ~any(Nk == [4 6 8])
        error('AES key must be 16, 24 or 32 bytes.');
    end
    Nr = Nk + 6;

    w = zeros(4, 4 * (Nr + 1), 'uint8');
    w(:, 1:Nk) = reshape(uint8(key), 4, Nk);
    rcon = 1;

    for i = Nk+1:size(w, 2)
        temp = w(:, i-1);
        if mod(i-1, Nk) == 0
            temp = temp([2 3 4 1]);                       % RotWord
            temp = reshape(T.sbox(double(temp) + 1), 4, 1); % SubWord
            temp(1) = bitxor(temp(1), uint8(rcon));
            rcon = double(T.m2(rcon + 1));
        elseif Nk > 6 && mod(i-1, Nk) == 4
            temp = reshape(T.sbox(double(temp) + 1), 4, 1);
        end
        w(:, i) = bitxor(w(:, i-Nk), temp);
    end

    roundKeys = reshape(w, 16, Nr + 1);
end
