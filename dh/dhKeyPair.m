function [privateKey, publicKey] = dhKeyPair()
% private = random number, public = g^private mod p
    [p, g] = dhParameters();
    privateKey = randi([2 p-2]);
    publicKey = modPow(g, privateKey, p);
end
