function n = kdfIterations()
% Number of PBKDF2 rounds. Lower it if password steps feel slow.
% After changing it, older AES files and the key store will not open.
    n = 1000;
end
