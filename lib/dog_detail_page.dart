import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dog_model.dart';

class DogDetailPage extends StatefulWidget {
  final Dog dog;

  DogDetailPage({required this.dog});

  @override
  _DogDetailPageState createState() => _DogDetailPageState();
}

class _DogDetailPageState extends State<DogDetailPage> {
  TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF8E1), // Background ครีมพาสเทล
      appBar: AppBar(
        title: Text(widget.dog.breed),
        backgroundColor: Color(0xFFFFCC80),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                widget.dog.imageUrl,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 16),
            Card(
              color: Color(0xFFFFF0F0),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 5,
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.dog.breed,
                      style: GoogleFonts.prompt(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'ราคา: ฿${widget.dog.price}',
                      style: GoogleFonts.prompt(fontSize: 18),
                    ),
                    SizedBox(height: 4),
                    Text(
                      'อายุ: ${widget.dog.age}',
                      style: GoogleFonts.prompt(fontSize: 16),
                    ),
                    Text(
                      'วันเกิด: ${widget.dog.birthday}',
                      style: GoogleFonts.prompt(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'ชื่อผู้จอง',
                filled: true,
                fillColor: Colors.white,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  String buyerName = nameController.text;
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: Text('ยืนยันการจอง'),
                      content: Text(
                          '$buyerName จองสุนัขพันธุ์ ${widget.dog.breed} เรียบร้อยแล้ว!'),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text('ตกลง'),
                        ),
                      ],
                    ),
                  );
                },
                child: Text(
                  'จองทันที',
                  style: GoogleFonts.prompt(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFFB74D),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
