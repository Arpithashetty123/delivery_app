// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:delivery/color_schemes.g.dart';
import 'package:delivery/core/providers/cache_provider.dart';
import 'package:delivery/core/providers/background_tracking_manager.dart';
import 'package:delivery/features/providers/router_provider.dart';
import 'package:delivery/l10n/app_localizations.dart';
import 'package:delivery/utils/constants.dart';
import 'package:delivery/utils/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:permission_handler/permission_handler.dart'; // Add this import

void runOrdrioApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  final ref = ProviderContainer();
  try {
    await ref.read(cacheProvider.future);
  } catch (e) {
    debugPrint("$e");
  }
  runApp(
    UncontrolledProviderScope(
      container: ref,
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // Function to check and request location permission
Future<void> _checkLocationPermission(BuildContext context) async {
  final status = await Permission.location.status;

  if (status.isGranted) {
    // Foreground granted — now request background location
    final backgroundStatus = await Permission.locationAlways.request();
    if (backgroundStatus.isDenied || backgroundStatus.isPermanentlyDenied) {
      _showPermissionDialog(context);
    }
  } else if (!status.isGranted && !status.isPermanentlyDenied) {
    // Request foreground location
    final newStatus = await Permission.location.request();

    if (newStatus.isGranted) {
      // Foreground granted — now request background
      final backgroundStatus = await Permission.locationAlways.request();
      if (backgroundStatus.isDenied || backgroundStatus.isPermanentlyDenied) {
        _showPermissionDialog(context);
      }
    } else {
      _showPermissionDialog(context);
    }
  } else if (status.isDenied || status.isPermanentlyDenied) {
    _showPermissionDialog(context);
  }
}


  // Function to show the permission prompt dialog
  void _showPermissionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Location Permission Required'),
        content: const Text(
          'This app needs access to your location to provide delivery services. Please enable location permission in your device settings.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop(); // Close the dialog
            },
            child: const Text('Deny'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.of(context).pop(); // Close the dialog
              await openAppSettings(); // Open device settings
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Check location permission when the app loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkLocationPermission(context);
    });

    // Initialize background tracking manager
    ref.watch(backgroundTrackingLifecycleProvider);

    final base = ThemeData.light().textTheme;
    final style = base.copyWith(
      headlineLarge: const TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: helvetica,
      ),
      headlineMedium: const TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: helvetica,
      ),
      headlineSmall: const TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: helvetica,
      ),
      titleLarge:
          const TextStyle(fontWeight: FontWeight.bold, fontFamily: helvetica),
      titleMedium: const TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: manrope,
      ),
      titleSmall: const TextStyle(
        fontWeight: FontWeight.bold,
        fontFamily: manrope,
      ),
      bodyLarge: const TextStyle(
        fontWeight: FontWeight.w500,
        fontFamily: manrope,
      ),
      bodyMedium: const TextStyle(
        fontWeight: FontWeight.w500,
        fontFamily: manrope,
      ),
      bodySmall: const TextStyle(
        fontWeight: FontWeight.w500,
        fontFamily: manrope,
      ),
      labelLarge: const TextStyle(
        fontWeight: FontWeight.w600,
        fontFamily: manrope,
      ),
      labelMedium: const TextStyle(
        fontWeight: FontWeight.w600,
        fontFamily: manrope,
      ),
      labelSmall: const TextStyle(
        fontWeight: FontWeight.w600,
        fontFamily: manrope,
      ),
    );

    return MaterialApp.router(
      title: 'Ordrio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: lightColorScheme,
        scaffoldBackgroundColor: lightColorScheme.surface,
        useMaterial3: true,
        filledButtonTheme: FilledButtonThemeData(
          style: ButtonStyle(
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            padding: const WidgetStatePropertyAll(EdgeInsets.all(16)),
          ),
        ),
        textSelectionTheme: TextSelectionThemeData(
          cursorColor: brandColor,
          selectionColor: brandColor.withOpacity(0.35),
        ),
        textTheme: style,
        appBarTheme: AppBarTheme(
          centerTitle: false,
          backgroundColor: lightColorScheme.surface,
          surfaceTintColor: lightColorScheme.surface,
        ),
        popupMenuTheme: PopupMenuThemeData(
          color: lightColorScheme.surface,
          surfaceTintColor: lightColorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: ButtonStyle(
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            padding: const WidgetStatePropertyAll(EdgeInsets.all(16)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFFAFAFA),
          border: OutlineInputBorder(
            borderSide: BorderSide.none,
            borderRadius: BorderRadius.circular(6),
          ),
          hintStyle: TextStyle(
            color: lightColorScheme.outline,
            fontWeight: FontWeight.normal,
          ),
        ),
        dataTableTheme: DataTableThemeData(
          dividerThickness: 0,
          headingTextStyle: style.bodySmall?.copyWith(
            fontSize: 12,
          ),
          checkboxHorizontalMargin: 8,
          headingRowHeight: 32,
          headingRowColor: WidgetStatePropertyAll(lightColorScheme.background),
        ),
        dialogTheme: DialogTheme(
          surfaceTintColor: lightColorScheme.surface,
          backgroundColor: lightColorScheme.surface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        tabBarTheme: TabBarTheme(
          indicatorColor: lightColorScheme.secondaryContainer,
        ),
        listTileTheme: ListTileThemeData(
          titleTextStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: lightColorScheme.onSurface,
          ),
        ),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: lightColorScheme.secondaryContainer,
          foregroundColor: lightColorScheme.onSecondaryContainer,
        ),
        cardTheme: CardTheme(
          clipBehavior: Clip.antiAlias,
          color: lightColorScheme.background,
          elevation: 0,
          surfaceTintColor: lightColorScheme.surface,
          margin: const EdgeInsets.all(8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
        cupertinoOverrideTheme: CupertinoThemeData(
          brightness: Brightness.light,
          primaryColor: lightColorScheme.primary,
          primaryContrastingColor: lightColorScheme.onPrimary,
          scaffoldBackgroundColor: lightColorScheme.background,
          barBackgroundColor: lightColorScheme.background,
          textTheme: CupertinoTextThemeData(
            textStyle: TextStyle(
              color: lightColorScheme.onBackground,
            ),
          ),
        ),
      ),
      routerConfig: ref.read(routerProvider),
      locale: Locale(ref.lang.name),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
    );
  }
}