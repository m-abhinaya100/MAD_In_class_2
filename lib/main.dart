import 'package:flutter/material.dart';

/// In-Class Activity 02: Creating Themes in Flutter (Part 1)
/// Implements Light/Dark theme switching with AnimatedContainer,
/// Switch widget, custom duration, and dynamic icons.

void main() {
  runApp(const RunApp());
}

/// Root widget that holds theme state and provides ThemeData to the app.
class RunApp extends StatefulWidget {
  const RunApp({super.key});

  @override
  State<RunApp> createState() => _RunAppState();
}

class _RunAppState extends State<RunApp> {
  // Variable to manage the current theme mode (light, dark, or system).
  ThemeMode _themeMode = ThemeMode.system;

  /// Toggles the app theme. Called when user selects Light, Dark, or when
  /// using the Switch. setState triggers a rebuild so the UI reflects the change.
  void changeTheme(ThemeMode themeMode) {
    setState(() {
      _themeMode = themeMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Theme Demo',

      // Light theme: cohesive color scheme with blueGrey primary and light scaffold.
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueGrey,
          brightness: Brightness.light,
          primary: Colors.blueGrey,
        ),
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: Colors.grey[200],
        appBarTheme: AppBarTheme(
          centerTitle: true,
          elevation: 2,
          shadowColor: Colors.black26,
        ),
        cardTheme: CardThemeData(
          elevation: 4,
          shadowColor: Colors.black26,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),

      // Dark theme: standard dark palette with contrasting surfaces.
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.dark(
          primary: Colors.blueGrey[300]!,
          surface: const Color(0xFF121212),
          onSurface: Colors.white,
        ),
        primarySwatch: Colors.blueGrey,
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 2,
          backgroundColor: Color(0xFF1E1E1E),
        ),
        cardTheme: CardThemeData(
          elevation: 4,
          shadowColor: Colors.black54,
          color: const Color(0xFF1E1E1E),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),

      // Connects our state variable to the app—when _themeMode changes, the app rebuilds with the selected theme.
      themeMode: _themeMode,

      home: Scaffold(
        appBar: AppBar(
          title: const Text('Theme Demo'),
        ),
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ——— Part 1: Centered content card ———
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // Part 1: Circular container with theme-based background.
                        // Task 1: AnimatedContainer animates color/size changes.
                        // Task 3: 500ms duration for a smooth, noticeable transition.
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 500),
                          width: 280,
                          height: 280,
                          margin: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: _themeMode == ThemeMode.dark
                                ? Colors.white
                                : Colors.grey,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.2),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          alignment: Alignment.center,
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                              'Mobile App Development Testing',
                              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                                    fontSize: 18,
                                    color: _themeMode == ThemeMode.dark
                                        ? Colors.black
                                        : Colors.black87,
                                  ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        const Text(
                          'Choose the Theme:',
                          style: TextStyle(fontSize: 16),
                        ),
                        const SizedBox(height: 16),
                        // Part 2 Task 2: Single Switch instead of two buttons.
                        // Task 4: Dynamic icon—Sun in light mode, Moon in dark mode.
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              _themeMode == ThemeMode.dark
                                  ? Icons.nightlight_round
                                  : Icons.wb_sunny,
                              size: 28,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                            const SizedBox(width: 12),
                            Switch(
                              value: _themeMode == ThemeMode.dark,
                              onChanged: (isDark) {
                                setState(() {
                                  _themeMode =
                                      isDark ? ThemeMode.dark : ThemeMode.light;
                                });
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _themeMode == ThemeMode.dark ? 'Dark' : 'Light',
                          style: Theme.of(context).textTheme.labelLarge,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                // Optional: Keep explicit Light/Dark buttons for accessibility.
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FilledButton.icon(
                      onPressed: () => changeTheme(ThemeMode.light),
                      icon: const Icon(Icons.wb_sunny, size: 20),
                      label: const Text('Light'),
                    ),
                    const SizedBox(width: 12),
                    FilledButton.tonalIcon(
                      onPressed: () => changeTheme(ThemeMode.dark),
                      icon: const Icon(Icons.nightlight_round, size: 20),
                      label: const Text('Dark'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
