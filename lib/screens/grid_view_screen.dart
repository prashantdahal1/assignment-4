import 'package:flutter/material.dart';

class GridItem {
  final String name;
  final String imagePath;

  GridItem({required this.name, required this.imagePath});
}

class GridViewScreen extends StatelessWidget {
  GridViewScreen({super.key});

  // Local asset images placed in assets/images/
  final List<GridItem> items = [
    GridItem(name: 'Profile 1', imagePath: 'assets/images/image 1.avif'),
    GridItem(name: 'Profile 2', imagePath: 'assets/images/image2.jfif'),
    GridItem(name: 'Profile 3', imagePath: 'assets/images/image 3.jfif'),
    GridItem(name: 'Profile 4', imagePath: 'assets/images/image 4.avif'),
    GridItem(name: 'Profile 5', imagePath: 'assets/images/image 5.avif'),
    GridItem(name: 'Profile 6', imagePath: 'assets/images/image 6.avif'),
    GridItem(name: 'Profile 7', imagePath: 'assets/images/image 8.jpg'),
    GridItem(name: 'Profile 8', imagePath: 'assets/images/image 9.jpg'),
    GridItem(name: 'Profile 9', imagePath: 'assets/images/image 10.jpg'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Grid View - 3x3 Matrix')),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3, // 3 columns for 3x3 matrix
            childAspectRatio: 1.0, // Square items
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: items.length,
          itemBuilder: (context, index) {
            return _buildGridItem(context, items[index]);
          },
        ),
      ),
    );
  }

  Widget _buildGridItem(BuildContext context, GridItem item) {
    final themeColor = Theme.of(context).colorScheme.primary;
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Tapped: ${item.name}')));
      },
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Image section
            Expanded(
              flex: 3,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  color: Colors.grey[200],
                ),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  child: Image.asset(
                    item.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[300],
                        child: const Icon(
                          Icons.image_not_supported,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
            // Name section
            Expanded(
              flex: 1,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: themeColor,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
                child: Center(
                  child: Text(
                    item.name,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
