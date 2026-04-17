import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:grind_tracking/core/router/router.dart';
import 'package:grind_tracking/main_page.dart';

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

// class AppBootstrap extends ConsumerWidget {
//   const AppBootstrap({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final init = ref.watch(appInitProvider);

//     return init.when(
//       loading: () => const MaterialApp(
//         debugShowCheckedModeBanner: false,
//         home: Scaffold(
//           backgroundColor: Colors.black,
//           body: Center(child: CircularProgressIndicator()),
//         ),
//       ),
//       error: (e, _) => MaterialApp(
//         home: Scaffold(
//           body: Center(child: Text("Error: $e")),
//         ),
//       ),
//       data: (_) => const MyApp(),
//     );
//   }
// }

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xff0F0F0F),
        canvasColor: const Color(0xff0F0F0F),
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: FadeUpwardsPageTransitionsBuilder(),
          },
        ),
        splashFactory: NoSplash.splashFactory,
        navigationBarTheme: const NavigationBarThemeData(
          backgroundColor: Color(0xff0F0F0F),
          indicatorColor: Color(0xff2A2A2A),
        ),
      ),
    );
  }
}
