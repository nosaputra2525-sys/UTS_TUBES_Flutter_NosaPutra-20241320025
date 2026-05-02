import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyPorto',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF5C6BC0),
          foregroundColor: Colors.white,
          elevation: 2,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        scaffoldBackgroundColor: Colors.white,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey[300],
            foregroundColor: Colors.black87,
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
      home: const DashboardPage(),
    );
  }
}

// =============================================
// HALAMAN 1: DASHBOARD
// =============================================
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final Set<int> _clickedIndex = {};

  final List<Map<String, dynamic>> _menu = [
    {'title': 'Counter', 'page': const CounterPage()},
    {'title': 'Widget Bertingkat', 'page': const WidgetBertingkatPage()},
    {'title': 'User Input Example', 'page': const UserInputPage()},
    {'title': 'Dynamic List Example', 'page': const DynamicListPage()},
    {'title': 'Navigasi Sederhana', 'page': const NavigasiPage()},
    {'title': 'Grid View', 'page': const GridViewPage()},
    {'title': 'Tentang Saya', 'page': const TentangSayaPage()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MyPorto')),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Space atas seperti mockup
            const SizedBox(height: 60),
            const Text(
              'Cek hasil karyaku disini:',
              style: TextStyle(fontSize: 15, color: Colors.black87),
            ),
            const SizedBox(height: 16),
            // Tombol-tombol menu
            Expanded(
              child: ListView.builder(
                itemCount: _menu.length,
                itemBuilder: (context, index) {
                  final bool isClicked = _clickedIndex.contains(index);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isClicked
                              ? Colors.blue
                              : Colors.grey[300],
                          foregroundColor: isClicked
                              ? Colors.white
                              : Colors.black87,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        onPressed: () {
                          setState(() {
                            _clickedIndex.add(index);
                          });
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => _menu[index]['page'],
                            ),
                          );
                        },
                        child: Text(
                          _menu[index]['title'],
                          style: const TextStyle(fontSize: 15),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================
// HALAMAN 2: COUNTER
// =============================================
class CounterPage extends StatefulWidget {
  const CounterPage({super.key});

  @override
  State<CounterPage> createState() => _CounterPageState();
}

class _CounterPageState extends State<CounterPage> {
  int _counter = 0;

  void _increment() {
    setState(() => _counter++);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter')),
      body: Center(
        child: Text(
          '$_counter',
          style: const TextStyle(fontSize: 64, fontWeight: FontWeight.bold),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _increment,
        backgroundColor: const Color(0xFF5C6BC0),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}

// =============================================
// HALAMAN 3: WIDGET BERTINGKAT
// =============================================
class WidgetBertingkatPage extends StatelessWidget {
  const WidgetBertingkatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Widget Bertingkat')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.blue[100],
              child: Column(
                children: const [
                  Icon(Icons.star, size: 50),
                  SizedBox(height: 10),
                  Text('Ini contoh widget bertingkat'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// =============================================
// HALAMAN 4: USER INPUT EXAMPLE
// =============================================
class UserInputPage extends StatefulWidget {
  const UserInputPage({super.key});

  @override
  State<UserInputPage> createState() => _UserInputPageState();
}

class _UserInputPageState extends State<UserInputPage> {
  String _inputText = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Input Example')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              onChanged: (value) {
                setState(() {
                  _inputText = value;
                });
              },
              decoration: const InputDecoration(
                labelText: 'Enter some text',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            Text('You entered: $_inputText'),
          ],
        ),
      ),
    );
  }
}

// =============================================
// HALAMAN 5: DYNAMIC LIST EXAMPLE
// =============================================
class DynamicListPage extends StatefulWidget {
  const DynamicListPage({super.key});

  @override
  State<DynamicListPage> createState() => _DynamicListPageState();
}

class _DynamicListPageState extends State<DynamicListPage> {
  final List<String> _items = [];
  final TextEditingController _controller = TextEditingController();

  void _addItem() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        _items.add(_controller.text);
        _controller.clear();
      });
    }
  }

  void _deleteItem(int index) {
    setState(() {
      _items.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dynamic List Example')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Tambah item',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5C6BC0),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: _addItem,
                  child: const Text('Add'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _items.length,
              itemBuilder: (_, index) {
                return ListTile(
                  title: Text(_items[index]),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () => _deleteItem(index),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// =============================================
// HALAMAN 6: NAVIGASI SEDERHANA
// =============================================
class NavigasiPage extends StatelessWidget {
  const NavigasiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Navigasi Sederhana')),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF5C6BC0),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HalamanKeduaPage()),
            );
          },
          child: const Text('Pergi ke Halaman Kedua'),
        ),
      ),
    );
  }
}

class HalamanKeduaPage extends StatelessWidget {
  const HalamanKeduaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Kedua')),
      body: Center(
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF5C6BC0),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          onPressed: () => Navigator.pop(context),
          child: const Text('Kembali'),
        ),
      ),
    );
  }
}

// =============================================
// HALAMAN 7: GRID VIEW
// =============================================
class GridViewPage extends StatelessWidget {
  const GridViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> items = [
      'Pantai',
      'Gunung',
      'Budaya',
      'Kuliner',
      'Belanja',
      'Wisata',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Grid View')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: items.map((item) {
            return Card(
              color: Colors.blue[100],
              child: Center(
                child: Text(
                  item,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// =============================================
// HALAMAN 8: TENTANG SAYA (BIOGRAFI PORTOFOLIO)
// =============================================
class TentangSayaPage extends StatelessWidget {
  const TentangSayaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tentang Saya')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // FOTO PROFIL
            ClipOval(
              child: Image.asset(
                'asset/bem.jpeg',
                width: 110,
                height: 110,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 16),

            // NAMA
            const Text(
              'Nosa Putra',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            const Text(
              'Mahasiswa Sistem Informasi',
              style: TextStyle(color: Colors.black54),
            ),

            const SizedBox(height: 20),

            // BIODATA SINGKAT
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 2,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    BiodataItem(label: 'NPM', value: '20241320025'),
                    Divider(),
                    BiodataItem(label: 'TTL', value: '25 September 2005'),
                    Divider(),
                    BiodataItem(label: 'Domisili', value: 'Cibangkonglor'),
                    Divider(),
                    BiodataItem(label: 'Hobi', value: 'Membaca, Musik, Touring, Editing'),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // JUDUL BIOGRAFI
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Biografi',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 10),

            // ISI BIOGRAFI
            const Text(
              "Saya adalah seorang laki-laki yang lahir pada 25 September 2005 dan saat ini berusia 20 tahun. Saya memiliki minat dalam berbagai aktivitas seperti membaca, mendengarkan musik, touring, dan editing, yang membantu saya mengembangkan kreativitas serta wawasan.\n\n"
              "Saya berdomisili di Griya Cileungsi 5 dan saat ini tinggal di Cibangkonglor. Dalam perjalanan pendidikan, saya menempuh pendidikan dasar di SDN Cibereum, melanjutkan ke SMP Sejahtera 02 Cileungsi, dan kemudian bersekolah di SMK Bina Mandiri Multimedia dengan jurusan Rekayasa Perangkat Lunak.\n\n"
              "Saat ini, saya melanjutkan pendidikan di Universitas Kebangsaan Republik Indonesia pada program studi Sistem Informasi. Saya memiliki minat dan fokus pada bidang teknologi informasi, khususnya dalam pengembangan sistem dan desain antarmuka. Dalam proses pembelajaran, saya terbiasa mengerjakan berbagai proyek yang berkaitan dengan sistem informasi, baik dari sisi perancangan maupun implementasi, sehingga membentuk pemahaman yang terstruktur dan aplikatif.\n\n"
              "Selain aktif dalam kegiatan akademik, saya juga terlibat dalam organisasi kemahasiswaan sebagai bagian dari Departemen Media dan Komunikasi Informasi (Medkominfo) di HMSI dan BEM. Keterlibatan ini mengasah kemampuan saya dalam komunikasi digital, pengelolaan media, serta pengembangan konten kreatif yang informatif dan menarik.\n\n"
              "Saya juga memiliki pengalaman kerja sebagai teknisi instalasi CCTV, yang memberikan saya wawasan praktis terkait sistem perangkat keras dan implementasi di lapangan. Pengalaman tersebut melengkapi kemampuan saya tidak hanya dari sisi konseptual, tetapi juga teknis.\n\n"
              "Saya merupakan pribadi yang adaptif, mampu bekerja secara mandiri maupun dalam tim, serta memiliki ketertarikan dalam menciptakan solusi yang tidak hanya fungsional tetapi juga memiliki nilai estetika. Dengan semangat untuk terus belajar dan berkembang, saya berkomitmen untuk meningkatkan kompetensi di bidang teknologi informasi dan komunikasi digital.",
              textAlign: TextAlign.justify,
              style: TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// WIDGET BIODATA ITEM
class BiodataItem extends StatelessWidget {
  final String label;
  final String value;

  const BiodataItem({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(color: Colors.black54)),
        Flexible(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}