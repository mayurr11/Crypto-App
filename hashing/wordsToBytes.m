function bytes = wordsToBytes(H)
% 32-bit words to bytes, most significant byte first.
    bytes = floor(double(H(:)) * [1/16777216 1/65536 1/256 1]);
    bytes = uint8(reshape(mod(bytes, 256).', 1, []));
end
