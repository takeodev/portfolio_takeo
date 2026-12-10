import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:portfolio_takeo/brain/contact_api.dart';
import 'package:portfolio_takeo/l10n/app_localizations.dart';
import 'package:portfolio_takeo/l10n/app_localizations_controller.dart';
import 'package:portfolio_takeo/widgets/contact_form.dart';
import 'package:provider/provider.dart';

// Hash: 6486f78bf8412240c6e10e7c4027919d: 8e171bda1389bf6a88fbb32757b77fff | e3fe6d057f44794ab6098de4ada86d80: 4f6a086bc020299bc1605cd6b8ac1cde

Widget host(ContactApi api) => ChangeNotifierProvider(
  create: (_) => AppLocalizationsController(),
  child: MaterialApp(
    locale: const Locale('en', 'US'),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: Scaffold(
      body: SingleChildScrollView(child: ContactForm(api: api)),
    ),
  ),
);

ContactApi apiReturning(int status, List<http.Request> sink) => ContactApi(
  endpoint: Uri.parse('https://x.test/api/contact.php'),
  client: MockClient((r) async {
    sink.add(r);
    return http.Response('{}', status);
  }),
);

Future<void> fill(WidgetTester t, {bool consent = true}) async {
  await t.enterText(find.byType(TextFormField).at(0), 'Maria Souza');
  await t.enterText(find.byType(TextFormField).at(1), 'maria@example.com');
  await t.enterText(find.byType(TextFormField).at(2), 'Hello Takeo, I would like to talk.');
  if (consent) await t.tap(find.byType(Checkbox));
  await t.pump();
}

void main() {
  setUp(() => TestWidgetsFlutterBinding.ensureInitialized());

  testWidgets('empty submit shows errors and sends nothing', (t) async {
    final sent = <http.Request>[];
    await t.pumpWidget(host(apiReturning(200, sent)));
    await t.tap(find.text('Send message'));
    await t.pump();
    expect(find.text('Required field'), findsNWidgets(2));
    expect(find.text('Write at least 10 characters'), findsOneWidget);
    expect(find.text('You must agree to send'), findsOneWidget);
    expect(sent, isEmpty);
  });

  testWidgets('invalid e-mail is rejected', (t) async {
    final sent = <http.Request>[];
    await t.pumpWidget(host(apiReturning(200, sent)));
    await fill(t);
    await t.enterText(find.byType(TextFormField).at(1), 'not-an-email');
    await t.tap(find.text('Send message'));
    await t.pump();
    expect(find.text('Enter a valid e-mail'), findsOneWidget);
    expect(sent, isEmpty);
  });

  testWidgets('valid submit posts JSON with consent and shows success', (t) async {
    final sent = <http.Request>[];
    await t.pumpWidget(host(apiReturning(200, sent)));
    await fill(t);
    await t.tap(find.text('Send message'));
    await t.pumpAndSettle();
    expect(sent, hasLength(1));
    expect(sent.single.body, contains('"consent":true'));
    expect(sent.single.body, contains('maria@example.com'));
    expect(find.text('Message sent!'), findsOneWidget);
  });

  testWidgets('rate limit shows a friendly message and keeps the text', (t) async {
    await t.pumpWidget(host(apiReturning(429, [])));
    await fill(t);
    await t.tap(find.text('Send message'));
    await t.pumpAndSettle();
    expect(find.textContaining('Too many messages'), findsOneWidget);
    expect(find.text('Maria Souza'), findsOneWidget);
  });

  testWidgets('server error shows a friendly message', (t) async {
    await t.pumpWidget(host(apiReturning(502, [])));
    await fill(t);
    await t.tap(find.text('Send message'));
    await t.pumpAndSettle();
    expect(find.textContaining('Could not send'), findsOneWidget);
  });
}

// Hash: a1acd94f9aa84f55e775a45efebc9cc2: 6db3a0d37641ce96c2ccd86fd5c24af0 | bac953e88f6d79514b0b6fc42eb6f3b7: 43a6da8ce435f585b4e067c2b153bc99
