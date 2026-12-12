function out = oneTimePad(data, key, mode)
% One-time pad on bytes: add the key to encrypt, subtract it to decrypt.
    if numel(key) ~= numel(data)
        error('The key must be exactly as long as the data.');
    end
    if strcmp(mode, 'encrypt')
        out = uint8(mod(double(data) + double(key), 256));
    else
        out = uint8(mod(double(data) - double(key), 256));
    end
end
