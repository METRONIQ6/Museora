import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:museora/main.dart';
import 'package:museora/providers/app_providers.dart';

class _TestSettingsNotifier extends SettingsNotifier {
  _TestSettingsNotifier() {
    state = const AppSettingsState(
      installationId: 'test_inst_01',
      displayName: 'Test Explorer',
      offlineMode: true,
      onboardingDone: true,
    );
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({
      'onboarding_done': true,
      'offline_mode': true,
      'display_name': 'Test Explorer',
    });
  });

  testWidgets('Museora launches, navigates tabs, and renders Home content',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          settingsProvider.overrideWith((ref) => _TestSettingsNotifier()),
        ],
        child: const MuseoraApp(),
      ),
    );

    // Splash screen renders Museora branding
    expect(find.text('MUSEORA'), findsOneWidget);

    // Wait for splash auto-navigation timer (1800ms) + async bundle load
    await tester.pump(const Duration(milliseconds: 2000));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));

    // Bottom navigation bar should be visible with 5 tabs
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
    expect(find.text('Activities'), findsOneWidget);
    expect(find.text('Journal'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    // Switch to Explore tab
    await tester.tap(find.text('Explore'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Museum Explorer'), findsOneWidget);

    // Switch to Activities tab
    await tester.tap(find.text('Activities'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Activity Books'), findsWidgets);

    // Switch to Journal tab
    await tester.tap(find.text('Journal'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('My Heritage Journal'), findsOneWidget);

    // Switch to Profile tab
    await tester.tap(find.text('Profile'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Profile & Settings'), findsOneWidget);
  });
}
