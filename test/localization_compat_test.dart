import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_pickers/pickers.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  test('Chinese is the fallback locale', () {
    expect(AppLocalizations.supportedLocales.first, const Locale('zh'));
  });

  testWidgets('generated delegates localize modern Material widgets', (
    tester,
  ) async {
    late MaterialLocalizations materialLocalizations;
    late CupertinoLocalizations cupertinoLocalizations;

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('zh'),
        localizationsDelegates: PickersLocalizations.localizationsDelegates,
        supportedLocales: PickersLocalizations.supportedLocales,
        home: Builder(
          builder: (context) {
            materialLocalizations = MaterialLocalizations.of(context);
            cupertinoLocalizations = CupertinoLocalizations.of(context);
            return Text(AppLocalizations.of(context)!.cancel);
          },
        ),
      ),
    );

    expect(find.text('取消'), findsOneWidget);
    expect(materialLocalizations.cancelButtonLabel, '取消');
    expect(cupertinoLocalizations.cancelButtonLabel, '取消');
  });
}
