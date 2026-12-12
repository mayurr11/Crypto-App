function [data, name] = getInput()
% Ask for typed text or a file, and return it as a row of bytes.
    kind = strtrim(input('Input type:  1. Text  2. File : ', 's'));

    if strcmp(kind, '1')
        data = uint8(input('Enter text: ', 's'));
        name = 'message.txt';
    elseif strcmp(kind, '2')
        path = strtrim(input('File path: ', 's'));
        data = readBytes(path);
        [~, base, ext] = fileparts(path);
        name = [base ext];
    else
        error('Choose 1 or 2.');
    end

    if isempty(data)
        error('The input is empty.');
    end
end
