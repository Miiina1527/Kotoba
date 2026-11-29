import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/features/visual/presentation/visual_context_dialog.dart';

void main() {
  test('legacy OCR recognition guides are not lettering regions', () {
    expect(isLegacyOcrGuideName('OCR 1'), isTrue);
    expect(isLegacyOcrGuideName(' OCR 82 '), isTrue);
    expect(isLegacyOcrGuideName('Balloon 1'), isFalse);
    expect(isLegacyOcrGuideName('OCR review'), isFalse);
    expect(isLegacyOcrGuideName(null), isFalse);
  });
}
