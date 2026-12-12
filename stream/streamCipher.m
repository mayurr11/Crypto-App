function out = streamCipher(data, key, nonce)
% XOR stream cipher. The same call encrypts and decrypts.
% A 128-bit xorshift generator is seeded from SHA-256(key + nonce).
    seed = double(sha256([uint8(key) uint8(nonce)]));
    words = [16777216 65536 256 1] * reshape(seed(1:16), 4, 4);
    s = uint32(words);

    n = numel(data);
    stream = zeros(4, ceil(n / 4), 'uint8');

    for i = 1:size(stream, 2)
        t = s(4);
        t = bitxor(t, bitshift(t, 11));
        t = bitxor(t, bitshift(t, -8));
        x = s(1);
        t = bitxor(t, bitxor(x, bitshift(x, -19)));
        s = [t s(1:3)];

        for j = 1:4                          % split the word into 4 bytes
            stream(j, i) = bitand(bitshift(t, -8 * (j - 1)), uint32(255));
        end
    end

    out = bitxor(uint8(data), reshape(stream(1:n), size(data)));
end
