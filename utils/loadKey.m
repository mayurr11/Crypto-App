function numbers = loadKey(prompt, count)
% Read key numbers saved by saveKey.
    numbers = sscanf(char(getFile(prompt)), '%f').';
    if numel(numbers) ~= count
        error('That is not the expected key file.');
    end
end
