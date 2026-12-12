# Menu Drive Cryptographic App

A menu-driven MATLAB application that encrypts, stores and recovers text and binary files.

| | |
|---|---|
| **Student** | Mayurkumar Chauhan (M01135340) |
| **Module** | CST4136 Cybersecurity & Cloud Systems |
| **Assessment** | 2 (Individual): Cryptographic App |

## Requirements
- MATLAB. No toolboxes, Java or third-party code.
- Developed and tested in GNU Octave.

## Quick start
1. Open the `CryptoApp` folder as the MATLAB Current Folder.
2. Start the app: `run('main.m')`, then type a menu number.

## Menu

| No. | Option | Actions | Needed to decrypt |
|---|---|---|---|
| 1 | Caesar / One-Time Pad | Encrypt, decrypt | Shift number / pad key file |
| 2 | Stream cipher | Encrypt, decrypt | Secret key |
| 3 | AES-256 | Encrypt, decrypt | Password |
| 4 | Hash / HMAC | Hash, create HMAC, verify HMAC | Not reversible |
| 5 | RSA | Generate keys, encrypt, decrypt | Private key file |
| 6 | Diffie-Hellman | Create key pair, encrypt, decrypt | Own private and other person's public key |
| 7 | Secure send / receive | Send, receive, tamper test | KMS password and key store |
| 8 | Key management | Rotate, disable, list, audit log | KMS password |
| 0 | Exit | | |

## Folder structure
```
CryptoApp/
  main.m          main menu
  utils/          input, file reading and writing, random bytes, key files
  caesar/         Caesar cipher
  onetimepad/     one-time pad
  stream/         stream cipher
  aes/            AES, CBC and GCM modes
  hashing/        SHA-256, HMAC, PBKDF2
  rsa/            RSA keys, encryption, decryption
  dh/             Diffie-Hellman
  envelope/       envelope encryption
  kms/            key store and key wrap
  data/           all output files
```

## How it works
`main.m` calls a `xxxMenu.m` file, which asks the questions. The algorithm file takes bytes and returns bytes. The result is saved in `data/`. Because everything is bytes, text, images and PDFs use the same code.

| Algorithm | Method |
|---|---|
| Caesar | Adds the shift to each byte, mod 256 |
| One-time pad | Adds a random key byte to each data byte, mod 256 |
| Stream cipher | SHA-256(key + nonce) seeds xorshift128; output is XORed with the data |
| AES | PBKDF2 makes a key from the password; AES-256-CBC encrypts; HMAC detects changes |
| RSA | e = 65537; each block holds 1 random byte and 2 data bytes |
| Diffie-Hellman | p = 2^31 - 1, g = 7; shared secret is hashed and used with the stream cipher |
| Envelope | AES-GCM with a random data key; the data key is wrapped by a KMS key |
| KMS | Keys stored wrapped, protected by password and HMAC, with an audit log |

## Output files (in `data/`)

| File | Contents |
|---|---|
| `name.caesar`, `.otp`, `.stream`, `.aes`, `.rsa`, `.dh` | Encrypted data |
| `name.otpkey` | One-time pad key |
| `name.envelope.mat` | Envelope: ciphertext, IV, tag and wrapped data key |
| `decrypted_name` | Recovered file |
| `rsa_public.key`, `rsa_private.key` | RSA keys |
| `Person_dh_public.key`, `Person_dh_private.key` | Diffie-Hellman keys |
| `kms_store.mat` | Password-protected key store |

Typed text is saved under the name `message.txt`. Files with the same name are overwritten.

## Examples

**Encrypt and decrypt an image with AES**
1. Choose `3`, then `1` (Encrypt), then `2` (File), and enter the path of `photo.jpg`.
2. Enter a password. The result is `data/photo.jpg.aes`.
3. Choose `3`, then `2` (Decrypt), enter `data/photo.jpg.aes` and the same password.

**Send and receive**
1. Choose `7`, then `1` (Send). The first time, create a KMS password of 8 or more characters.
2. Choose `7`, then `2` (Receive) and enter the `.envelope.mat` path.
3. Choose `7`, then `3` to show that a one-bit change is detected.

The receiver needs the same `kms_store.mat` and password.

## Troubleshooting

| Message | What to do |
|---|---|
| Cannot open file | Check the path and file name |
| Wrong password, or the file was changed | Use the password used to encrypt |
| KEK version is disabled | Files sealed with that key can no longer be opened |
| Password steps are slow | Lower the number in `hashing/kdfIterations.m` before creating files |

If the KMS password is forgotten, delete `data/kms_store.mat`. Envelopes made with the old store cannot be recovered.

## References
- FIPS 197: AES
- FIPS 180-4: SHA-256
- RFC 2104: HMAC
- RFC 8018: PBKDF2
- RFC 3394: AES Key Wrap
- NIST SP 800-38D: GCM
