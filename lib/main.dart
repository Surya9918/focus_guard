import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/focus_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => FocusProvider()),
      ],
      child: const FocusGuardApp(),
    ),
  );
}

class FocusGuardApp extends StatelessWidget {
  const FocusGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FocusGuard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(
          0xFFFDFBFF,
        ), // Very light lavender/white
        fontFamily: 'Roboto', // Default font, can be changed to match exactly
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFFEBE6F5),
          selectedItemColor: Colors.black87,
          unselectedItemColor: Colors.black54,
          selectedLabelStyle: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

// --- Main Navigation Shell ---
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const FocusBreakersScreen(),
    const AISettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.info_outline),
            label: 'Focus Breakers',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'AI Settings',
          ),
        ],
      ),
    );
  }
}

// --- 1. HOME SCREEN (From Screenshot) ---
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _taskController = TextEditingController();

  @override
  void dispose() {
    _taskController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final focusProvider = Provider.of<FocusProvider>(context);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'FocusGuard',
          style: TextStyle(
            color: Colors.black87,
            fontSize: 24,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),

            // Circular Screen Time Display
            Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFEBE6F5), // Light purple ring
                  width: 15,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Focus Timer',
                    style: TextStyle(
                      color: Colors.black54,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    focusProvider.formattedTime,
                    style: const TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.w300,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(width: 40, height: 1, color: Colors.grey.shade400),
                ],
              ),
            ),

            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () {
                    if (focusProvider.isRunning) {
                      focusProvider.pauseTimer();
                    } else {
                      focusProvider.startTimer();
                    }
                  },
                  child: Text(focusProvider.isRunning ? 'PAUSE' : 'START'),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: () {
                    focusProvider.stopTimer();
                  },
                  child: const Text('RESET'),
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Active Status Pill
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFE8E0FB),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.black87,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'FocusGuard Active',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // Highlights Section
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "TODAY'S HIGHLIGHTS",
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),

            const SizedBox(height: 15),

            // Highlights Grid using Rows for perfect aspect ratio control
            Row(
              children: [
                Expanded(
                  child: HighlightCard(
                    title: 'Most used app',
                    customWidget: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black87, width: 2),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                const Expanded(
                  child: HighlightCard(
                    title: 'Time on distracting apps',
                    value: '0m',
                    valueColor: Color(0xFF947218), // Gold/Brown color
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            const Row(
              children: [
                Expanded(
                  child: HighlightCard(
                    title: 'Times FocusGuard helped',
                    value: '0',
                    valueColor: Color(0xFF5A61D9), // Blue color
                  ),
                ),
                SizedBox(width: 15),
                Expanded(
                  child: HighlightCard(
                    title: 'Your focus score',
                    value: '100',
                    valueColor: Color(0xFF140066), // Dark purple text
                    backgroundColor: Color(0xFFDFDBFC), // Slightly darker card
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            
            // Tasks Section
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "TASKS",
                style: TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _taskController,
                    decoration: const InputDecoration(
                      hintText: 'Add a new task...',
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 10),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add),
                  onPressed: () {
                    if (_taskController.text.isNotEmpty) {
                      focusProvider.addTask(_taskController.text);
                      _taskController.clear();
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: focusProvider.tasks.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(focusProvider.tasks[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      focusProvider.removeTask(index);
                    },
                  ),
                );
              },
            ),
            const SizedBox(height: 30),

          ],
        ),
      ),
    );
  }
}

// Reusable Highlight Card Widget
class HighlightCard extends StatelessWidget {
  final String title;
  final String? value;
  final Color? valueColor;
  final Color? backgroundColor;
  final Widget? customWidget;

  const HighlightCard({
    super.key,
    required this.title,
    this.value,
    this.valueColor,
    this.backgroundColor,
    this.customWidget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor ?? const Color(0xFFEAE5F2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              color: Colors.black87.withOpacity(0.8),
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (value != null)
            Text(
              value!,
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.w400,
                color: valueColor ?? Colors.black87,
              ),
            ),
          if (customWidget != null) customWidget!,
        ],
      ),
    );
  }
}

// --- 2. FOCUS BREAKERS SCREEN (App Selection) ---
class FocusBreakersScreen extends StatefulWidget {
  const FocusBreakersScreen({super.key});

  @override
  State<FocusBreakersScreen> createState() => _FocusBreakersScreenState();
}

class _FocusBreakersScreenState extends State<FocusBreakersScreen> {
  // Dummy data for app list
  final List<Map<String, dynamic>> _apps = [
    {'name': 'Instagram', 'isRestricted': true, 'icon': Icons.camera_alt},
    {'name': 'TikTok', 'isRestricted': true, 'icon': Icons.music_note},
    {'name': 'YouTube', 'isRestricted': false, 'icon': Icons.play_arrow},
    {'name': 'X (Twitter)', 'isRestricted': true, 'icon': Icons.close},
    {'name': 'WhatsApp', 'isRestricted': false, 'icon': Icons.chat},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Restrict Apps',
          style: TextStyle(color: Colors.black87),
        ),
      ),
      body: ListView.builder(
        itemCount: _apps.length,
        itemBuilder: (context, index) {
          return SwitchListTile(
            activeColor: const Color(0xFF5A61D9),
            secondary: Icon(_apps[index]['icon'], color: Colors.black54),
            title: Text(
              _apps[index]['name'],
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            subtitle: Text(
              _apps[index]['isRestricted'] ? 'Blocked during focus' : 'Allowed',
              style: TextStyle(
                fontSize: 12,
                color: _apps[index]['isRestricted']
                    ? Colors.red.shade300
                    : Colors.green,
              ),
            ),
            value: _apps[index]['isRestricted'],
            onChanged: (bool value) {
              setState(() {
                _apps[index]['isRestricted'] = value;
              });
            },
          );
        },
      ),
    );
  }
}

// --- 3. AI SETTINGS SCREEN ---
class AISettingsScreen extends StatelessWidget {
  const AISettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'AI Settings',
          style: TextStyle(color: Colors.black87),
        ),
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'BEHAVIOR',
              style: TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.psychology, color: Color(0xFF5A61D9)),
            title: const Text('Strict AI Mode'),
            subtitle: const Text(
              'AI automatically blocks newly installed distracting apps.',
            ),
            trailing: Switch(
              value: true,
              onChanged: (val) {},
              activeColor: const Color(0xFF5A61D9),
            ),
          ),
          ListTile(
            leading: const Icon(
              Icons.notifications_active,
              color: Color(0xFF5A61D9),
            ),
            title: const Text('Smart Interventions'),
            subtitle: const Text(
              'Get AI prompts before opening restricted apps.',
            ),
            trailing: Switch(
              value: true,
              onChanged: (val) {},
              activeColor: const Color(0xFF5A61D9),
            ),
          ),
          const Divider(),
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text(
              'ACCOUNT',
              style: TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('Profile'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.data_usage),
            title: const Text('Data Usage & Permissions'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
