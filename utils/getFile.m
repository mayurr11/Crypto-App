function [data, name] = getFile(prompt)
% Ask for a file path and return the file bytes and file name.
    filePath = strtrim(input(prompt, 's'));
    data = readBytes(filePath);
    [~, base, ext] = fileparts(filePath);
    name = [base ext];
    if isempty(data)
        error('The file is empty.');
    end
end
