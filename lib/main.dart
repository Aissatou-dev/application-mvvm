import 'package:application_mvvm/utils/routeur.dart';
import 'package:application_mvvm/utils/theme_person.dart';
import 'package:application_mvvm/var_globale.dart';
import 'package:application_mvvm/views/page_accueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(ChangeNotifierProvider(
    create: (context) => AppState(),
  child: MonApplication(),
  ),
  );
}
class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    print("construction de l'application");
    context.watch<AppState>();//j'abonne mon application a la classe AppState
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      //gestion des routes
      initialRoute: Routeur.routeInitiale,
      routes: Routeur.routes,
      onUnknownRoute: (settings) => MaterialPageRoute(builder: (context) => PageAccueil()),

      //gestion des langues
      locale: Locale("fr","FR"),
      supportedLocales: [
        Locale("fr","FR"),
        Locale("en","US")
      ],
      localizationsDelegates: [
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate
      ],

      //gestion des thèmes
      theme: ThemePerson.modeClaire,
      darkTheme: ThemePerson.modeSombre,

      //selection du thème
      themeMode:AppState().themeChoisi ?? ThemeMode.system,
    );
  }
}