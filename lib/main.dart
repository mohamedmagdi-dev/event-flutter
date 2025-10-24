import 'package:evently_c16/firebase_options.dart';
import 'package:evently_c16/l10n/app_localizations.dart';
import 'package:evently_c16/routes.dart';
import 'package:evently_c16/share_pref/share_pref.dart';
import 'package:evently_c16/ui/common/AppSharedPreferences.dart';
import 'package:evently_c16/ui/design/design.dart';
import 'package:evently_c16/ui/providers/AppAuthProvider.dart';
import 'package:evently_c16/ui/providers/LanguageProvider.dart';
import 'package:evently_c16/ui/providers/ThemeProvider.dart';
import 'package:evently_c16/ui/screens/addEvent/AddEventScreen.dart';
import 'package:evently_c16/ui/screens/home/HomeScreen.dart';
import 'package:evently_c16/ui/screens/login/LoginScreen.dart';
import 'package:evently_c16/ui/screens/onBoarding/OnBoarding.dart';
import 'package:evently_c16/ui/screens/onBoarding/onboarding_screen2.dart';
import 'package:evently_c16/ui/screens/register/RegisterScreen.dart';
import 'package:evently_c16/ui/screens/editEvent/edit_event.dart';
import 'package:evently_c16/ui/screens/eventDetails/event_details.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  await AppSharedPreferences.init();
  final isFirstTime = await SharedPref.isFirstTimeUser();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => LanguageProvider()),
        ChangeNotifierProvider(create: (_) => AppAuthProvider()),
      ],
      child: MyApp(isFirstTime: isFirstTime),
    ),
  );
}

class MyApp extends StatelessWidget {
  final bool isFirstTime;

  const MyApp({super.key, required this.isFirstTime});

  @override
  Widget build(BuildContext context) {
    ThemeProvider provider = Provider.of<ThemeProvider>(context);
    LanguageProvider languageProvider = Provider.of<LanguageProvider>(context);
    AppAuthProvider authProvider = Provider.of<AppAuthProvider>(context);

    return MaterialApp(
      title: 'Evently',
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: provider.getSelectedThemeMode(),
      initialRoute: _getInitialRoute(authProvider),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: languageProvider.getSelectedLocale(),
      debugShowCheckedModeBanner: false,
      routes: {
        AppRoutes.OnBoardingScreen.name: (context) => const OnBoardingScreen(),
        '/onboarding2': (context) => const OnboardingScreen2(),
        AppRoutes.RegisterScreen.name: (context) => RegisterScreen(),
        AppRoutes.LoginScreen.name: (context) => LoginScreen(),
        AppRoutes.HomeScreen.name: (context) => HomeScreen(),
        AppRoutes.AddEvent.name: (context) => AddEventScreen(),
        EditEvent.routeName: (context) => const EditEvent(),
        EventDetails.routeName: (context) => const EventDetails(),
      },
    );
  }

  String _getInitialRoute(AppAuthProvider authProvider) {
    if (isFirstTime) {
      return AppRoutes.OnBoardingScreen.name;
    } else if (authProvider.isLoggedInBefore()) {
      return AppRoutes.HomeScreen.name;
    } else {
      return AppRoutes.LoginScreen.name;
    }
  }
}