function key = dhSharedKey(myPrivate, theirPublic)
% Both people get the same secret; hash it to make a 32-byte key.
    p = dhParameters();
    if theirPublic <= 1 || theirPublic >= p - 1
        error('Invalid public key.');
    end
    secret = modPow(theirPublic, myPrivate, p);
    key = sha256(wordsToBytes(secret));
end
