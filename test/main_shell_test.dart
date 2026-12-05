import 'package:flutter_test/flutter_test.dart';
import 'package:qwikro/widgets/main_shell.dart';

void main() {
  test('tabIndexFor highlights the same tab as the Figma frames', () {
    expect(tabIndexFor('/home'), 0);
    expect(tabIndexFor('/orders'), 1);
    expect(tabIndexFor('/orders/P-2011'), 1);
    expect(tabIndexFor('/pick-location'), 1);
    expect(tabIndexFor('/route-plan'), 2);
    expect(tabIndexFor('/wallet'), 2);
    expect(tabIndexFor('/transaction/1042'), 2);
    expect(tabIndexFor('/analytics'), 3);
    expect(tabIndexFor('/safety-alert'), 3);
    expect(tabIndexFor('/profile'), 4);
    expect(tabIndexFor('/personal-profile'), 4);
    expect(tabIndexFor('/unknown'), 0);
  });
}
