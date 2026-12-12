function out = randomBytes(n)
% n random bytes. main.m calls rng('shuffle') first.
% Note: randi is NOT a cryptographically secure generator.
    out = uint8(randi([0 255], 1, n));
end
