import 'dart:convert';

import 'package:http/http.dart' as http;

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

enum ContactResult { ok, rateLimited, unavailable }

/// Talks to server/contact.php (same origin as the site). Nothing is stored client-side.
class ContactApi {
  ContactApi({http.Client? client, Uri? endpoint})
    : _client = client ?? http.Client(),
      _endpoint = endpoint ?? Uri.base.resolve('/api/contact.php');

  final http.Client _client;
  final Uri _endpoint;

  Future<ContactResult> send({required String name, required String email, required String message, required String lang}) async {
    try {
      final res = await _client
          .post(
            _endpoint,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({'name': name, 'email': email, 'message': message, 'consent': true, 'lang': lang}),
          )
          .timeout(const Duration(seconds: 25));
      if (res.statusCode == 200) return ContactResult.ok;
      if (res.statusCode == 429) return ContactResult.rateLimited;
      return ContactResult.unavailable;
    } catch (_) {
      return ContactResult.unavailable;
    }
  }
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
