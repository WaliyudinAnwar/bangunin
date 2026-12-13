import 'package:bangunin/domain/radius.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('ketikan km dengan koma', () => expect(parseRadiusInput('1,5', DistanceUnit.km), 1500));
  test('ketikan km dengan titik', () => expect(parseRadiusInput('10.2', DistanceUnit.km), 10200));
  test('ketikan meter', () => expect(parseRadiusInput(' 500 ', DistanceUnit.m), 500));
  test('bukan angka', () => expect(parseRadiusInput('abc', DistanceUnit.km), isNull));
  test('kosong atau nol', () {
    expect(parseRadiusInput('', DistanceUnit.km), isNull);
    expect(parseRadiusInput('0', DistanceUnit.m), isNull);
  });
  test('batas radius', () {
    expect(checkRadius(50), RadiusIssue.tooSmall);
    expect(checkRadius(150), RadiusIssue.belowReliable);
    expect(checkRadius(500), isNull);
    expect(checkRadius(10000), isNull);
    expect(checkRadius(50001), RadiusIssue.tooLarge);
  });
  test('format jarak', () {
    expect(formatDistance(500), '500 m');
    expect(formatDistance(1000), '1 km');
    expect(formatDistance(1500), '1,5 km');
    expect(formatDistance(8400), '8,4 km');
    expect(formatDistance(10000), '10 km');
  });
  test('teks kolom sesuai satuan', () {
    expect(radiusInputText(1500, DistanceUnit.km), '1,5');
    expect(radiusInputText(10000, DistanceUnit.km), '10');
    expect(radiusInputText(500, DistanceUnit.m), '500');
  });
}
