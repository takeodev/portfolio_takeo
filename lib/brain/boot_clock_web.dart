import 'dart:js_interop';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

@JS('performance.now')
external double _now();

@JS('__bootT0')
external double? get _bootT0;

/// Milliseconds the page has already been drawing the logotype in web/index.html before Flutter started
/// (the HTML script stores "performance.now()" in "window.__bootT0"; 0 when the HTML mark is absent or disabled).
double bootElapsedMs() {
  final t0 = _bootT0;
  if (t0 == null) return 0;
  final e = _now() - t0;
  return e < 0 ? 0 : e;
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
