function T = aesTables()
% S-boxes and GF(2^8) multiplication tables, built once and reused.
    persistent saved
    if isempty(saved)
        saved.sbox = fromHex([ ...
            '637c777bf26b6fc53001672bfed7ab76ca82c97dfa5947f0add4a2af9ca472c0' ...
            'b7fd9326363ff7cc34a5e5f171d8311504c723c31896059a071280e2eb27b275' ...
            '09832c1a1b6e5aa0523bd6b329e32f8453d100ed20fcb15b6acbbe394a4c58cf' ...
            'd0efaafb434d338545f9027f503c9fa851a3408f929d38f5bcb6da2110fff3d2' ...
            'cd0c13ec5f974417c4a77e3d645d197360814fdc222a908846eeb814de5e0bdb' ...
            'e0323a0a4906245cc2d3ac629195e479e7c8376d8dd54ea96c56f4ea657aae08' ...
            'ba78252e1ca6b4c6e8dd741f4bbd8b8a703eb5664803f60e613557b986c11d9e' ...
            'e1f8981169d98e949b1e87e9ce5528df8ca1890dbfe6426841992d0fb054bb16']);

        saved.invSbox = zeros(1, 256, 'uint8');
        saved.invSbox(double(saved.sbox) + 1) = 0:255;

        x = uint8(0:255);
        x2 = xtime(x);
        x4 = xtime(x2);
        x8 = xtime(x4);
        saved.m2 = x2;
        saved.m3 = bitxor(x2, x);
        saved.m9 = bitxor(x8, x);
        saved.m11 = bitxor(bitxor(x8, x2), x);
        saved.m13 = bitxor(bitxor(x8, x4), x);
        saved.m14 = bitxor(bitxor(x8, x4), x2);
    end
    T = saved;
end

function y = xtime(x)
% Multiply by 2 in GF(2^8), reducing by 0x1B
    y = uint8(mod(2 * double(x), 256));
    high = x >= 128;
    y(high) = bitxor(y(high), uint8(27));
end
