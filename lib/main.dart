import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dog_model.dart';
import 'dog_detail_page.dart';

void main() {
  runApp(DogShopApp());
}

class DogShopApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dog Shop',
      theme: ThemeData(
        primaryColor: Color(0xFFFFCC80), // AppBar สีส้มพาสเทล
        scaffoldBackgroundColor: Color(0xFFFFF8E1), // Background สีครีม
        textTheme: GoogleFonts.promptTextTheme(
          Theme.of(context).textTheme.apply(
                bodyColor: Colors.grey[800],
                displayColor: Colors.grey[800],
              ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFFFFB74D), // ปุ่มพาสเทลส้ม
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: DogListPage(),
    );
  }
}

class DogListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Dog shop by CET1131 🐶'),
        backgroundColor: Color(0xFFFFCC80),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: dogList.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.75,
          ),
          itemBuilder: (context, index) {
            final dog = dogList[index];
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => DogDetailPage(dog: dog)),
                );
              },
              child: Card(
                color: Color(0xFFFFF0F0),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                elevation: 5,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius:
                            BorderRadius.vertical(top: Radius.circular(16)),
                        child: Image.network(
                          dog.imageUrl,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            dog.breed,
                            style: GoogleFonts.prompt(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'ราคา: ฿${dog.price}',
                            style: GoogleFonts.prompt(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
