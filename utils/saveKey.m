function saveKey(filePath, numbers)
% Store key numbers as plain text.
    writeBytes(filePath, uint8(sprintf('%.0f ', numbers)));
end
