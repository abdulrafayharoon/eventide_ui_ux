import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/derek-story-W13zn7FCzB4-unsplash.jpg'),
                fit: BoxFit.cover,
              ),
            ),
            child: Container(
              color: Colors.black.withOpacity(0.2),
            ),
          ),

          // Action Icons Column
          Positioned(
            right: 16,
            top: 250,
            child: Column(
              children: [
                Icon(Icons.favorite, color: Color.fromARGB(255, 147, 0, 0), size: 28),
                SizedBox(height: 4),
                Text('25', style: TextStyle(color: Colors.white, fontSize: 14)),
                SizedBox(height: 16),
                Icon(Icons.comment, color: Colors.white, size: 28),
                SizedBox(height: 4),
                Text('25', style: TextStyle(color: Colors.white, fontSize: 14)),
                SizedBox(height: 16),
                Icon(Icons.share, color: Colors.white, size: 24),
                SizedBox(height: 16),
                Icon(Icons.more_horiz, color: Colors.white, size: 24),
              ],
            ),
          ),
          Positioned(
            top: 648,
            right: 16,
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Color(0xFF0431AA),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Image.asset(
                  'assets/icons/user.png',
                  height: 20,
                  width: 20,
                ),
              ),
            ),
          ),

          // Post content
          Positioned(
            left: 16,
            top: 660,
            // bottom: 100,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '@RehobothLynx',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
                SizedBox(height: 20),
                Text(
                  'That moment you catch a homerun ball !!\nThat moment you catch a homerun ball !!',
                  style: TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: const Color(0xFF031442),
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/icons/home.png'),
            size: 35,),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/icons/event.png'),
            size: 35),
            label: 'Events',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(AssetImage('assets/icons/capture.png'),
            size:35),
            label: 'Capture',
          ),
          BottomNavigationBarItem(
            icon: ImageIcon(
              AssetImage('assets/icons/profile.png'),
              size: 35,
            ),
            label: 'Profile',
          ),

        ],
      ),
    );
  }
}
