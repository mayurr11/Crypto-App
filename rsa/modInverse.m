function x = modInverse(a, m)
% Extended Euclidean algorithm: find x with a*x = 1 (mod m)
    r0 = m; r1 = a;
    x0 = 0; x1 = 1;
    while r1 ~= 0
        q = floor(r0 / r1);
        [r0, r1] = deal(r1, r0 - q * r1);
        [x0, x1] = deal(x1, x0 - q * x1);
    end
    if r0 ~= 1
        error('No inverse exists.');
    end
    x = mod(x0, m);
end
