import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio_takeo/brain/constants.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

void main() {
  test('years of experience follow the career start date', () {
    expect(yearsOfExperience(DateTime(2026, 1, 31)), 10);
    expect(yearsOfExperience(DateTime(2026, 2, 1)), 11);
    expect(yearsOfExperience(DateTime(2026, 12, 9)), 11);
    expect(yearsOfExperience(DateTime(2027, 2, 1)), 12);
  });
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
