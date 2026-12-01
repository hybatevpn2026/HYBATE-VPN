
import 'package:flutter/material.dart';

void main() {
  runApp(const HabateApp());
}

class HabateApp extends StatelessWidget {
  const HabateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const HabateHome(),
    );
  }
}

class HabateHome extends StatefulWidget {
  const HabateHome({super.key});

  @override
  State<HabateHome> createState() => _HabateHomeState();
}

class _HabateHomeState extends State<HabateHome> {
  bool connected = false;
  bool gamingMode = true;
  String server = 'Germany';
  
  final servers = ['Germany', 'Netherlands', 'France', 'USA', 'Singapore'];

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF080D19),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(22),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const Icon(Icons.shield_rounded,
                    size: 65, color: Color(0xFF00D9FF)),
                const SizedBox(height: 10),
                const Text(
                  'HABATE VPN',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 2,
                  ),
                ),
                const Text(
                  'GAMING EDITION',
                  style: TextStyle(
                    color: Color(0xFF00D9FF),
                    letterSpacing: 4,
                  ),
                ),
                const SizedBox(height: 40),

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111D30),
                    borderRadius: BorderRadius.circular(25),
                    border: Border.all(
                      color: const Color(0xFF00D9FF).withOpacity(0.4),
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        connected
                            ? Icons.verified_rounded
                            : Icons.shield_outlined,
                        size: 75,
                        color: connected
                            ? Colors.greenAccent
                            : const Color(0xFF00D9FF),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        connected ? 'متصل' : 'غير متصل',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'HABATE GAMING VPN',
                        style: TextStyle(color: Colors.white54),
                      ),
                      const SizedBox(height: 25),
                      SizedBox(
                        width: 190,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              connected = !connected;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: connected
                                ? Colors.redAccent
                                : const Color(0xFF00BFEA),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: Text(
                            connected ? 'DISCONNECT' : 'CONNECT',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                _sectionTitle('وضع الألعاب 🎮'),
                SwitchListTile(
                  value: gamingMode,
                  activeColor: const Color(0xFF00D9FF),
                  title: const Text('PUBG GAMING MODE'),
                  subtitle: const Text('إعداد مخصص للألعاب'),
                  onChanged: (value) {
                    setState(() => gamingMode = value);
                  },
                ),

                const SizedBox(height: 20),
                _sectionTitle('اختيار السيرفر 🌍'),

                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111D30),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: DropdownButton<String>(
                    value: server,
                    isExpanded: true,
                    underline: const SizedBox(),
                    dropdownColor: const Color(0xFF111D30),
                    items: servers.map((item) {
                      return DropdownMenuItem(
                        value: item,
                        child: Text(item),
                      );
                    }).toList(),
                    onChanged: connected ? null : (value) {
                      if (value != null) {
                        setState(() => server = value);
                      }
                    },
                  ),
                ),

                const SizedBox(height: 25),
                _sectionTitle('مميزات التطبيق ⚡'),

                _feature(Icons.speed, 'اتصال مستقر'),
                _feature(Icons.sports_esports, 'وضع PUBG'),
                _feature(Icons.public, 'سيرفرات متعددة'),
                _feature(Icons.security, 'حماية الاتصال'),

                const SizedBox(height: 30),
                const Text(
                  'HABATE VPN © 2026',
                  style: TextStyle(color: Colors.white38),
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
            color: Color(0xFF00D9FF),
          ),
        ),
      ),
    );
  }

  Widget _feature(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF00D9FF)),
      title: Text(title),
    );
  }
}
