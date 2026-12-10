
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const KronosApp());
}

const bg = Color(0xFF17191E);
const panel = Color(0xFF292B31);
const line = Color(0xFF62BFFF);
const cyan = Color(0xFF00BDF2);

class Sound {
  String name;
  String type;
  String bank;
  String number;
  String description;
  Color color;

  Sound(this.name, this.type, this.bank, this.number,
      this.description, this.color);

  Sound duplicate() => Sound(
    name, type, bank, number, description, color,
  );
}

class KronosApp extends StatelessWidget {
  const KronosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const KronosHome(),
    );
  }
}

class KronosHome extends StatefulWidget {
  const KronosHome({super.key});

  @override
  State<KronosHome> createState() => _KronosHomeState();
}

class _KronosHomeState extends State<KronosHome> {
  String language = 'ar';
  int slots = 16;
  int sourcePage = 1;
  int targetPage = 1;
  int selectedSource = 37;
  int selectedTarget = -1;

  final List<Color> colors = const [
    Color(0xFF50AFA0),
    Color(0xFFBD557C),
    Color(0xFF2584D9),
    Color(0xFF426DA8),
    Color(0xFFDB674D),
    Color(0xFF91B900),
    Color(0xFF087ED5),
    Color(0xFFB64E2E),
    Color(0xFF718C19),
  ];

  late final List<Sound> source = [
    Sound('SHNALU IZAT', 'CMB', 'I-F', '094', 'SHNALU IZAT', colors[0]),
    Sound('TG paX4', 'PRG', 'I-D', '055', 'TH TUNSII', colors[0]),
    Sound('Live Duzala', 'CMB', 'I-F', '022', 'DUZ PILAD', colors[1]),
    Sound('DUDELF', 'CMB', 'U-E', '089', 'DUDELF', colors[1]),
    Sound('Naji Blur', 'PRG', 'U-E', '068', 'FLUTEB82', colors[0]),
    Sound('TAMBOR:IZATALSHARQY', 'CMB', 'I-D', '053', 'TAMBOR', colors[0]),
    Sound('DUDEL', 'PRG', 'U-FF', '068', 'DUDEL', colors[1]),
    Sound('NEWW MIDWIZ', 'CMB', 'I-E', '059', 'NEWW REZA TT33', colors[1]),
    Sound('NURA UNISON', 'PRG', 'U-CC', '117', 'NURA UNISON', colors[2]),
    Sound('GITOR-MIRO', 'PRG', 'U-B', '030', 'FE-EXI', colors[2]),
    Sound('YAMHA SAXEPHON', 'PRG', 'U-GG', '123', 'YAMHA SAXEPHON', colors[2]),
    Sound('KORD ARABI', 'CMB', 'U-F', '116', 'GETAR', colors[2]),
    Sound('G HHHH', 'CMB', 'I-A', '111', 'OrhiMF MS20EXi', colors[3]),
    Sound('Distroo MIRANI', 'CMB', 'I-A', '123', 'Distroo Mon + FE-EXI', colors[2]),
    Sound('Abdul wahid', 'PRG', 'I-C', '010', 'NURA 64 STRINGPWM', colors[2]),
    Sound('BRASS', 'CMB', 'U-C', '000', 'BRASS', colors[2]),
  ];

  final List<Sound> target = [];

  String tr(String ar, String de, String en) {
    if (language == 'de') return de;
    if (language == 'en') return en;
    return ar;
  }

  Widget button(String text, VoidCallback action,
      {Color color = const Color(0xFF263F5C)}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: OutlinedButton(
        onPressed: action,
        style: OutlinedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          side: const BorderSide(color: Color(0xFF6D9CC2)),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          minimumSize: const Size(0, 27),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        child: Text(text, style: const TextStyle(fontSize: 10)),
      ),
    );
  }

  Widget topBar() {
    return Container(
      height: 34,
      color: const Color(0xFF202C3A),
      child: Row(
        children: [
          const SizedBox(width: 8),
          const Icon(Icons.piano, color: cyan, size: 20),
          const SizedBox(width: 7),
          const Text(
            'Kronos Manager Pro',
            style: TextStyle(
              color: cyan,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          const Text(
            'KRONOS • KRONOS X • KRONOS 2',
            style: TextStyle(fontSize: 9, color: Colors.white70),
          ),
          const SizedBox(width: 8),
          DropdownButton<String>(
            value: language,
            dropdownColor: panel,
            underline: const SizedBox(),
            style: const TextStyle(fontSize: 10, color: Colors.white),
            items: const [
              DropdownMenuItem(value: 'ar', child: Text('عربي')),
              DropdownMenuItem(value: 'en', child: Text('English')),
              DropdownMenuItem(value: 'de', child: Text('Deutsch')),
            ],
            onChanged: (v) {
              if (v != null) setState(() => language = v);
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  Widget toolbar() {
    final labels = [
      tr('فتح المصدر', 'Quelle öffnen', 'Open Source'),
      tr('فتح الهدف', 'Ziel öffnen', 'Open Target'),
      tr('سيت جديد فارغ', 'Neues Set', 'New Empty Set'),
      'PCG',
      tr('خريطة كومبي', 'Combi Map', 'Combi Map'),
      tr('العينات', 'Samples', 'Samples'),
    ];

    return Container(
      height: 32,
      color: const Color(0xFF102B48),
      child: Row(
        children: [
          for (final label in labels)
            button(label, () {
              if (label == 'PCG') {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('PCG reader is not connected yet'),
                  ),
                );
              }
            }),
          const Spacer(),
          button('16 Slots', () => setState(() => slots = 16),
              color: slots == 16 ? const Color(0xFF806D37) : panel),
          button('8 Slots', () => setState(() => slots = 8),
              color: slots == 8 ? const Color(0xFF806D37) : panel),
          button('4 Slots', () => setState(() => slots = 4),
              color: slots == 4 ? const Color(0xFF806D37) : panel),
          const SizedBox(width: 5),
        ],
      ),
    );
  }

  Widget soundCard(Sound sound, int index, bool isSource) {
    final selected = isSource
        ? selectedSource == index
        : selectedTarget == index;

    return InkWell(
      onTap: () {
        setState(() {
          if (isSource) {
            selectedSource = index;
          } else {
            selectedTarget = index;
          }
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
        decoration: BoxDecoration(
          color: sound.color,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
            color: selected ? Colors.white : Colors.black54,
            width: selected ? 2 : 1,
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          alignment: Alignment.centerLeft,
          child: SizedBox(
            width: 190,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${index + 32}',
                  style: const TextStyle(fontSize: 9, color: Colors.white),
                ),
                Text(
                  sound.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                Text(
                  '${sound.type} ${sound.bank} ${sound.number}',
                  style: const TextStyle(fontSize: 9, color: Colors.white),
                ),
                Text(
                  sound.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 9, color: Colors.white),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget selectedStrip(List<Sound> items, int selected, bool isSource) {
    final sound = selected >= 0 && selected < items.length
        ? items[selected]
        : null;

    return Container(
      height: 24,
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
      padding: const EdgeInsets.symmetric(horizontal: 6),
      alignment: Alignment.centerLeft,
      color: const Color(0xFFE0E45A),
      child: Text(
        sound == null
            ? tr('اختر صوتاً من القائمة', 'Sound auswählen', 'Select a sound')
            : '${selected + 32}  ${sound.name} / ${sound.type} ${sound.bank} ${sound.number}  ${sound.description}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
          color: Color(0xFF222222),
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget soundPanel({
    required String title,
    required List<Sound> items,
    required bool isSource,
  }) {
    final selected = isSource ? selectedSource : selectedTarget;
    final page = isSource ? sourcePage : targetPage;
    final count = slots;
    final visible = items.take(count).toList();

    return Expanded(
      child: Container(
        margin: const EdgeInsets.fromLTRB(5, 3, 5, 3),
        decoration: BoxDecoration(
          color: panel,
          border: Border.all(color: line, width: 1),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Column(
          children: [
            SizedBox(
              height: 23,
              child: Row(
                children: [
                  const SizedBox(width: 6),
                  const Icon(Icons.play_arrow, size: 15, color: line),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    isSource
                        ? tr('المصدر', 'Quelle', 'SOURCE')
                        : tr('الهدف', 'Ziel', 'TARGET'),
                    style: const TextStyle(color: line, fontSize: 10),
                  ),
                  const SizedBox(width: 8),
                ],
              ),
            ),
            selectedStrip(items, selected, isSource),
            Expanded(
              child: GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.all(4),
                itemCount: count,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  crossAxisSpacing: 4,
                  mainAxisSpacing: 4,
                  childAspectRatio: count == 16 ? 2.5 : 3.5,
                ),
                itemBuilder: (context, index) {
                  if (index >= visible.length) {
                    return Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF303238),
                        border: Border.all(color: Colors.white12),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }
                  return soundCard(visible[index], index, isSource);
                },
              ),
            ),
            SizedBox(
              height: 27,
              child: Row(
                children: [
                  button('◀', () {
                    setState(() {
                      if (isSource && sourcePage > 1) sourcePage--;
                      if (!isSource && targetPage > 1) targetPage--;
                    });
                  }),
                  Text(
                    '${(page - 1) * 16}-${(page * 16) - 1}',
                    style: const TextStyle(fontSize: 9, color: Colors.white),
                  ),
                  const Spacer(),
                  Text(
                    '${tr('صفحة', 'Seite', 'Page')} $page / 1024',
                    style: const TextStyle(fontSize: 9, color: Colors.white70),
                  ),
                  const Spacer(),
                  button('▶', () {
                    setState(() {
                      if (isSource && sourcePage < 1024) sourcePage++;
                      if (!isSource && targetPage < 1024) targetPage++;
                    });
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void copySelected() {
    if (selectedSource < 0 || selectedSource >= source.length) return;
    setState(() {
      target.add(source[selectedSource].duplicate());
      selectedTarget = target.length - 1;
    });
  }

  Widget bottomBar() {
    return Container(
      height: 34,
      color: const Color(0xFF101A27),
      child: Row(
        children: [
          button(tr('تشغيل', 'Play', 'Play'), () {}, color: cyan),
          button(tr('تحرير', 'Bearbeiten', 'Edit'), () {}),
          button(tr('نسخ إلى الهدف ↓', 'Zum Ziel kopieren ↓', 'Copy to Target ↓'),
              copySelected, color: const Color(0xFF087FC5)),
          button(tr('حذف من الهدف', 'Aus Ziel löschen', 'Delete Target'), () {
            if (selectedTarget >= 0 && selectedTarget < target.length) {
              setState(() {
                target.removeAt(selectedTarget);
                selectedTarget = -1;
              });
            }
          }),
          const Spacer(),
          Text(
            'PCG: 1  •  KSC: 2  •  KMP: 86  •  KSF: 1572',
            style: const TextStyle(fontSize: 9, color: Colors.white70),
          ),
          const SizedBox(width: 8),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            topBar(),
            toolbar(),
            soundPanel(
              title: 'Set List P0: Play  •  SOURCE',
              items: source,
              isSource: true,
            ),
            soundPanel(
              title: 'Set List P0: Play  •  TARGET',
              items: target,
              isSource: false,
            ),
            bottomBar(),
          ],
        ),
      ),
    );
  }
}
