import 'package:flutter_test/flutter_test.dart';

import 'package:input_demo/main.dart';

void main() {
  testWidgets('shows recognized input after a tap', (tester) async {
    await tester.pumpWidget(const InputDemoApp());

    expect(find.text('No input recognized yet'), findsOneWidget);
    expect(find.textContaining('recognized:'), findsNothing);

    await tester.tap(find.text('No input recognized yet'));
    await tester.pump();

    expect(find.text('No input recognized yet'), findsNothing);
    expect(find.textContaining('recognized:'), findsOneWidget);
    expect(find.textContaining('Event:', findRichText: true), findsOneWidget);
    expect(find.textContaining('Local:', findRichText: true), findsOneWidget);
  });
}
