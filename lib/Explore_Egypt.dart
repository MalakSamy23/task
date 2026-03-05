import 'package:flutter/material.dart';

class Screen2 extends StatelessWidget {
  const Screen2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f6f6),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Hi, Omar 👋',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Explore Egypt',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: Color(0xffe3f2fd),
                    child: Icon(Icons.person, color: Colors.teal),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(left: 16, top: 8, bottom: 8),
              child: SizedBox(
                height: 42,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _categoryButton('Most Popular'),
                      _categoryButton('Historical'),
                      _categoryButton('Beaches'),
                      _categoryButton('Desert'),
                      _categoryButton('Adventure'),
                    ],
                  ),
                ),
              ),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Text(
                'Popular Destinations',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _destinationCard(
                    title: 'Giza Pyramids',
                    location: 'Cairo, Egypt',
                    price: 20,
                    imageUrl:
                    'https://i.pinimg.com/1200x/cc/b8/50/ccb850893b1243215a5f8700ec392e8d.jpg',
                  ),
                  _destinationCard(
                    title: 'Blue Hole',
                    location: 'Dahab, Sinai',
                    price: 50,
                    imageUrl:
                    'https://upload.wikimedia.org/wikipedia/commons/thumb/6/61/Great_Blue_Hole.jpg/500px-Great_Blue_Hole.jpg',
                  ),
                  _destinationCard(
                    title: 'Siwa Oasis',
                    location: 'Matrouh, Egypt',
                    price: 40,
                    imageUrl:
                    'https://i.pinimg.com/1200x/a0/e3/6a/a0e36abb79abe282172336fdc56c9696.jpg',
                  ),
                  _destinationCard(
                    title: 'Luxor Temple',
                    location: 'Luxor, Egypt',
                    price: 35,
                    imageUrl:
                    'https://www.pyramidsdaytour.com/wp-content/uploads/2025/07/Egypt-Luxor-Temple1-SH.jpg',
                  ),
                  _destinationCard(
                    title: 'Nubian Village',
                    location: 'Aswan, Egypt',
                    price: 45,
                    imageUrl:
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTKD-vwe3jjMBXOuiuIoIOVNy8jBsxg5wcJ_g&s',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// زرار الكاتيجوري
Widget _categoryButton(String label) {
  return Padding(
    padding: const EdgeInsets.only(right: 10),
    child: OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white,
        side: BorderSide(color: Colors.grey.shade400),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
      ),
      onPressed: () {
        // المطلوب: بس يطبع اسم الكاتيجوري
        print('Category pressed: $label');
      },
      child: Text(
        label,
        style: const TextStyle(
          color: Colors.black87,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
  );
}

// كارت المكان
Widget _destinationCard({
  required String title,
  required String location,
  required int price,
  required String imageUrl,
}) {
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.05),
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(18),
          ),
          child: SizedBox(
            height: 180,
            width: double.infinity,
            child: Image.network(
              imageUrl,
              fit: BoxFit.cover,
            ),
          ),
        ),
        Padding(
          padding:
          const EdgeInsets.symmetric(horizontal: 14).copyWith(top: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  const Icon(Icons.location_on,
                      size: 16, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    location,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 10,
                      ),
                    ),
                    onPressed: () {
                      print('Book $title for \$$price');
                    },
                    child: Text(
                      'Book \$$price',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const Spacer(),
                ],
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ],
    ),
  );
}