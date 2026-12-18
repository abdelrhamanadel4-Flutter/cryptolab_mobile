# CryptoLab User Manual

CryptoLab is a student learning app for exploring cryptographic algorithms, comparing their steps, combining operations into pipelines, and encrypting or checking files. The values and keys are educational examples; do not use them to protect real secrets.

## Running the App

1. Install Flutter and Android Studio, then open the `cryptolab_mobile` project.
2. In a terminal at the project folder, run `flutter pub get`.
3. Start an Android emulator or connect a phone, then run `flutter run`.
4. Sign in when prompted. Firebase is used for account features and saving quiz progress. The crypto API defaults to `https://cryptolab-backend.vercel.app`.

## Using Algorithms

1. Open **Playground** from the bottom navigation and select the **Algorithms** tab.
2. Choose an algorithm and operation. Available choices include S-DES, DES, Vigenere, RSA, MD5, SHA-1, DSS, and Diffie-Hellman.
3. Enter or edit the example input and any required key or parameters, then press **Run**.
4. Read the result card. For simulations, open **Simulations** to step through backend explanations, inputs, outputs, and the animated algorithm flow.

Hashes (MD5 and SHA-1) produce fingerprints; they are not encrypted messages and cannot be decrypted. Vigenere shifts English ASCII letters using a repeating English-letter key; punctuation, spaces, digits, and non-English characters remain unchanged. Diffie-Hellman agrees on a shared secret but does not encrypt a message by itself.

## Configure Pipeline

1. In **Playground**, open the **Pipeline** tab and enter the starting text.
2. Choose an algorithm and operation, set its key or mode if needed, and press **Add stage**.
3. Repeat for each stage. The stages run in the order shown. Remove an unwanted stage with its delete button.
4. Press **Run pipeline**. Review the final output and the input/output shown for each intermediate stage.

The default example is **DES-CBC encrypt -> SHA-1 hash**. A hash after encryption demonstrates a workflow; it is not a substitute for authenticated encryption in a real system.
Vigenere is also available as a pipeline stage. Enter an English-letter key and choose encrypt or decrypt. Each stage output becomes the next stage input.

## File Encryption

1. Open **Playground -> Files** and choose **DES encrypt**, **Hybrid encrypt**, or **Authenticated encrypt**.
2. Choose a file. The picker supports text, PDF, common image formats, Office documents, ZIP, and other listed file types. The file is uploaded as bytes, so binary content is preserved.
3. For DES, enter the 16-character hexadecimal key and choose CBC or ECB where shown. For hybrid encryption, the app encrypts the file with DES and wraps the random DES session key with RSA.
4. Press **Encrypt and save file**. The encrypted package is downloaded as `.cryptolab`. Keep the key needed for decryption. If the backend generates a demo RSA private key, save it separately; it is not inside the encrypted package.

The Files tab offers MD5 or SHA-1 for file hashing and integrity metadata. SHA-1 is the default. Authenticated encryption can also attach the selected hash and an optional educational DSS signature. The Files tab offers DES or RSA+DES hybrid encryption.

## File Decryption

1. In **Playground -> Files**, select **DES decrypt**, **Hybrid decrypt**, or **Authenticated decrypt**.
2. Select the encrypted `.cryptolab` package (or JSON package) you saved.
3. For DES, enter the same DES key used to encrypt. For hybrid encryption, provide the matching RSA private key. For authenticated packages, choose the matching encryption type and provide its key.
4. Press **Decrypt, verify, and save original**. The backend checks the package integrity and the app saves the recovered file with its original filename and extension when provided by the package.

Wrong keys, damaged packages, or failed integrity checks produce an error instead of a valid recovered file.

## Additional Algorithms

The Vigenere simulation shows the UTF-8 input, the key shifts (A=0 through Z=25), how the key repeats over English letters, and the final encryption or decryption result. The backend returns ordered steps with each step's title, explanation, input, and output. A digital signature helps check authenticity and integrity; it does not hide the message. DES, S-DES, MD5, SHA-1, Vigenere, small RSA/DH values, and the demo signing parameters are for learning only.
