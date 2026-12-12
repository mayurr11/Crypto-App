function H = sha256Compress(H, block)
% One SHA-256 round set (FIPS 180-4) on a 64-byte block.
% H is a 1x8 vector of 32-bit words held as doubles.
    persistent K
    if isempty(K)
        K = hex2dec(reshape([ ...
            '428a2f9871374491b5c0fbcfe9b5dba53956c25b59f111f1923f82a4ab1c5ed5' ...
            'd807aa9812835b01243185be550c7dc372be5d7480deb1fe9bdc06a7c19bf174' ...
            'e49b69c1efbe47860fc19dc6240ca1cc2de92c6f4a7484aa5cb0a9dc76f988da' ...
            '983e5152a831c66db00327c8bf597fc7c6e00bf3d5a7914706ca635114292967' ...
            '27b70a852e1b21384d2c6dfc53380d13650a7354766a0abb81c2c92e92722c85' ...
            'a2bfe8a1a81a664bc24b8b70c76c51a3d192e819d6990624f40e3585106aa070' ...
            '19a4c1161e376c082748774c34b0bcb5391c0cb34ed8aa4a5b9cca4f682e6ff3' ...
            '748f82ee78a5636f84c878148cc7020890befffaa4506cebbef9a3f7c67178f2'], ...
            8, []).');
    end

    M = 4294967296;                                   % 2^32
    w = zeros(1, 64);
    w(1:16) = [16777216 65536 256 1] * reshape(double(block), 4, 16);

    for t = 17:64
        x = w(t-15);
        y = w(t-2);
        s0 = bitxor(bitxor(floor(x/128) + mod(x*33554432, M), ...
                           floor(x/262144) + mod(x*16384, M)), floor(x/8));
        s1 = bitxor(bitxor(floor(y/131072) + mod(y*32768, M), ...
                           floor(y/524288) + mod(y*8192, M)), floor(y/1024));
        w(t) = mod(w(t-16) + s0 + w(t-7) + s1, M);
    end

    a = H(1); b = H(2); c = H(3); d = H(4);
    e = H(5); f = H(6); g = H(7); h = H(8);

    for t = 1:64
        S1 = bitxor(bitxor(floor(e/64) + mod(e*67108864, M), ...
                           floor(e/2048) + mod(e*2097152, M)), ...
                           floor(e/33554432) + mod(e*128, M));
        ch = bitxor(bitand(e, f), bitand(M - 1 - e, g));
        t1 = h + S1 + ch + K(t) + w(t);
        S0 = bitxor(bitxor(floor(a/4) + mod(a*1073741824, M), ...
                           floor(a/8192) + mod(a*524288, M)), ...
                           floor(a/4194304) + mod(a*1024, M));
        maj = bitxor(bitxor(bitand(a, b), bitand(a, c)), bitand(b, c));

        h = g; g = f; f = e;
        e = mod(d + t1, M);
        d = c; c = b; b = a;
        a = mod(t1 + S0 + maj, M);
    end

    H = mod(H + [a b c d e f g h], M);
end
