function tag = hmacSha256(key, data)
% HMAC-SHA-256 (RFC 2104): H((key^opad) || H((key^ipad) || data))
    key = uint8(key(:).');
    if numel(key) > 64
        key = sha256(key);
    end
    key = [key zeros(1, 64 - numel(key), 'uint8')];

    inner = sha256([bitxor(key, uint8(54)) uint8(data(:).')]);
    tag = sha256([bitxor(key, uint8(92)) inner]);
end
