import 'package:flutter/material.dart';
import '../widgets/emotion_button.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, String>> emotions = [
    {'emoji': '😊', 'label': 'Senang'},
    {'emoji': '😢', 'label': 'Sedih'},
    {'emoji': '😠', 'label': 'Marah'},
    {'emoji': '😨', 'label': 'Takut'},
    {'emoji': '😴', 'label': 'Lelah'},
    {'emoji': '😌', 'label': 'Tenang'},
  ];

  List<bool> isEmotionSelected = List.generate(6, (index) => false);
  TextEditingController storyController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header dengan waktu
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Home',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '12:23',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              
              // Salam
              Center(
                child: Column(
                  children: [
                    Text(
                      '👋 Hallo Sahabatku',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              
              // Pertanyaan
              Center(
                child: Text(
                  'Bagaimana Perasaan kamu hari ini',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 20),
              
              // Grid emosi
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: emotions.length,
                  itemBuilder: (context, index) {
                    return EmotionButton(
                      emotion: emotions[index]['label']!,
                      emoji: emotions[index]['emoji']!,
                      isSelected: isEmotionSelected[index],
                      onPressed: () {
                        setState(() {
                          isEmotionSelected[index] = !isEmotionSelected[index];
                        });
                      },
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              
              // Kotak Mau Bercerita
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey[50],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey[300]!),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Mau bercerita',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey[700],
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: storyController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: 'Tulis ceritamu di sini...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.grey[300]!),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide(color: Colors.blue),
                        ),
                        contentPadding: EdgeInsets.all(12),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              
              // Tombol Simpan
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    _saveData(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: Text(
                    'Simpan',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _saveData(BuildContext context) {
    // Cek emosi yang dipilih
    List<String> selectedEmotions = [];
    for (int i = 0; i < emotions.length; i++) {
      if (isEmotionSelected[i]) {
        selectedEmotions.add(emotions[i]['label']!);
      }
    }

    String story = storyController.text.trim();
    
    // Tampilkan hasil
    String message = '';
    if (selectedEmotions.isEmpty && story.isEmpty) {
      message = 'Tidak ada data yang disimpan.';
    } else {
      if (selectedEmotions.isNotEmpty) {
        message = 'Emosi: ${selectedEmotions.join(', ')}';
      }
      if (story.isNotEmpty) {
        message += '${message.isNotEmpty ? '\n' : ''}Cerita: $story';
      }
      message += '\n\nData berhasil disimpan!';
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: Duration(seconds: 3),
        backgroundColor: Colors.green,
      ),
    );

    // Reset form (opsional)
    // setState(() {
    //   isEmotionSelected = List.generate(6, (index) => false);
    //   storyController.clear();
    // });
  }

  @override
  void dispose() {
    storyController.dispose();
    super.dispose();
  }
}