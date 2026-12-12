function result = modPow(base, exponent, m)
% (base ^ exponent) mod m by square-and-multiply. base can be a vector.
% m must be below 2^32 so the uint64 products do not overflow.
    m = uint64(m);
    base = mod(uint64(base), m);
    exponent = uint64(exponent);
    result = ones(size(base), 'uint64');

    while exponent > 0
        if bitand(exponent, uint64(1))
            result = mod(result .* base, m);
        end
        base = mod(base .* base, m);
        exponent = bitshift(exponent, -1);
    end
    result = double(result);
end
