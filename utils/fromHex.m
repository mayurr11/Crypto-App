function bytes = fromHex(text)
% Hex string to a row of bytes.
    bytes = uint8(sscanf(text, '%2x').');
end
