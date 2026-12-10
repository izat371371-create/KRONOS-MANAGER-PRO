
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const KronosApp());
}

class KronosApp extends StatelessWidget {
  const KronosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF090E16),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF2196D2),
          surface: Color(0xFF172333),
        ),
      ),
      home: const ManagerScreen(),
    );
  }
}

class ManagerScreen extends StatefulWidget {
  const ManagerScreen({super.key});

  @override
  State<ManagerScreen> createState() => _ManagerScreenState();
}

class _ManagerScreenState extends State<ManagerScreen> {
  String language = 'ar';
  String mode = 'program';

  final List<String> sourceSounds = [
    'Concert Grand',
    'Warm Strings',
    'Kaman Ensemble',
    'Vintage EP',
    'Lead Synth',
    'Zurna Layer',
    'Violin',
    'Kanun Pro',
    'Accordion',
    'Oriental Piano',
    'Arabic Strings',
    'Classic Piano',
  ];

  final List<String> targetSounds = [];
  final Set<String> selected = {};

  final Map<String, Map<String, String>> translations = {
    'ar': {
      'title': 'KRONOS MANAGER PRO',
      'source': 'السيت المصدر',
      'target': 'السيت الجديد',
      'open': 'فتح ملف',
      'copy': 'نسخ المحدد',
      'clear': 'مسح الهدف',
      'export': 'تصدير',
      'program': 'برامج',
      'combi': 'كومبي',
      'seq': 'تسلسل',
      'settings': 'الإعدادات',
      'empty': 'اختر أصواتاً من المصدر',
      'note': 'نسخة تجريبية: قراءة ملفات Kronos الحقيقية قيد التطوير',
      'copied': 'تمت إضافة الأصوات المحددة',
    },
    'en': {
      'title': 'KRONOS MANAGER PRO',
      'source': 'SOURCE SET',
      'target': 'NEW SET',
      'open': 'OPEN FILE',
      'copy': 'COPY SELECTED',
      'clear': 'CLEAR TARGET',
      'export': 'EXPORT',
      'program': 'PROGRAM',
      'combi': 'COMBI',
      'seq': 'SEQUENCE',
      'settings': 'SETTINGS',
      'empty': 'Select sounds from source',
      'note': 'Demo version: real Kronos file reading is in development',
      'copied': 'Selected sounds added',
    },
    'de': {
      'title': 'KRONOS MANAGER PRO',
      'source': 'QUELL-SET',
      'target': 'NEUES SET',
      'open': 'DATEI ÖFFNEN',
      'copy': 'AUSWAHL KOPIEREN',
      'clear': 'ZIEL LEEREN',
      'export': 'EXPORTIEREN',
      'program': 'PROGRAMME',
      'combi': 'COMBI',
      'seq': 'SEQUENZ',
      'settings': 'EINSTELLUNGEN',
      'empty': 'Sounds aus der Quelle auswählen',
      'note': 'Demo-Version: Kronos-Dateilesen in Entwicklung',
      'copied': 'Ausgewählte Sounds hinzugefügt',
    },
  };

  String tr(String key) =>
      translations[language]?[key] ?? key;

  final List<Color> padColors = const [
    Color(0xFF176B87),
    Color(0xFF75428C),
    Color(0xFF9B552E),
    Color(0xFF386C54),
    Color(0xFF385A91),
    Color(0xFF8A414B),
  ];

  void copySelected() {
    if (selected.isEmpty) return;

    setState(() {
      for (final sound in selected) {
        if (!targetSounds.contains(sound)) {
          targetSounds.add(sound);
        }
      }
      selected.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(tr('copied'))),
    );
  }

  Widget topButton(
    String label,
    IconData icon,
    VoidCallback action,
  ) {
    return ElevatedButton.icon(
      onPressed: action,
      icon: Icon(icon, size: 17),
      label: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF174E75),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 12,
        ),
      ),
    );
  }

  Widget soundGrid({
    required List<String> sounds,
    required bool isSource,
  }) {
    if (sounds.isEmpty) {
      return Center(
        child: Text(
          tr('empty'),
          style: const TextStyle(color: Colors.white54),
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(10),
      itemCount: sounds.length,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 2.4,
      ),
      itemBuilder: (context, index) {
        final sound = sounds[index];
        final active = selected.contains(sound);

        return InkWell(
          onTap: isSource
              ? () {
                  setState(() {
                    if (active) {
                      selected.remove(sound);
                    } else {
                      selected.add(sound);
                    }
                  });
                }
              : null,
          borderRadius: BorderRadius.circular(8),
          child: Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: active
                  ? const Color(0xFF168AC4)
                  : padColors[index % padColors.length],
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: active
                    ? Colors.white
                    : Colors.white24,
                width: active ? 2 : 1,
              ),
            ),
            child: Text(
              sound,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget panel({
    required String title,
    required List<String> sounds,
    required bool isSource,
  }) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          color: const Color(0xFF121D2A),
          border: Border.all(color: const Color(0xFF344D65)),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                color: Color(0xFF20364D),
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(9),
                ),
              ),
              child: Text(
                '$title  (${sounds.length})',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            Expanded(
              child: soundGrid(
                sounds: sounds,
                isSource: isSource,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final rtl = language == 'ar';

    return Directionality(
      textDirection:
          rtl ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color(0xFF101A27),
          title: Text(
            tr('title'),
            style: const TextStyle(
              color: Color(0xFF55B9F0),
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            PopupMenuButton<String>(
              icon: const Icon(Icons.language),
              tooltip: tr('settings'),
              onSelected: (value) {
                setState(() => language = value);
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: 'ar',
                  child: Text('🇸🇦 العربية'),
                ),
                PopupMenuItem(
                  value: 'de',
                  child: Text('🇩🇪 Deutsch'),
                ),
                PopupMenuItem(
                  value: 'en',
                  child: Text('🇬🇧 English'),
                ),
              ],
            ),
            const SizedBox(width: 12),
          ],
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 6,
                children: [
                  ChoiceChip(
                    label: Text(tr('program')),
                    selected: mode == 'program',
                    onSelected: (_) =>
                        setState(() => mode = 'program'),
                  ),
                  ChoiceChip(
                    label: Text(tr('combi')),
                    selected: mode == 'combi',
                    onSelected: (_) =>
                        setState(() => mode = 'combi'),
                  ),
                  ChoiceChip(
                    label: Text(tr('seq')),
                    selected: mode == 'seq',
                    onSelected: (_) =>
                        setState(() => mode = 'seq'),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Row(
                children: [
                  panel(
                    title: tr('source'),
                    sounds: sourceSounds,
                    isSource: true,
                  ),
                  panel(
                    title: tr('target'),
                    sounds: targetSounds,
                    isSource: false,
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 6,
                children: [
                  topButton(
                    tr('open'),
                    Icons.folder_open,
                    () {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            'File import is not implemented yet',
                          ),
                        ),
                      );
                    },
                  ),
                  topButton(
                    tr('copy'),
                    Icons.copy,
                    copySelected,
                  ),
                  topButton(
                    tr('clear'),
                    Icons.delete_outline,
                    () {
                      setState(() => targetSounds.clear());
                    },
                  ),
                  topButton(
                    tr('export'),
                    Icons.save_alt,
                    () {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Export is not implemented yet',
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(7),
              color: const Color(0xFF101A27),
              child: Text(
                tr('note'),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
