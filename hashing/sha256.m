function digest = sha256(data)
% SHA-256 hash of a row of bytes. Returns 32 bytes.
    data = uint8(data(:).');
    n = numel(data);

    % Padding: a 1 bit, zeros, then the length in bits (8 bytes)
    zeroCount = mod(55 - n, 64);
    lengthBytes = uint8(mod(floor(8 * n ./ 256 .^ (7:-1:0)), 256));
    padded = [data uint8(128) zeros(1, zeroCount, 'uint8') lengthBytes];

    H = sha256Start();
    for i = 1:64:numel(padded)
        H = sha256Compress(H, padded(i:i+63));
    end
    digest = wordsToBytes(H);
end
