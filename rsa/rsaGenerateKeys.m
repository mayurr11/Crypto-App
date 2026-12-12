function [publicKey, privateKey] = rsaGenerateKeys()
% Small teaching-size RSA. publicKey = [e n], privateKey = [d n]
% WARNING: n is only about 32 bits, so it can be factored quickly.
    e = 65537;
    p = randomPrime();
    q = randomPrime();
    while q == p
        q = randomPrime();
    end
    n = p * q;
    phi = (p - 1) * (q - 1);
    if gcd(e, phi) ~= 1
        [publicKey, privateKey] = rsaGenerateKeys();
        return;
    end
    publicKey = [e n];
    privateKey = [modInverse(e, phi) n];
end

function p = randomPrime()
    p = randi([46000 65000]);
    while ~isprime(p)
        p = randi([46000 65000]);
    end
end
