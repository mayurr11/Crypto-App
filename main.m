% CST4136 Assessment 2 | Mayurkumar Chauhan | M01135340
% Secure File Storage System - main menu
% Module:     CST4136 Cybersecurity & Cloud Systems
% Assessment: 2 - Cryptography & Cloud-Based Security Portfolio
% Faculty:    Science and Technology
% Student:    Mayurkumar Chauhan (M01135340)
% Run this file. It only shows the menu; each algorithm has its own folder.

clc;
clear;

% Add every module folder to the MATLAB path
baseDir = fileparts(mfilename('fullpath'));
folders = {'utils','caesar','onetimepad','stream','aes', ...
           'hashing','rsa','dh','envelope','kms'};
for i = 1:numel(folders)
    addpath(fullfile(baseDir, folders{i}));
end

dataDir = fullfile(baseDir, 'data');   % all output files go here
rng('shuffle');                        % new random sequence each run

while true
    fprintf('\n==========================================\n');
    fprintf('   CST4136 Cybersecurity & Cloud Systems\n');
    fprintf('   Assessment: Menu Driven Cryptographic App\n');
    fprintf('   Mayurkumar Chauhan - M01135340\n');
    fprintf('==========================================\n');
    fprintf('  1. Classical ciphers (Caesar / One-Time Pad)\n');
    fprintf('  2. Stream cipher\n');
    fprintf('  3. AES block cipher\n');
    fprintf('  4. Hash / HMAC\n');
    fprintf('  5. RSA\n');
    fprintf('  6. Diffie-Hellman key exchange\n');
    fprintf('  7. Secure send / receive (envelope)\n');
    fprintf('  8. Key management (KMS)\n');
    fprintf('  0. Exit\n');
    fprintf('------------------------------------------\n');

    choice = strtrim(input('Enter choice: ', 's'));

    % An error inside a module brings the user back here
    try
        switch choice
            case '1'
                pick = strtrim(input('1. Caesar  2. One-Time Pad: ', 's'));
                if strcmp(pick, '1')
                    caesarMenu(dataDir);
                elseif strcmp(pick, '2')
                    otpMenu(dataDir);
                else
                    fprintf('Invalid choice.\n');
                end
            case '2'
                streamMenu(dataDir);
            case '3'
                aesMenu(dataDir);
            case '4'
                hashMenu(dataDir);
            case '5'
                rsaMenu(dataDir);
            case '6'
                dhMenu(dataDir);
            case '7'
                envelopeMenu(dataDir);
            case '8'
                kmsMenu(dataDir);
            case '0'
                fprintf('\nThank you for using me.\n');
                fprintf('Your output files are saved in the data folder.\n');
                fprintf('Developed by Mayurkumar Chauhan - M01135340\n\n');
                break;
            otherwise
                fprintf('Invalid choice.\n');
        end
    catch err
        fprintf('\nError: %s\n', err.message);
    end
end