import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  final String field;
  final String currentValue;
  final Function(String) onSave;

  const EditProfilePage({
    Key? key,
    required this.field,
    required this.currentValue,
    required this.onSave,
  }) : super(key: key);

  @override
  _EditProfilePageState createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late TextEditingController _controller;
  String? _selectedGender;
  int? _selectedAge;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.currentValue);
    
    // Pre-fill values for gender and age
    if (widget.field == 'Jenis Kelamin') {
      _selectedGender = widget.currentValue;
    } else if (widget.field == 'Umur') {
      _selectedAge = int.tryParse(widget.currentValue.replaceAll(' tahun', ''));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Edit ${widget.field}'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: _saveChanges,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Edit ${widget.field}',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),
            
            _buildEditField(),
            SizedBox(height: 30),
            
            ElevatedButton(
              onPressed: _saveChanges,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                minimumSize: Size(double.infinity, 50),
              ),
              child: Text('Simpan Perubahan'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEditField() {
    switch (widget.field) {
      case 'Nama Lengkap':
        return TextField(
          controller: _controller,
          decoration: InputDecoration(
            labelText: 'Nama Lengkap',
            border: OutlineInputBorder(),
            hintText: 'Masukkan nama lengkap',
          ),
        );
        
      case 'Jenis Kelamin':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pilih Jenis Kelamin',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 10),
            DropdownButtonFormField<String>(
              value: _selectedGender,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              ),
              items: ['Laki-laki', 'Perempuan']
                  .map((gender) => DropdownMenuItem(
                        value: gender,
                        child: Text(gender),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedGender = value;
                });
              },
            ),
          ],
        );
        
      case 'Umur':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Pilih Umur',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            SizedBox(height: 10),
            DropdownButtonFormField<int>(
              value: _selectedAge,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              ),
              items: List.generate(18, (index) => index + 3) // Umur 3-20 tahun
                  .map((age) => DropdownMenuItem(
                        value: age,
                        child: Text('$age tahun'),
                      ))
                  .toList(),
              onChanged: (value) {
                setState(() {
                  _selectedAge = value;
                });
              },
            ),
          ],
        );
        
      default:
        return TextField(
          controller: _controller,
          decoration: InputDecoration(
            labelText: widget.field,
            border: OutlineInputBorder(),
          ),
        );
    }
  }

  void _saveChanges() {
    final newValue = _getNewValue();
    
    if (newValue != null && newValue != widget.currentValue) {
      widget.onSave(newValue);
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${widget.field} berhasil diubah!'),
          backgroundColor: Colors.green,
        ),
      );
      
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Tidak ada perubahan yang disimpan.'),
          backgroundColor: Colors.orange,
        ),
      );
    }
  }

  String? _getNewValue() {
    switch (widget.field) {
      case 'Nama Lengkap':
        return _controller.text.trim();
      case 'Jenis Kelamin':
        return _selectedGender;
      case 'Umur':
        return _selectedAge != null ? '$_selectedAge tahun' : null;
      default:
        return _controller.text.trim();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}