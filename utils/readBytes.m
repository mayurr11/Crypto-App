function data = readBytes(path)
% Read any file (text or binary) as a row of bytes.
    fid = fopen(path, 'rb');
    if fid == -1
        error('Cannot open file: %s', path);
    end
    data = fread(fid, Inf, '*uint8').';
    fclose(fid);
end
