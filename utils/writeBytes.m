function writeBytes(path, data)
% Write bytes to a file exactly as they are.
    fid = fopen(path, 'wb');
    if fid == -1
        error('Cannot write file: %s', path);
    end
    fwrite(fid, data, 'uint8');
    fclose(fid);
    fprintf('Saved: %s\n', path);
end
