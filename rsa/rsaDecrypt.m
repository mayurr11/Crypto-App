function out = rsaDecrypt(data, privateKey)
% Reverse of rsaEncrypt.
    if numel(data) < 8 || mod(numel(data), 4) ~= 0
        error('This is not an RSA file from this program.');
    end
    words = [16777216 65536 256 1] * reshape(double(data), 4, []);
    n = words(1);
    m = modPow(words(2:end), privateKey(1), privateKey(2));
    pairs = [mod(floor(m / 256), 256); mod(m, 256)];
    if n > numel(pairs)
        error('Wrong key or damaged file.');
    end
    out = uint8(reshape(pairs(1:n), 1, []));
end
