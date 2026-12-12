SECURE FILE STORAGE SYSTEM
Mayurkumar Chauhan - M01135340
CST4136 Cybersecurity and Cloud Systems - Assessment 2

HOW TO RUN
  1. Open this folder in MATLAB.
  2. Run main.m and choose a number.
  3. Run tests/selfTest.m to check the algorithms against standard values.
  No toolboxes, Java or third-party code are used.

FOLDERS
  main.m       main menu only
  utils        reading, writing, input, random bytes, key files
  caesar       Caesar cipher on bytes (mod 256)
  onetimepad   one-time pad
  stream       XOR stream cipher (xorshift128 seeded by SHA-256)
  aes          AES, CBC mode, GCM mode
  hashing      SHA-256, HMAC, PBKDF2
  rsa          key generation, encrypt, decrypt
  dh           Diffie-Hellman key exchange
  envelope     envelope encryption (send / receive)
  kms          key store, key wrap, rotate, disable, audit log
  data         all output files

HOW THE FLOW WORKS
  main.m -> xxxMenu.m (asks questions) -> algorithm file (bytes in,
  bytes out) -> saveResult.m (writes to data).

  Envelope send:    file -> random data key -> AES-GCM encrypts file
                    -> key from KMS wraps the data key -> .envelope.mat
  Envelope receive: KMS password -> unwrap KMS key -> unwrap data key
                    -> check tag -> decrypted file

DECRYPTING
  Give the path of the encrypted file, for example
  data/photo.jpg.aes
  Diffie-Hellman: create two key pairs (two names), then use your
  private key file and the other person's public key file.

LIMITATIONS (teaching system, not for real secrets)
  - RSA (about 32-bit) and DH (31-bit) keys are far too small.
  - RSA has no standard padding (OAEP).
  - Caesar is trivially breakable.
  - The one-time pad is only secure if the key is truly random and
    used once; randi is not a secure random generator.
  - xorshift is not a secure stream cipher.
  - PBKDF2 uses only 1000 iterations to keep it fast in MATLAB.
  - Passwords are visible while typing.
  - Pure MATLAB is slow: use small files (up to a few hundred KB).

REFERENCES
  FIPS 197 (AES), FIPS 180-4 (SHA-256), RFC 2104 (HMAC),
  RFC 8018 (PBKDF2), RFC 3394 (key wrap), NIST SP 800-38D (GCM).

GENAI ACKNOWLEDGEMENT
  Claude (Anthropic) was used to write and test code for this system,
  December 2026. See the GenAI record form in the submission.
