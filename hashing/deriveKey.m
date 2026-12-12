function key = deriveKey(password, salt, iterations)
% PBKDF2-HMAC-SHA-256: turns a password into a 32-byte key.
% Many iterations make password guessing slower.
    password = uint8(password(:).');
    if numel(password) > 64
        password = sha256(password);
    end
    password = [password zeros(1, 64 - numel(password), 'uint8')];

    % The two HMAC pads never change, so compress them only once
    inner = sha256Compress(sha256Start(), bitxor(password, uint8(54)));
    outer = sha256Compress(sha256Start(), bitxor(password, uint8(92)));
    tail = uint8([128 zeros(1, 29) 3 0]);        % padding for 64+32 bytes

    U = hmacSha256(password, [uint8(salt(:).') uint8([0 0 0 1])]);
    key = U;
    for i = 2:iterations
        U = wordsToBytes(sha256Compress(inner, [U tail]));
        U = wordsToBytes(sha256Compress(outer, [U tail]));
        key = bitxor(key, U);
    end
end
