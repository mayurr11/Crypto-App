function mode = askMode(titleText)
% Show the Encrypt / Decrypt submenu. Returns '' for Back.
    fprintf('\n---------- %s ----------\n', titleText);
    fprintf('  1. Encrypt\n  2. Decrypt\n  0. Back\n');
    switch strtrim(input('Enter choice: ', 's'))
        case '1'
            mode = 'encrypt';
        case '2'
            mode = 'decrypt';
        case '0'
            mode = '';
        otherwise
            error('Invalid choice.');
    end
end
