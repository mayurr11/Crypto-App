function out = rsaEncrypt(data, publicKey)
% Each block = 1 random byte + 2 data bytes, so repeated text
% does not give repeated output. Each block becomes 4 bytes.
    n = numel(data);
    padded = double([data zeros(1, mod(n, 2), 'uint8')]);
    pairs = reshape(padded, 2, []);
    salt = double(randomBytes(size(pairs, 2)));
    m = salt * 65536 + pairs(1, :) * 256 + pairs(2, :);
    c = modPow(m, publicKey(1), publicKey(2));
    % First 4 bytes store the original length
    out = wordsToBytes([n c]);
end
