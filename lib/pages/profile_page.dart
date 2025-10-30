import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../widgets/profile_field.dart';
import './edit_profile_page.dart';

class ProfilePage extends StatefulWidget {
  @override
  _ProfilePageState createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  User user = User(
    name: 'Dzaki Mutammadien I',
    gender: 'Laki-laki',
    age: 10,
  );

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
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '# Biodata Diriku',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.settings, size: 28),
                    onPressed: () {
                      _showSettingsDialog(context);
                    },
                  ),
                ],
              ),
              SizedBox(height: 30),
              
              // Form biodata yang bisa diedit
              ProfileField(
                label: 'Nama Lengkap',
                value: user.name,
                isEditable: true,
                onEditPressed: () => _navigateToEditPage(
                  context, 
                  'Nama Lengkap', 
                  user.name,
                  (newValue) => setState(() {
                    user = User(
                      name: newValue,
                      gender: user.gender,
                      age: user.age,
                    );
                  })
                ),
              ),
              SizedBox(height: 20),
              
              ProfileField(
                label: 'Jenis Kelamin',
                value: user.gender,
                isEditable: true,
                onEditPressed: () => _navigateToEditPage(
                  context, 
                  'Jenis Kelamin', 
                  user.gender,
                  (newValue) => setState(() {
                    user = User(
                      name: user.name,
                      gender: newValue,
                      age: user.age,
                    );
                  })
                ),
              ),
              SizedBox(height: 20),
              
              ProfileField(
                label: 'Umur',
                value: '${user.age} tahun',
                isEditable: true,
                onEditPressed: () => _navigateToEditPage(
                  context, 
                  'Umur', 
                  '${user.age} tahun',
                  (newValue) {
                    final age = int.tryParse(newValue.replaceAll(' tahun', ''));
                    if (age != null) {
                      setState(() {
                        user = User(
                          name: user.name,
                          gender: user.gender,
                          age: age,
                        );
                      });
                    }
                  }
                ),
              ),
              SizedBox(height: 40),
              
              // Additional info
              Center(
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.blue[50],
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Selamat belajar dan bermain! 🎉',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: Colors.blue[800],
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'Kamu bisa mengubah data dirimu kapan saja',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue[600],
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              
              // Reset profile button
              Center(
                child: OutlinedButton(
                  onPressed: () => _showResetConfirmation(context),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    side: BorderSide(color: Colors.red),
                  ),
                  child: Text('Reset ke Data Awal'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateToEditPage(BuildContext context, String field, String currentValue, Function(String) onSave) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfilePage(
          field: field,
          currentValue: currentValue,
          onSave: onSave,
        ),
      ),
    );
  }

  void _showSettingsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Pengaturan'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Fitur pengaturan lengkap akan segera tersedia!'),
            SizedBox(height: 10),
            Text(
              'Untuk sekarang, kamu bisa:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text('• Edit profil dengan klik ikon pensil'),
            Text('• Reset data ke awal'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Mengerti'),
          ),
        ],
      ),
    );
  }

  void _showResetConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Reset Data?'),
        content: Text('Data profil akan dikembalikan ke data awal. Apakah kamu yakin?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                user = User(
                  name: 'Dzaki Mutammadien I',
                  gender: 'Laki-laki',
                  age: 10,
                );
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Profil berhasil direset!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: Text('Reset'),
          ),
        ],
      ),
    );
  }
}