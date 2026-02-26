import 'package:edu_management/register.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:provider/provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  setupLocator();

  runApp(MultiProvider(providers: providers, child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  final _localizationsDelegates = const [
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ];

  final _locale = const [Locale('en'), Locale('km')];

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        final FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus &&
            currentFocus.focusedChild != null) {
          FocusManager.instance.primaryFocus!.unfocus();
        }
      },
      child: Consumer<LangSingleton>(
        builder: (_, lang, _) => MaterialApp.router(
          debugShowCheckedModeBanner: false,
          checkerboardOffscreenLayers: true,
          routerDelegate: router.routerDelegate,
          routeInformationParser: router.routeInformationParser,
          routeInformationProvider: router.routeInformationProvider,
          theme: AppTheme.lightTheme,
          locale: Locale(lang.langCode),
          supportedLocales: _locale,
          localizationsDelegates: _localizationsDelegates,
          darkTheme: AppTheme.darkTheme,
          themeMode: context.themeMode,
          builder: (context, child) {
            return Overlay(
              initialEntries: [
                OverlayEntry(
                  builder: (context) => OverlayPortal(
                    controller: GlobalOverlay.instance.loader,
                    overlayChildBuilder: (context) => Container(
                      color: Colors.black38,
                      child: const SpinKitRing(
                        color: AppColor.primaryColor,
                        lineWidth: 4,
                      ),
                    ),
                    child: child!,
                  ),
                ),
              ],
            );
            // return child!;
          },
        ),
      ),
    );
  }
}
