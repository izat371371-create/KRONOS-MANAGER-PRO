
import 'package:flutter/material.dart';
import 'package:file_picker/file_picker.dart';

void main() {
  runApp(const KronosManagerPro());
}

const Color bg = Color(0xFF101722);
const Color panel = Color(0xFF1B2939);
const Color blue = Color(0xFF16B9F2);
const Color orange = Color(0xFFFF914D);

class Sound {
  String name;
  String category;
  Color color;

  Sound(this.name, this.category, this.color);
}

class KronosManagerPro extends StatelessWidget {
  const KronosManagerPro({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KRONOS MANAGER PRO',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: blue,
          surface: panel,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Sound> source = [
    Sound('KAMAN 222222', 'COMBI', Colors.blue),
    Sound('Guitar Solo', 'PROGRAM', orange),
    Sound('SALEAS GREEK', 'PROGRAM', Colors.cyan),
    Sound('KLINTON KLARNET', 'PROGRAM', Colors.teal),
    Sound('STRINGS LIVE', 'COMBI', Colors.blue),
    Sound('KLARRR', 'COMBI', Colors.lightBlue),
    Sound('KAWAL', 'PROGRAM', orange),
    Sound('POLAT AKARCAY', 'PROGRAM', Colors.cyan),
  ];

  final List<Sound> target = [];

  final Set<int> selectedSource = {};
  final Set<int> selectedTarget = {};

  String sourceName = 'SOURCE SET';
  String targetName = 'NEW SET';
  String fileName = '';

  Future<void> openSet() async {
    final result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.any,
    );

    if (result != null) {
      setState(() {
        fileName = result.files.single.name;
        sourceName = fileName;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Selected: $fileName')),
        );
      }
    }
  }

  void createNewSet() {
    setState(() {
      target.clear();
      selectedTarget.clear();
      targetName = 'NEW SET';
    });
  }

  void mergeSounds() {
    if (selectedSource.isEmpty) return;

    setState(() {
      for (final index in selectedSource.toList()) {
        if (index < source.length &&
            target.length < 128) {
          final sound = source[index];
          target.add(
            Sound(sound.name, sound.category, sound.color),
          );
        }
      }
      selectedSource.clear();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Sounds added to target set')),
    );
  }

  void renameSound(bool isSource, int index) {
    final list = isSource ? source : target;
    final controller = TextEditingController(
      text: list[index].name,
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: panel,
        title: const Text('Rename Sound'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Sound name',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                list[index].name = controller.text.trim();
              });
              Navigator.pop(context);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  void deleteSound(bool isSource, int index) {
    setState(() {
      if (isSource) {
        source.removeAt(index);
        selectedSource.clear();
      } else {
        target.removeAt(index);
        selectedTarget.clear();
      }
    });
  }

  void changeColor(bool isSource, int index) {
    final list = isSource ? source : target;
    const colors = [
      Colors.blue,
      Colors.cyan,
      Colors.orange,
      Colors.purple,
      Colors.green,
      Colors.red,
      Colors.teal,
    ];

    setState(() {
      final current = colors.indexWhere(
  (c) => c.value == list[index].color.value,
);
      list[index].color =
          colors[(current + 1) % colors.length];
    });
  }

  Widget soundGrid(bool isSource) {
    final sounds = isSource ? source : target;
    final selected = isSource ? selectedSource : selectedTarget;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 16,
      gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: 7,
        mainAxisSpacing: 7,
        childAspectRatio: 1.15,
      ),
      itemBuilder: (context, index) {
        final hasSound = index < sounds.length;
        final isSelected = selected.contains(index);

        return GestureDetector(
          onTap: () {
            if (!hasSound) return;
            setState(() {
              if (isSelected) {
                selected.remove(index);
              } else {
                selected.add(index);
              }
            });
          },
          onLongPress: () {
            if (!hasSound) return;
            showSoundOptions(isSource, index);
          },
          child: Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: hasSound
                  ? sounds[index].color.withOpacity(0.24)
                  : const Color(0xFF263342),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected
                    ? Colors.white
                    : hasSound
                        ? sounds[index].color
                        : Colors.white12,
                width: isSelected ? 2.5 : 1,
              ),
            ),
            child: hasSound
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$index',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Expanded(
                        child: Text(
                          sounds[index].name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                      Text(
                        sounds[index].category,
                        maxLines: 1,
                        style: const TextStyle(
                          fontSize: 9,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  )
                : Center(
                    child: Text(
                      '$index\nEmpty',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white30,
                        fontSize: 11,
                      ),
                    ),
                  ),
          ),
        );
      },
    );
  }

  void showSoundOptions(bool isSource, int index) {
    showModalBottomSheet(
      context: context,
      backgroundColor: panel,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.edit),
              title: const Text('Rename Sound'),
              onTap: () {
                Navigator.pop(context);
                renameSound(isSource, index);
              },
            ),
            ListTile(
              leading: const Icon(Icons.palette),
              title: const Text('Change Color'),
              onTap: () {
                Navigator.pop(context);
                changeColor(isSource, index);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete),
              title: const Text('Delete Sound'),
              onTap: () {
                Navigator.pop(context);
                deleteSound(isSource, index);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget setPanel(String title, bool isSource) {
    final sounds = isSource ? source : target;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.music_note, color: blue),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(
                '${sounds.length}/128',
                style: const TextStyle(color: blue),
              ),
            ],
          ),
          const Divider(color: Colors.white24),
          soundGrid(isSource),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF101722),
        title: const Text(
          'KRONOS MANAGER PRO',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        leading: const Icon(Icons.piano, color: blue),
        actions: [
          IconButton(
            onPressed: createNewSet,
            icon: const Icon(Icons.add_box_outlined),
            tooltip: 'New Set',
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: openSet,
                      icon: const Icon(Icons.folder_open),
                      label: const Text('Open Set'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: createNewSet,
                      icon: const Icon(Icons.create_new_folder),
                      label: const Text('New Set'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                fileName.isEmpty
                    ? 'No file selected'
                    : 'File: $fileName',
                style: const TextStyle(color: Colors.white60),
              ),
              const SizedBox(height: 16),

              setPanel(sourceName, true),

              const SizedBox(height: 12),

              Center(
                child: ElevatedButton.icon(
                  onPressed: mergeSounds,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF087CB5),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 13,
                    ),
                  ),
                  icon: const Icon(Icons.keyboard_double_arrow_down),
                  label: const Text(
                    'MERGE SELECTED SOUNDS',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 12),

              setPanel(targetName, false),

              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        setState(() {
                          selectedSource.clear();
                          selectedTarget.clear();
                        });
                      },
                      icon: const Icon(Icons.deselect),
                      label: const Text('Clear Selection'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: createNewSet,
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset Target'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  'KRONOS MANAGER PRO  •  IZAT ALSHARQY',
                  style: TextStyle(
                    color: Colors.white38,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
