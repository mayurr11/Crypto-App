function saveResult(dataDir, name, data, mode, ext)
% Save encrypted or decrypted bytes with a clear file name.
    if strcmp(mode, 'encrypt')
        writeBytes(fullfile(dataDir, [name '.' ext]), data);
    else
        original = regexprep(name, ['\.' ext '$'], '');
        writeBytes(fullfile(dataDir, ['decrypted_' original]), data);
        [~, ~, type] = fileparts(original);
        if strcmpi(type, '.txt')
            fprintf('Decrypted text: %s\n', char(data));
        end
    end
end
