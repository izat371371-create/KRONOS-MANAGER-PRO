

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const KronosPro());
}

const bg = Color(0xFF10151D);
const screen = Color(0xFF202A36);
const gold = Color(0xFFD6AE55);
const blue = Color(0xFF287EAA);

class KronosPro extends StatelessWidget {
  const KronosPro({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const KronosScreen(),
    );
  }
}

class KronosScreen extends StatefulWidget {
  const KronosScreen({super.key});

  @override
  State<KronosScreen> createState() => _KronosScreenState();
}

class _KronosScreenState extends State<KronosScreen> {
  String language = 'ar';
  String page = 'SET LIST';
  int bank = 0;
  int pageNumber = 1;
  int selectedPad = 0;

  final List<String> pages = [
    'SET LIST',
    'PROGRAM',
    'COMBI',
    'DRUM KIT',
    'WAVE SEQ',
    'SOURCE',
    'TARGET',
  ];

  final List<String> setLists = [
    'LIVE SHOW',
    'IRAQI MUSIC',
    'KURDISH',
    'ARABIC',
    'STRINGS',
    'PIANO',
    'ORIENTAL',
    'FAVORITES',
    'PARTY',
    'CLASSIC',
    'DANCE',
    'CUSTOM SET',
    'BANK 13',
    'BANK 14',
    'BANK 15',
    'BANK 16',
  ];

  final List<String> programs = [
    'Concert Grand',
    'Warm Piano',
    'Grand Piano',
    'Vintage EP',
    'Stage Piano',
    'Bright Piano',
    'Soft Strings',
    'Violin Solo',
    'Cello Ensemble',
    'Orchestra',
    'Synth Lead',
    'Analog Pad',
    'Arabic Lead',
    'Kaman',
    'Kanun',
    'Accordion',
  ];

  final List<String> targetSounds = [];
  final Set<int> selectedSounds = {};

  String tr(String ar, String de, String en) {
    if (language == 'de') return de;
    if (language == 'en') return en;
    return ar;
  }

  List<String> currentSounds() {
    if (page == 'SET LIST') return setLists;
    if (page == 'COMBI') {
      return [
        'Live Orchestra',
        'Arabic Ensemble',
        'Kurdish Live',
        'Strings Layer',
        'Piano + Pad',
        'Dance Combi',
        'Classic Brass',
        'Soft Ensemble',
        'Grand Layer',
        'Stage Combi',
        'Oriental Mix',
        'Live Band',
      ];
    }
    if (page == 'DRUM KIT') {
      return [
        'Standard Kit',
        'Studio Kit',
        'Jazz Kit',
        'Rock Kit',
        'Arabic Kit',
        'Kurdish Kit',
        'Percussion',
        'Electronic Kit',
      ];
    }
    if (page == 'WAVE SEQ') {
      return [
        'Wave Sequence 1',
        'Wave Sequence 2',
        'Ambient Waves',
        'Motion Sequence',
        'Classic Waves',
        'Soft Motion',
      ];
    }
    if (page == 'TARGET') return targetSounds;
    if (page == 'SOURCE') return programs;
    return programs;
  }

  Color padColor(int i) {
    const colors = [
      Color(0xFF345D83),
      Color(0xFF80523C),
      Color(0xFF426B58),
      Color(0xFF704B79),
      Color(0xFF806C36),
      Color(0xFF3B7180),
      Color(0xFF754B50),
      Color(0xFF52617D),
    ];
    return colors[i % colors.length];
  }

  void changePage(String value) {
    setState(() {
      page = value;
      selectedSounds.clear();
      pageNumber = 1;
    });
  }

  void copySounds() {
    setState(() {
      for (final index in selectedSounds) {
        if (index < programs.length &&
            !targetSounds.contains(programs[index])) {
          targetSounds.add(programs[index]);
        }
      }
      selectedSounds.clear();
    });
  }

  Widget metalButton(
    String text,
    VoidCallback action, {
    Color color = const Color(0xFF354454),
  }) {
    return Padding(
      padding: const EdgeInsets.all(3),
      child: ElevatedButton(
        onPressed: action,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          side: const BorderSide(color: Colors.white24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
          padding: const EdgeInsets.symmetric(
            horizontal: 13,
            vertical: 12,
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  Widget soundPad(String name, int index) {
    final active = selectedPad == index;
    final checked = selectedSounds.contains(index);

    return InkWell(
      onTap: () {
        setState(() {
          selectedPad = index;
          if (page == 'SOURCE') {
            if (checked) {
              selectedSounds.remove(index);
            } else {
              selectedSounds.add(index);
            }
          }
        });
      },
      child: Container(
        alignment: Alignment.center,
        margin: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: checked
              ? const Color(0xFF168BC0)
              : padColor(index),
          border: Border.all(
            color: active ? gold : Colors.white24,
            width: active ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(5),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              checked ? blue : padColor(index),
              const Color(0xFF182330),
            ],
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '${index + 1 + ((pageNumber - 1) * 16)}',
              style: const TextStyle(
                color: gold,
                fontSize: 10,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              name,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget mainContent() {
    final items = currentSounds();

    if (page == 'SOURCE' || page == 'TARGET') {
      return Row(
        children: [
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(5),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: screen,
                border: Border.all(color: gold),
              ),
              child: Column(
                children: [
                  Text(
                    tr('السيت المصدر', 'Quell-Set', 'SOURCE SET'),
                    style: const TextStyle(
                      color: gold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      itemCount: programs.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        childAspectRatio: 2.4,
                      ),
                      itemBuilder: (_, i) =>
                          soundPad(programs[i], i),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(5),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: screen,
                border: Border.all(color: gold),
              ),
              child: Column(
                children: [
                  Text(
                    tr('السيت الهدف', 'Ziel-Set', 'TARGET SET'),
                    style: const TextStyle(
                      color: gold,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Expanded(
                    child: GridView.builder(
                      itemCount: targetSounds.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        childAspectRatio: 2.4,
                      ),
                      itemBuilder: (_, i) =>
                          soundPad(targetSounds[i], i),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: items.length,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 2.6,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
      ),
      itemBuilder: (_, i) => soundPad(items[i], i),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: language == 'ar'
          ? TextDirection.rtl
          : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: bg,
        body: SafeArea(
          child: Column(
            children: [
              Container(
                height: 53,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF3B4B5B),
                      Color(0xFF151D27),
                    ],
                  ),
                  border: Border(
                    bottom: BorderSide(color: gold),
                  ),
                ),
                child: Row(
                  children: [
                    const SizedBox(width: 12),
                    const Icon(
                      Icons.piano,
                      color: gold,
                      size: 28,
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'KRONOS MANAGER PRO',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'KRONOS / KRONOS X / KRONOS 2',
                      style: TextStyle(
                        color: Colors.white.withOpacity(.65),
                        fontSize: 10,
                      ),
                    ),
                    const SizedBox(width: 15),
                    DropdownButton<String>(
                      value: language,
                      dropdownColor: screen,
                      underline: const SizedBox(),
                      items: const [
                        DropdownMenuItem(
                          value: 'ar',
                          child: Text('العربية'),
                        ),
                        DropdownMenuItem(
                          value: 'de',
                          child: Text('Deutsch'),
                        ),
                        DropdownMenuItem(
                          value: 'en',
                          child: Text('English'),
                        ),
                      ],
                      onChanged: (v) {
                        if (v != null) {
                          setState(() => language = v);
                        }
                      },
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
              ),

              Container(
                height: 47,
                color: const Color(0xFF1A2532),
                child: Row(
                  children: pages.map((p) {
                    final active = page == p;
                    return Expanded(
                      child: InkWell(
                        onTap: () => changePage(p),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: active
                                ? const Color(0xFF31536B)
                                : Colors.transparent,
                            border: Border(
                              bottom: BorderSide(
                                color: active ? gold : Colors.transparent,
                                width: 3,
                              ),
                              right: const BorderSide(
                                color: Colors.white10,
                              ),
                            ),
                          ),
                          child: FittedBox(
                            child: Text(
                              p,
                              style: TextStyle(
                                color: active ? gold : Colors.white70,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),

              Container(
                height: 42,
                color: const Color(0xFF293747),
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Row(
                  children: [
                    Text(
                      page,
                      style: const TextStyle(
                        color: gold,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    metalButton(
                      'BANK ${bank + 1}',
                      () => setState(() => bank = (bank + 1) % 16),
                    ),
                    metalButton(
                      'PAGE -',
                      () => setState(() {
                        if (pageNumber > 1) pageNumber--;
                      }),
                    ),
                    metalButton(
                      'PAGE $pageNumber',
                      () {},
                      color: const Color(0xFF805F29),
                    ),
                    metalButton(
                      'PAGE +',
                      () => setState(() => pageNumber++),
                    ),
                  ],
                ),
              ),

              Expanded(child: mainContent()),

              Container(
                height: 48,
                color: const Color(0xFF121B26),
                child: Row(
                  children: [
                    const SizedBox(width: 8),
                    metalButton(
                      tr('فتح ملف', 'Datei öffnen', 'Open File'),
                      () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              tr(
                                'قارئ ملفات Kronos قيد التطوير',
                                'Kronos-Dateileser in Entwicklung',
                                'Kronos file reader is in development',
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                    metalButton(
                      tr('نسخ المحدد', 'Auswahl kopieren', 'Copy Selected'),
                      copySounds,
                      color: blue,
                    ),
                    metalButton(
                      tr('مسح الهدف', 'Ziel leeren', 'Clear Target'),
                      () => setState(() => targetSounds.clear()),
                    ),
                    const Spacer(),
                    Text(
                      tr(
                        'واجهة إدارة السيتات',
                        'Set-Verwaltung',
                        'SET MANAGER',
                      ),
                      style: const TextStyle(
                        color: Colors.white54,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
