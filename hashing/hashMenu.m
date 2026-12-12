function hashMenu(dataDir) %#ok<INUSD>
% Submenu for hashing and keyed hashing
    fprintf('\n---------- Hash / HMAC ----------\n');
    fprintf('  1. SHA-256 hash\n  2. Create HMAC\n  3. Verify HMAC\n  0. Back\n');
    choice = strtrim(input('Enter choice: ', 's'));
    if strcmp(choice, '0')
        return;
    end
    if ~any(strcmp(choice, {'1', '2', '3'}))
        error('Invalid choice.');
    end

    data = getInput();

    if strcmp(choice, '1')
        fprintf('SHA-256: %s\n', toHex(sha256(data)));
        return;
    end

    key = input('Secret key: ', 's');
    if isempty(key)
        error('The key cannot be empty.');
    end
    tag = toHex(hmacSha256(uint8(key), data));

    if strcmp(choice, '2')
        fprintf('HMAC-SHA-256: %s\n', tag);
    elseif strcmpi(strtrim(input('Expected HMAC (hex): ', 's')), tag)
        fprintf('MATCH: the data is authentic and unchanged.\n');
    else
        fprintf('NO MATCH: wrong key or the data was changed.\n');
    end
end
