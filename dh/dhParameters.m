function [p, g] = dhParameters()
% Public values both people use. p = 2^31 - 1 is prime, g = 7.
% Teaching size only: real systems use 2048 bits or elliptic curves.
    p = 2147483647;
    g = 7;
end
