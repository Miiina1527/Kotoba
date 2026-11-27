import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba/features/editor/domain/tag_input_formatter.dart';

void main() {
  test('impide editar una parte del tag, pero admite borrarlo entero', () {
    final formatter = TagInputFormatter();
    const text = 'A[[KOTOBA:1]]B';
    const old = TextEditingValue(text: text);
    expect(
      formatter.formatEditUpdate(
        old,
        const TextEditingValue(text: 'A[[KOTOBA:2]]B'),
      ),
      old,
    );
    expect(
      formatter.formatEditUpdate(
        old,
        const TextEditingValue(text: 'A[[KOTOB:1]]B'),
      ),
      old,
    );
    expect(
      formatter.formatEditUpdate(
        old,
        const TextEditingValue(text: 'A[[KOTxOBA:1]]B'),
      ),
      old,
    );
    expect(
      formatter.formatEditUpdate(old, const TextEditingValue(text: 'AB')).text,
      'AB',
    );
    expect(
      formatter
          .formatEditUpdate(
            old,
            const TextEditingValue(text: 'A![[KOTOBA:1]]B'),
          )
          .text,
      'A![[KOTOBA:1]]B',
    );
  });
}
