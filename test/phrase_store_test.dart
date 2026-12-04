import 'package:flutter_test/flutter_test.dart';
import 'package:say_slow/models/phrase.dart';
import 'package:say_slow/services/phrase_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('defaults and persistence', () async {
    SharedPreferences.setMockInitialValues({});
    final store = PhraseStore();
    expect(await store.load(), isNotEmpty);
    final phrase = Phrase(
      id: 'x',
      text: 'Hello',
      category: PhraseCategory.custom,
      favorite: true,
      createdAt: DateTime.now(),
    );
    await store.save([phrase]);
    expect((await PhraseStore().load()).single.id, 'x');
  });
}
