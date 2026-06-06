import 'package:flutter/material.dart';
import 'package:rickandmorty/consrants.dart';
import 'approuter.dart';

void main() {
  runApp(const RickAndMorty());
}

class RickAndMorty extends StatelessWidget {
  const RickAndMorty({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    final AppRouter appRouter = AppRouter();



    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: 'splash',
      onGenerateRoute: appRouter.generateRoute,
      theme: Constants.lightTheme,       // الثيم العادي
      darkTheme: Constants.darkTheme,    // الثيم الداكن
      themeMode: ThemeMode.system,

    );
  }
}

