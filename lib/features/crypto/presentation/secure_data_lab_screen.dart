import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';

import '../../../core/config/app_config.dart';

/// An additive UI for the extended backend API; the existing playground stays intact.
class SecureDataLabScreen extends StatefulWidget {
  const SecureDataLabScreen({super.key});

  @override
  State<SecureDataLabScreen> createState() => _SecureDataLabScreenState();
}

class _SecureDataLabScreenState extends State<SecureDataLabScreen> {
  static const _fileExtensions = [
    'txt',
    'pdf',
    'png',
    'jpg',
    'jpeg',
    'webp',
    'gif',
    'bmp',
    'tif',
    'tiff',
    'doc',
    'docx',
    'xls',
    'xlsx',
    'ppt',
    'pptx',
    'zip',
    'bin',
    'json',
    'cryptolab',
    'encrypted',
  ];

  late final Dio _dio = Dio(
    BaseOptions(
      baseUrl: AppConfig.apiBaseUrl,
      connectTimeout: const Duration(seconds: 20),
      receiveTimeout: const Duration(seconds: 60),
    ),
  );
  final _input = TextEditingController(text: 'Hello Lab');
  final _key = TextEditingController(text: '133457799BBCDFF1');
  final _secondary = TextEditingController(text: '8');
  final _dhPrivate = TextEditingController(text: '6');
  final _signature = TextEditingController();
  final _iv = TextEditingController(text: '0000000000000000');
  final _originalLength = TextEditingController(text: '9');
  final _encoding = TextEditingController(text: 'utf-8');
  final _p = TextEditingController(text: '23');
  final _q = TextEditingController(text: '11');
  final _e = TextEditingController(text: '3');
  final _g = TextEditingController(text: '4');
  final _private = TextEditingController();
  final _public = TextEditingController();
  final _fileKey = TextEditingController(text: '133457799BBCDFF1');
  final _hybridPublicKey = TextEditingController();
  final _hybridPrivateKey = TextEditingController();
  final _authenticatedPrivateKey = TextEditingController();
  final _fileText = TextEditingController(
    text: 'Hello CryptoLab! This is a sample file for encryption.',
  );
  String _algorithm = 'SHA-1';
  String _operation = 'hash';
  String _mode = 'CBC';
  String _fileAction = 'DES encrypt';
  String _hashAlgorithm = 'sha1';
  String _authenticatedEncryption = 'des';
  String _authenticatedDecryption = 'des';
  bool _fileSign = false;
  String _pipelineAlgorithm = 'DES';
  String _pipelineOperation = 'encrypt';
  PlatformFile? _file;
  String _sampleFileName = 'cryptolab_test_file.txt';
  final List<Map<String, dynamic>> _steps = [
    {
      'algorithm': 'DES',
      'operation': 'encrypt',
      'key': '133457799BBCDFF1',
      'mode': 'CBC',
    },
    {'algorithm': 'SHA-1', 'operation': 'hash'},
  ];
  Object? _result;
  bool _busy = false;

  static const _algorithms = [
    'S-DES',
    'DES',
    'Vigenere',
    'RSA',
    'MD5',
    'SHA-1',
    'DSS',
    'Diffie-Hellman',
  ];

  @override
  void dispose() {
    for (final c in [
      _input,
      _key,
      _secondary,
      _dhPrivate,
      _signature,
      _iv,
      _originalLength,
      _encoding,
      _p,
      _q,
      _e,
      _g,
      _private,
      _public,
      _fileKey,
      _hybridPublicKey,
      _hybridPrivateKey,
      _authenticatedPrivateKey,
      _fileText,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _run(Future<Object?> Function() task) async {
    setState(() {
      _busy = true;
      _result = null;
    });
    try {
      var result = await task();
      if (_algorithm == 'DES' &&
          _operation == 'decrypt' &&
          result is Map &&
          result['result'] == '') {
        result = {
          'error':
              'The backend returned an empty plaintext for this DES ciphertext. Verify the key, mode and IV.',
        };
      }
      if (mounted) {
        if ((_fileAction == 'Hybrid encrypt' ||
                (_fileAction == 'Authenticated encrypt' &&
                    _authenticatedEncryption == 'hybrid')) &&
            result is Map) {
          final privateKey = _findString(result, {
            'private_key_pem',
            'private_key',
          });
          if (privateKey != null && privateKey.contains('PRIVATE KEY')) {
            if (_fileAction == 'Hybrid encrypt') {
              _hybridPrivateKey.text = privateKey;
            } else {
              _authenticatedPrivateKey.text = privateKey;
            }
          }
        }
        _prepareDecryptInputs(result);
        setState(() => _result = result);
      }
    } on DioException catch (e) {
      final data = e.response?.data;
      final detail = data is Map ? data['detail'] ?? data['message'] : data;
      final message = detail?.toString() ?? '';
      final outdatedSimulationApi =
          message.contains('Supported simulation algorithms') &&
          (message.contains('AES') || message.contains('SHA-256')) &&
          !message.contains('Vigenere');
      final statusCode = e.response?.statusCode;
      final displayError = outdatedSimulationApi
          ? 'The configured backend is outdated and does not support Vigenere. Deploy the updated backend, or point CRYPTOLAB_API_BASE_URL to an updated server.'
          : statusCode != null && statusCode >= 500
          ? 'The backend returned HTTP $statusCode while handling this request. This is a server-side error; check the backend logs for the failing endpoint and stack trace.'
          : message.isNotEmpty
          ? message
          : 'Request failed with HTTP ${statusCode ?? 'network error'}. Check the connection and backend configuration.';
      if (mounted) {
        setState(
          () => _result = {
            'error': displayError,
            'status': e.response?.statusCode,
          },
        );
      }
    } catch (e) {
      if (mounted) setState(() => _result = {'error': e.toString()});
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _prepareDecryptInputs(Object? response) {
    if (response is! Map) return;
    if (_algorithm == 'DSS' && _operation == 'keygen') {
      final privateKey = response['private_key'];
      final publicKey = response['public_key'];
      if (privateKey is String) _private.text = privateKey;
      if (publicKey is String) _public.text = publicKey;
      return;
    }
    if (_algorithm == 'DSS' && _operation == 'sign') {
      final signature = response['signature'];
      if (signature is String) _signature.text = signature;
      return;
    }
    if (_algorithm == 'Diffie-Hellman' && _operation == 'keygen') {
      final privateKey = response['private_key'];
      if (privateKey is num) _dhPrivate.text = privateKey.toString();
      return;
    }
    if (_algorithm == 'RSA' && _operation == 'keypair') {
      final privateKey = response['private_key'];
      if (privateKey is Map && privateKey['d'] != null) {
        _key.text = privateKey['d'].toString();
      }
      return;
    }
    if (_operation != 'encrypt') return;
    final result = response['result'];
    if (_algorithm == 'DES') {
      if (result is Map && result['ciphertext'] is String) {
        _input.text = result['ciphertext'] as String;
        if (result['iv'] is String) _iv.text = result['iv'] as String;
      }
    } else if (_algorithm == 'S-DES' && result is Map) {
      if (result['ciphertext'] is String) {
        _input.text = result['ciphertext'] as String;
      }
      if (result['original_length'] != null) {
        _originalLength.text = result['original_length'].toString();
      }
      if (result['encoding'] is String) {
        _encoding.text = result['encoding'] as String;
      }
    } else if (_algorithm == 'RSA' && result != null) {
      _input.text = result.toString();
    }
  }

  int? _rsaPrivateExponent() {
    final p = int.tryParse(_p.text.trim());
    final q = int.tryParse(_q.text.trim());
    final e = int.tryParse(_e.text.trim());
    if (p == null || q == null || e == null || p < 2 || q < 2 || p == q) {
      return null;
    }
    final phi = (p - 1) * (q - 1);
    if (e <= 1 || e >= phi || _gcd(e, phi) != 1) return null;
    for (var d = 2; d < phi; d++) {
      if ((d * e) % phi == 1) return d;
    }
    return null;
  }

  int _gcd(int a, int b) => b == 0 ? a : _gcd(b, a % b);

  bool _isPrime(int value) {
    if (value < 2) return false;
    for (var divisor = 2; divisor * divisor <= value; divisor++) {
      if (value % divisor == 0) return false;
    }
    return true;
  }

  Map<String, dynamic> _generateEducationalRsaKeyPair() {
    final p = int.tryParse(_p.text.trim());
    final q = int.tryParse(_q.text.trim());
    final e = int.tryParse(_e.text.trim());
    final d = _rsaPrivateExponent();
    if (p == null ||
        q == null ||
        e == null ||
        d == null ||
        !_isPrime(p) ||
        !_isPrime(q)) {
      throw Exception(
        'Choose different prime p and q values, and an e value coprime with phi(n).',
      );
    }
    final n = p * q;
    return {
      'algorithm': 'RSA',
      'result': 'Educational key pair generated',
      'parameters': {'p': p, 'q': q, 'phi': (p - 1) * (q - 1)},
      'public_key': {'e': e, 'n': n},
      'private_key': {'d': d, 'n': n},
    };
  }

  Future<Object?> _post(String path, Map<String, dynamic> body) async =>
      (await _dio.post<Object?>(path, data: body)).data;

  Future<Object?> _executeAlgorithm() async {
    final text = _input.text;
    switch (_algorithm) {
      case 'MD5':
      case 'SHA-1':
        final path = _algorithm == 'MD5' ? '/api/v1/hash' : '/api/v1/hash/sha1';
        return (await _dio.post<Object?>(
          path,
          data: {'message': text, 'algorithm': _algorithm.toLowerCase()},
        )).data;
      case 'DES':
        if (_algorithm == 'DES' && _operation == 'round-keys') {
          return _post('/api/v1/des/round-keys', {'key': _key.text});
        }
        final path =
            '/api/v1/des/${_operation == 'decrypt' ? 'decrypt' : 'encrypt'}';
        return _post(path, {
          _operation == 'decrypt' ? 'ciphertext' : 'plaintext': text,
          'key': _key.text,
          'mode': _mode,
          if (_operation == 'decrypt') 'iv': _iv.text,
        });
      case 'Vigenere':
        if (!RegExp(r'^[A-Za-z]+$').hasMatch(_key.text.trim())) {
          throw Exception('Vigenere key must contain English letters only.');
        }
        return _post(
          '/api/v1/vigenere/${_operation == 'decrypt' ? 'decrypt' : 'encrypt'}',
          {
            _operation == 'decrypt' ? 'ciphertext' : 'message': text,
            'key': _key.text.trim(),
          },
        );
      case 'S-DES':
        if (_operation == 'keygen') return _post('/api/v1/sdes/keygen', {});
        final path =
            '/api/v1/sdes/${_operation == 'decrypt' ? 'text-decrypt' : 'text-encrypt'}';
        return _operation == 'decrypt'
            ? _post(path, {
                'ciphertext': text,
                'key': _key.text,
                'original_length': int.tryParse(_originalLength.text),
                'encoding': _encoding.text.trim(),
              })
            : _post(path, {'message': text, 'key': _key.text});
      case 'RSA':
        if (_operation == 'keypair') {
          return _generateEducationalRsaKeyPair();
        }
        return _post(
          _operation == 'decrypt' ? '/api/v1/decrypt' : '/api/v1/encrypt',
          {
            'algorithm': 'rsa',
            'message': text,
            'key': _key.text,
            'p': int.tryParse(_p.text),
            'q': int.tryParse(_q.text),
            'e': int.tryParse(_e.text),
          },
        );
      case 'DSS':
        if (_operation == 'keygen') return _post('/api/v1/dss/keygen', {});
        if (_operation == 'verify') {
          if (!_public.text.contains('PUBLIC KEY')) {
            throw Exception('Generate or paste a DSS public key PEM first.');
          }
          if (!RegExp(r'^[0-9a-fA-F]+$').hasMatch(_signature.text.trim())) {
            throw Exception('DSS signature must be hexadecimal text.');
          }
          return _post('/api/v1/dss/verify', {
            'message': text,
            'signature': _signature.text.trim(),
            'public_key': _public.text.trim(),
          });
        }
        if (!_private.text.contains('PRIVATE KEY')) {
          throw Exception('Generate or paste a DSS private key PEM first.');
        }
        return _post('/api/v1/dss/sign', {
          'message': text,
          'private_key': _private.text.trim(),
        });
      case 'Diffie-Hellman':
        if (_operation == 'keygen') {
          return _post('/api/v1/diffie-hellman/keypair', {
            'prime': int.tryParse(_p.text),
            'base': int.tryParse(_g.text),
          });
        }
        if (_operation == 'exchange') {
          return _post('/api/v1/diffie-hellman/exchange', {
            'prime': int.tryParse(_p.text),
            'base': int.tryParse(_g.text),
          });
        }
        return _post('/api/v1/diffie-hellman/shared-secret', {
          'prime': int.tryParse(_p.text),
          'other_public': int.tryParse(_secondary.text.trim()),
          'private_key': int.tryParse(_dhPrivate.text.trim()),
        });
    }
    return null;
  }

  Future<void> _pickFile() async {
    final picked = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: _fileExtensions,
    );
    if (picked.isNotEmpty && mounted) {
      setState(() {
        _file = picked.first;
        _sampleFileName = picked.first.name;
      });
    }
  }

  Future<Object?> _fileRequest() async {
    final isDecrypt = _fileAction.endsWith('decrypt');
    if (isDecrypt && _file == null) {
      throw Exception('Choose the encrypted file or package you saved first.');
    }
    if (_fileAction.startsWith('DES') &&
        !RegExp(r'^[0-9a-fA-F]{16}$').hasMatch(_fileKey.text.trim())) {
      throw Exception(
        'DES key must contain exactly 16 hexadecimal characters (8 bytes).',
      );
    }
    if (_fileAction == 'Hybrid decrypt' &&
        !_hybridPrivateKey.text.contains('PRIVATE KEY')) {
      throw Exception(
        'Paste the matching RSA private key PEM before decrypting.',
      );
    }
    if (_fileAction == 'Authenticated encrypt' &&
        _authenticatedEncryption == 'des' &&
        !RegExp(r'^[0-9a-fA-F]{16}$').hasMatch(_fileKey.text.trim())) {
      throw Exception(
        'DES key must contain exactly 16 hexadecimal characters (8 bytes).',
      );
    }
    if (_fileAction == 'Authenticated encrypt' &&
        _authenticatedEncryption == 'hybrid' &&
        _fileKey.text.trim().isNotEmpty &&
        !_fileKey.text.contains('PUBLIC KEY')) {
      throw Exception(
        'Enter a valid RSA public key PEM, or leave it empty to use the demo key pair.',
      );
    }
    if (_fileAction == 'Authenticated decrypt' &&
        _authenticatedDecryption == 'des' &&
        !RegExp(r'^[0-9a-fA-F]{16}$').hasMatch(_fileKey.text.trim())) {
      throw Exception(
        'Enter the same 16-character hexadecimal DES key used to encrypt.',
      );
    }
    if (_fileAction == 'Authenticated decrypt' &&
        _authenticatedDecryption == 'hybrid' &&
        !_authenticatedPrivateKey.text.contains('PRIVATE KEY')) {
      throw Exception(
        'Paste the matching RSA private key PEM before decrypting.',
      );
    }
    if (_fileText.text.trim().isEmpty && _file == null && !isDecrypt) {
      throw Exception('Enter sample file content or choose a .txt file.');
    }
    final path = switch (_fileAction) {
      'DES encrypt' => '/api/v1/files/des/encrypt',
      'DES decrypt' => '/api/v1/files/des/decrypt',
      'Hybrid encrypt' => '/api/v1/files/hybrid/encrypt',
      'Hybrid decrypt' => '/api/v1/files/hybrid/decrypt',
      'Authenticated encrypt' => '/api/v1/files/encrypt-authenticated',
      'Authenticated decrypt' => '/api/v1/files/decrypt-authenticated',
      _ => '/api/v1/files/hash',
    };
    final fileBytes = _file == null
        ? Uint8List.fromList(utf8.encode(_fileText.text))
        : await _file!.readAsBytes();
    if (fileBytes.isEmpty) throw Exception('The selected file is empty.');
    final form = FormData.fromMap({
      'file': MultipartFile.fromBytes(
        fileBytes,
        filename: _file?.name ?? _sampleFileName,
      ),
    });
    if (_fileAction.startsWith('DES')) {
      form.fields.add(MapEntry('key', _fileKey.text));
      if (_fileAction == 'DES encrypt') {
        form.fields.add(MapEntry('mode', _mode));
        form.fields.add(MapEntry('hash_algorithm', _hashAlgorithm));
      }
    }
    if (_fileAction == 'Hybrid encrypt') {
      form.fields.add(MapEntry('hash_algorithm', _hashAlgorithm));
    }
    if (_fileAction == 'Hybrid encrypt' &&
        _hybridPublicKey.text.trim().isNotEmpty) {
      form.fields.add(MapEntry('public_key_pem', _hybridPublicKey.text.trim()));
    }
    if (_fileAction == 'Hybrid decrypt') {
      form.fields.add(
        MapEntry('private_key_pem', _hybridPrivateKey.text.trim()),
      );
    }
    if (_fileAction.startsWith('Authenticated')) {
      if (_fileAction == 'Authenticated encrypt' &&
          _authenticatedEncryption == 'des' &&
          _fileKey.text.isNotEmpty) {
        form.fields.add(MapEntry('key', _fileKey.text));
      }
      if (_fileAction == 'Authenticated encrypt' &&
          _authenticatedEncryption == 'hybrid' &&
          _fileKey.text.trim().contains('PUBLIC KEY')) {
        form.fields.add(MapEntry('key', _fileKey.text.trim()));
      }
      if (_fileAction == 'Authenticated decrypt' &&
          _authenticatedDecryption == 'des') {
        form.fields.add(MapEntry('key', _fileKey.text.trim()));
      }
      if (_fileAction.endsWith('encrypt')) {
        form.fields.add(MapEntry('hash_algorithm', _hashAlgorithm));
        form.fields.add(MapEntry('encryption', _authenticatedEncryption));
        form.fields.add(MapEntry('mode', _mode));
        form.fields.add(const MapEntry('hash_target', 'plaintext'));
        form.fields.add(MapEntry('sign', _fileSign.toString()));
      } else if (_authenticatedDecryption == 'hybrid' &&
          _authenticatedPrivateKey.text.trim().isNotEmpty) {
        form.fields.add(
          MapEntry('private_key_pem', _authenticatedPrivateKey.text.trim()),
        );
      }
    }
    if (_fileAction == 'File hash') {
      form.fields.add(MapEntry('algorithm', _hashAlgorithm));
    }
    final response = await _dio.post<Object?>(
      path,
      data: form,
      options: Options(
        contentType: 'multipart/form-data',
        responseType: ResponseType.bytes,
      ),
    );
    final sourceName = _file?.name ?? _sampleFileName;
    final responseFileName = _filenameFromDisposition(
      response.headers.value('content-disposition'),
    );
    await _saveReturnedFile(
      response.data,
      sourceName: sourceName,
      responseFileName: responseFileName,
    );
    return _displayFileResponse(
      response.data,
      sourceName: sourceName,
      responseFileName: responseFileName,
    );
  }

  Object? _displayFileResponse(
    Object? data, {
    required String sourceName,
    String? responseFileName,
  }) {
    if (data is List<int>) {
      try {
        return jsonDecode(utf8.decode(data));
      } on FormatException {
        return {
          'status': 'File saved',
          'filename':
              responseFileName ??
              (_fileAction.endsWith('decrypt')
                  ? _decryptedName(sourceName)
                  : _encryptedName(sourceName)),
        };
      }
    }
    if (data is String) {
      try {
        return jsonDecode(data);
      } on FormatException {
        return {'status': 'File saved'};
      }
    }
    return data;
  }

  Future<void> _saveReturnedFile(
    Object? data, {
    required String sourceName,
    String? responseFileName,
  }) async {
    if (_fileAction == 'File hash') return;
    if (data is List<int>) {
      try {
        final decoded = jsonDecode(utf8.decode(data));
        if (decoded is Map) {
          await _saveReturnedFile(
            decoded,
            sourceName: sourceName,
            responseFileName: responseFileName,
          );
          return;
        }
      } on FormatException {
        // Non-JSON response bodies are raw encrypted or decrypted file bytes.
      }
      await FilePicker.saveFile(
        fileName:
            responseFileName ??
            (_fileAction.endsWith('decrypt')
                ? _decryptedName(sourceName)
                : _encryptedName(sourceName)),
        bytes: Uint8List.fromList(data),
        mimeType: 'application/octet-stream',
      );
      return;
    }
    if (data is String) {
      try {
        final decoded = jsonDecode(data);
        if (decoded is Map) {
          await _saveReturnedFile(
            decoded,
            sourceName: sourceName,
            responseFileName: responseFileName,
          );
          return;
        }
      } on FormatException {
        // A plain text response is itself the decrypted file content.
      }
      await FilePicker.saveFile(
        fileName: _fileAction.endsWith('decrypt')
            ? _decryptedName(sourceName)
            : _encryptedName(sourceName),
        bytes: Uint8List.fromList(utf8.encode(data)),
        mimeType: 'application/octet-stream',
      );
      return;
    }
    if (data is! Map) return;
    final encoded = _findString(data, {
      'file_base64',
      'content_base64',
      'data_base64',
      'encrypted_file_base64',
      'decrypted_file_base64',
      'plaintext_base64',
      'file_content_base64',
      'file_data_base64',
    });
    final plainText = _fileAction.endsWith('decrypt')
        ? _findString(data, {
                'plaintext',
                'decrypted_content',
                'decrypted_text',
                'content',
              }) ??
              _stringAt(data, 'result')
        : null;
    final outputName = _findString(data, {
      'original_filename',
      'original_name',
      'filename',
      'file_name',
      'output_filename',
    });
    final Uint8List bytes;
    final String name;
    if (encoded != null) {
      bytes = base64Decode(encoded);
      name = _fileAction.endsWith('decrypt')
          ? outputName ?? _decryptedName(sourceName)
          : _encryptedName(outputName ?? sourceName);
    } else if (plainText != null) {
      bytes = Uint8List.fromList(utf8.encode(plainText));
      name = outputName ?? _decryptedName(sourceName);
    } else {
      final package = _packageForDownload(data);
      bytes = Uint8List.fromList(
        utf8.encode(const JsonEncoder.withIndent('  ').convert(package)),
      );
      name = _fileAction.endsWith('decrypt')
          ? outputName ?? _decryptedName(sourceName)
          : _encryptedName(outputName ?? sourceName);
    }
    await FilePicker.saveFile(
      fileName: name,
      bytes: bytes,
      mimeType: 'application/octet-stream',
    );
  }

  Object _packageForDownload(Map data) {
    final package =
        data['package'] ?? data['encrypted_package'] ?? data['result'];
    if (package is Map || package is List || package is String) return package;
    return {
      for (final entry in data.entries)
        if (!entry.key.toString().toLowerCase().contains('private_key'))
          entry.key: entry.value,
    };
  }

  String? _stringAt(Object? data, String key) {
    if (data is Map && data[key] is String) return data[key] as String;
    return null;
  }

  String _encryptedName(String original) {
    final clean = original.replaceAll(
      RegExp(r'\.(json|bin|cryptolab|encrypted)$', caseSensitive: false),
      '',
    );
    return '$clean.cryptolab';
  }

  String _decryptedName(String encrypted) {
    final clean = encrypted.replaceAll(
      RegExp(r'\.(cryptolab|json|bin|encrypted)$', caseSensitive: false),
      '',
    );
    return clean.contains('.') ? clean : '$clean.txt';
  }

  String? _filenameFromDisposition(String? disposition) {
    if (disposition == null) return null;
    final utf8Name = RegExp(
      r"filename\*\s*=\s*UTF-8''([^;]+)",
      caseSensitive: false,
    ).firstMatch(disposition)?.group(1);
    final quotedName = RegExp(
      r'filename\s*=\s*"?([^";]+)"?',
      caseSensitive: false,
    ).firstMatch(disposition)?.group(1);
    final name = utf8Name ?? quotedName;
    if (name == null || name.trim().isEmpty) return null;
    try {
      return Uri.decodeComponent(name.trim());
    } on FormatException {
      return name.trim();
    }
  }

  String? _findString(Object? value, Set<String> acceptedKeys) {
    if (value is Map) {
      for (final entry in value.entries) {
        if (acceptedKeys.contains(entry.key.toString()) &&
            entry.value is String) {
          return entry.value as String;
        }
      }
      for (final nested in value.values) {
        final found = _findString(nested, acceptedKeys);
        if (found != null) return found;
      }
    } else if (value is List) {
      for (final nested in value) {
        final found = _findString(nested, acceptedKeys);
        if (found != null) return found;
      }
    }
    return null;
  }

  void _addStep() {
    setState(
      () => _steps.add({
        'algorithm': _pipelineAlgorithm,
        'operation': _pipelineOperation,
        if (_key.text.isNotEmpty) 'key': _key.text,
        'mode': _mode,
        if (_pipelineOperation == 'decrypt' && _pipelineAlgorithm == 'DES')
          'iv': _iv.text,
      }),
    );
  }

  Future<Object?> _runPipeline() {
    return _post('/api/v1/pipeline/run', {
      'input': _input.text,
      'steps': _steps,
    });
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Secure Data Lab')),
    body: DefaultTabController(
      length: 3,
      child: Column(
        children: [
          const TabBar(
            tabs: [
              Tab(text: 'Algorithms'),
              Tab(text: 'Pipeline'),
              Tab(text: 'Files'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [_algorithmTab(), _pipelineTab(), _filesTab()],
            ),
          ),
        ],
      ),
    ),
  );

  Widget _algorithmTab() => _scroll([
    _drop(
      'Algorithm',
      _algorithm,
      _algorithms,
      (v) => setState(() {
        _algorithm = v;
        if (['MD5', 'SHA-1'].contains(v)) {
          _operation = 'hash';
        } else if (['DSS', 'Diffie-Hellman', 'S-DES'].contains(v)) {
          _operation = 'keygen';
        } else if (v == 'RSA') {
          _operation = 'keypair';
        } else {
          _operation = 'encrypt';
        }
        _result = null;
        _input.text = switch (v) {
          'RSA' => '20',
          'DSS' => 'Hello Lab',
          _ => 'Hello Lab',
        };
        _key.text = switch (v) {
          'S-DES' => '1010101010',
          'Vigenere' => 'KEY',
          'RSA' => '',
          _ => '133457799BBCDFF1',
        };
      }),
    ),
    if (_algorithm == 'DSS')
      _drop(
        'Operation',
        _operation,
        const ['keygen', 'sign', 'verify'],
        (v) => setState(() {
          _operation = v;
          _result = null;
        }),
      ),
    if (_algorithm == 'Diffie-Hellman')
      _drop(
        'Operation',
        _operation,
        const ['keygen', 'exchange', 'shared-secret'],
        (v) => setState(() {
          _operation = v;
          _result = null;
        }),
      ),
    if (_algorithm == 'RSA')
      _drop(
        'Operation',
        _operation,
        const ['keypair', 'encrypt', 'decrypt'],
        (v) => setState(() {
          _operation = v;
          _result = null;
          if (v == 'decrypt') {
            _key.text = _rsaPrivateExponent()?.toString() ?? '';
          }
        }),
      ),
    if (_algorithm == 'DES')
      _drop(
        'Operation',
        _operation,
        const ['encrypt', 'decrypt', 'round-keys'],
        (v) => setState(() {
          _operation = v;
          _result = null;
        }),
      ),
    if (_algorithm == 'Vigenere')
      _drop(
        'Operation',
        _operation,
        const ['encrypt', 'decrypt'],
        (v) => setState(() {
          _operation = v;
          _result = null;
        }),
      ),
    if (_algorithm == 'S-DES')
      _drop(
        'Operation',
        _operation,
        const ['keygen', 'encrypt', 'decrypt'],
        (v) => setState(() {
          _operation = v;
          _result = null;
        }),
      ),
    _field('Input / plaintext / ciphertext / message', _input),
    if (['S-DES', 'DES', 'Vigenere'].contains(_algorithm))
      _field(_algorithm == 'S-DES' ? '10-bit key' : 'Key', _key),
    if (_algorithm == 'Vigenere')
      const Text('Use English letters only. Only A–Z and a–z are shifted.'),
    if (_algorithm == 'S-DES' && _operation == 'decrypt') ...[
      _field('Original plaintext length (bytes)', _originalLength),
      _field('Plaintext encoding', _encoding),
    ],
    if (_algorithm == 'DES')
      _drop('Mode', _mode, const [
        'CBC',
        'ECB',
      ], (v) => setState(() => _mode = v)),
    if (_algorithm == 'RSA') ...[
      _field('p', _p),
      _field('q', _q),
      _field('e', _e),
      if (_operation == 'decrypt') _field('Private exponent d', _key),
    ],
    if (_algorithm == 'Diffie-Hellman') ...[
      _field('p', _p),
      _field('g / base', _g),
      if (_operation == 'shared-secret') ...[
        _field('Your private key', _dhPrivate),
        _field('Other public key', _secondary),
      ],
    ],
    if (_algorithm == 'DSS' && _operation == 'sign')
      _field('DSS private key PEM', _private, maxLines: 5),
    if (_algorithm == 'DSS' && _operation == 'verify') ...[
      _field('DSS public key PEM', _public, maxLines: 5),
      _field('Signature (hex)', _signature, maxLines: 3),
    ],
    if (_algorithm == 'DES' && _operation == 'decrypt') _field('IV (hex)', _iv),
    if (_algorithm == 'RSA')
      const Text(
        'Educational RSA uses p, q, and e to calculate n, phi(n), and the private exponent d.',
      ),
    _button(
      _algorithm == 'RSA'
          ? 'Generate RSA key pair'
          : _algorithm == 'DSS' && _operation == 'keygen'
          ? 'Generate DSS key pair'
          : 'Run',
      () => _run(_executeAlgorithm),
    ),
    _output(),
  ]);

  Widget _pipelineTab() => _scroll([
    _field('Pipeline input', _input),
    Row(
      children: [
        Expanded(
          child: _drop(
            'Algorithm',
            _pipelineAlgorithm,
            const ['S-DES', 'DES', 'Vigenere', 'MD5', 'SHA-1', 'DSS', 'RSA'],
            (v) => setState(() => _pipelineAlgorithm = v),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: _drop(
            'Operation',
            _pipelineOperation,
            const ['encrypt', 'decrypt', 'hash', 'sign', 'verify'],
            (v) => setState(() => _pipelineOperation = v),
          ),
        ),
      ],
    ),
    if (['DES', 'S-DES', 'Vigenere'].contains(_pipelineAlgorithm))
      _field('Step key', _key),
    if (_pipelineAlgorithm == 'Vigenere')
      const Text(
        'Vigenere key: English letters only; other characters are unchanged.',
      ),
    if (_pipelineAlgorithm == 'DES')
      _drop('Mode', _mode, const [
        'CBC',
        'ECB',
      ], (v) => setState(() => _mode = v)),
    if (_pipelineOperation == 'decrypt' && _pipelineAlgorithm == 'DES')
      _field('Step IV (hex)', _iv),
    OutlinedButton.icon(
      onPressed: _addStep,
      icon: const Icon(Icons.add),
      label: const Text('Add stage'),
    ),
    ..._steps.indexed.map(
      (e) => ListTile(
        title: Text('${e.$1 + 1}. ${e.$2['algorithm']} · ${e.$2['operation']}'),
        subtitle: Text(e.$2['key']?.toString() ?? 'No key required'),
        trailing: IconButton(
          onPressed: () => setState(() => _steps.removeAt(e.$1)),
          icon: const Icon(Icons.delete_outline),
        ),
      ),
    ),
    _button('Run pipeline', () => _run(_runPipeline)),
    _output(),
  ]);

  Widget _filesTab() => _scroll([
    if (_file == null && !_fileAction.endsWith('decrypt'))
      _field('Sample text contents (editable)', _fileText, maxLines: 3),
    OutlinedButton.icon(
      onPressed: _busy ? null : _pickFile,
      icon: const Icon(Icons.attach_file),
      label: Text(
        _file?.name ??
            (_fileAction.endsWith('decrypt')
                ? 'Choose encrypted file or package'
                : 'Using sample file · choose another'),
      ),
    ),
    _drop('File operation', _fileAction, const [
      'DES encrypt',
      'DES decrypt',
      'Hybrid encrypt',
      'Hybrid decrypt',
      'Authenticated encrypt',
      'Authenticated decrypt',
      'File hash',
    ], (v) => setState(() => _fileAction = v)),
    if (_fileAction == 'File hash' ||
        _fileAction == 'Authenticated encrypt' ||
        _fileAction == 'DES encrypt' ||
        _fileAction == 'Hybrid encrypt')
      _drop('Integrity hash', _hashAlgorithm, const [
        'sha1',
        'md5',
      ], (v) => setState(() => _hashAlgorithm = v)),
    if (_fileAction.startsWith('DES') ||
        (_fileAction == 'Authenticated encrypt' &&
            _authenticatedEncryption == 'des') ||
        (_fileAction == 'Authenticated decrypt' &&
            _authenticatedDecryption == 'des'))
      _field('Key', _fileKey),
    if (_fileAction == 'Hybrid encrypt')
      _field('RSA public key PEM (optional)', _hybridPublicKey, maxLines: 4),
    if (_fileAction == 'Hybrid decrypt')
      _field('Matching RSA private key PEM', _hybridPrivateKey, maxLines: 5),
    if (_fileAction == 'Authenticated encrypt') ...[
      _drop(
        'Encryption',
        _authenticatedEncryption,
        const ['des', 'hybrid'],
        (v) => setState(() {
          _authenticatedEncryption = v;
          _fileKey.text = v == 'des' ? '133457799BBCDFF1' : '';
        }),
      ),
      if (_authenticatedEncryption == 'hybrid')
        _field('RSA public key PEM (optional)', _fileKey, maxLines: 4),
    ],
    if (_fileAction == 'Authenticated encrypt' &&
        _authenticatedEncryption == 'des')
      _drop('Mode', _mode, const [
        'CBC',
        'ECB',
      ], (v) => setState(() => _mode = v)),
    if (_fileAction == 'Authenticated decrypt') ...[
      _drop(
        'Encrypted package type',
        _authenticatedDecryption,
        const ['des', 'hybrid'],
        (v) => setState(() => _authenticatedDecryption = v),
      ),
      if (_authenticatedDecryption == 'hybrid')
        _field(
          'Matching RSA private key PEM',
          _authenticatedPrivateKey,
          maxLines: 5,
        ),
    ],
    if (_fileAction == 'Authenticated encrypt')
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: const Text('Add DSS digital signature'),
        value: _fileSign,
        onChanged: (value) => setState(() => _fileSign = value),
      ),
    Text(
      _fileAction.endsWith('decrypt')
          ? 'Choose the encrypted file or package. Hybrid decryption needs the private key from the matching encryption run.'
          : 'Choose a text, PDF, image, or other supported file, or use the editable text sample. Encrypted output is saved as a .cryptolab package for re-upload.',
    ),
    if (_busy) const LinearProgressIndicator(),
    _button(switch (_fileAction) {
      'File hash' => 'Upload and calculate ${_hashAlgorithm.toUpperCase()}',
      'DES encrypt' ||
      'Hybrid encrypt' ||
      'Authenticated encrypt' => 'Encrypt and save file',
      _ => 'Decrypt, verify, and save original',
    }, () => _run(_fileRequest)),
    _output(),
  ]);

  Widget _scroll(List<Widget> children) => ListView(
    padding: const EdgeInsets.all(16),
    children: children
        .map(
          (w) => Padding(padding: const EdgeInsets.only(bottom: 12), child: w),
        )
        .toList(),
  );
  Widget _field(String label, TextEditingController c, {int maxLines = 1}) =>
      TextField(
        controller: c,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      );
  Widget _drop(
    String label,
    String value,
    List<String> values,
    ValueChanged<String> onChanged,
  ) => DropdownButtonFormField<String>(
    initialValue: values.contains(value) ? value : values.first,
    decoration: InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
    ),
    items: values
        .map((v) => DropdownMenuItem(value: v, child: Text(v)))
        .toList(),
    onChanged: (v) {
      if (v != null) onChanged(v);
    },
  );
  Widget _button(String label, VoidCallback onPressed) => FilledButton.icon(
    onPressed: _busy ? null : onPressed,
    icon: _busy
        ? const SizedBox(
            width: 18,
            height: 18,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : const Icon(Icons.play_arrow),
    label: Text(_busy ? 'Working…' : label),
  );
  Widget _output() {
    final value = _result;
    if (value == null) return const SizedBox.shrink();
    if (value is! Map) return _resultCard('Result', value);
    final response = Map<String, dynamic>.from(value);
    final error = response['error'] ?? response['detail'];
    if (error != null) return _resultCard('Request error', error);

    final rawSteps = response['intermediate_results'] ?? response['steps'];
    if (rawSteps is List) {
      final finalOutput = response['final_output'] ?? response['result'];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _resultCard('Final output', finalOutput ?? 'No output returned'),
          const SizedBox(height: 8),
          Text(
            'Pipeline stages',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          ...rawSteps.whereType<Map>().map(
            (step) => _pipelineStep(Map<String, dynamic>.from(step)),
          ),
        ],
      );
    }

    final result = response['result'];
    final details = <String, dynamic>{};
    if (result is Map) {
      details.addAll(Map<String, dynamic>.from(result));
    } else if (result != null) {
      details['result'] = result;
    }
    for (final key in [
      'hash',
      'signature',
      'public_key',
      'private_key',
      'parameters',
      'shared_secret',
      'shared_key',
      'keys_match',
      'valid',
      'integrity',
      'integrity_valid',
      'hash_match',
      'block_count',
      'ciphertext',
      'plaintext',
      'iv',
      'mode',
      'round_keys',
    ]) {
      if (response.containsKey(key) && response[key] != null) {
        details[key] = response[key];
      }
    }
    if (details.isEmpty) {
      for (final entry in response.entries) {
        if (!{
          'ok',
          'status',
          'algorithm',
          'input',
          'final_output_hex',
        }.contains(entry.key)) {
          details[entry.key] = entry.value;
        }
      }
    }
    return _resultCard(response['algorithm']?.toString() ?? 'Result', details);
  }

  Widget _pipelineStep(Map<String, dynamic> step) {
    final metadata = step['metadata'] is Map
        ? Map<String, dynamic>.from(step['metadata'] as Map)
        : <String, dynamic>{};
    return Card(
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Stage ${step['step'] ?? ''}: ${step['algorithm'] ?? 'Algorithm'} · ${step['operation'] ?? ''}',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            if (step['input'] != null) _resultLine('Input', step['input']),
            if (step['output'] != null) _resultLine('Output', step['output']),
            for (final key in [
              'mode',
              'iv',
              'ciphertext_hex',
              'hash',
              'signature',
            ])
              if (metadata[key] != null)
                _resultLine(_prettyLabel(key), metadata[key]),
            if (step['error'] != null) _resultLine('Error', step['error']),
          ],
        ),
      ),
    );
  }

  Widget _resultCard(String title, Object? value) {
    final rows = <Widget>[];
    if (value is Map) {
      for (final entry in value.entries) {
        if (entry.key == 'round_keys' && entry.value is List) {
          rows.add(
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: Text('Round keys (${(entry.value as List).length})'),
              children: [
                for (var i = 0; i < (entry.value as List).length; i++)
                  _resultLine('K${i + 1}', (entry.value as List)[i]),
              ],
            ),
          );
        } else if (entry.key == 'integrity' && entry.value is Map) {
          final integrity = Map<String, dynamic>.from(entry.value as Map);
          for (final check in integrity.entries) {
            rows.add(
              _resultLine(
                'Integrity · ${_prettyLabel(check.key)}',
                check.value,
              ),
            );
          }
        } else if (entry.value is Map) {
          rows.add(
            _resultLine(
              _prettyLabel(entry.key),
              const JsonEncoder.withIndent('  ').convert(entry.value),
            ),
          );
        } else if (entry.value is List) {
          rows.add(
            _resultLine(
              _prettyLabel(entry.key),
              (entry.value as List).join('\n'),
            ),
          );
        } else {
          rows.add(_resultLine(_prettyLabel(entry.key), entry.value));
        }
      }
    } else {
      rows.add(_resultLine('Value', value));
    }
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            ...rows,
          ],
        ),
      ),
    );
  }

  Widget _resultLine(String label, Object? value) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: 2),
        SelectableText(value?.toString() ?? '—'),
      ],
    ),
  );

  String _prettyLabel(String key) => switch (key) {
    'result' => 'Output',
    'ciphertext' || 'ciphertext_hex' => 'Ciphertext (hex)',
    'plaintext' => 'Plaintext',
    'hash' => 'Digest',
    'iv' => 'Initialization vector (IV)',
    'mode' => 'Mode',
    'round_keys' => 'Round keys',
    'keys_match' => 'Shared keys match',
    'valid' => 'Signature valid',
    'integrity_valid' || 'hash_match' => 'Integrity verified',
    'matches' => 'Digest matches',
    'block_count' => 'Blocks processed',
    _ =>
      key
          .replaceAll('_', ' ')
          .split(' ')
          .map(
            (word) => word.isEmpty
                ? word
                : '${word[0].toUpperCase()}${word.substring(1)}',
          )
          .join(' '),
  };
}
