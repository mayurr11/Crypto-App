function out = caesarCipher(data, shift, mode)
% Caesar shift on bytes (mod 256), so it works for text and binary files.
    if strcmp(mode, 'decrypt')
        shift = -shift;
    end
    out = uint8(mod(double(data) + shift, 256));
end
