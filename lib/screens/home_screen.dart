import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Map<String, dynamic>> stories = [
    {
      'name': 'Instagram',
      'color': Colors.pink,
      'icon': Icons.camera_alt,
    },
    {
      'name': 'Facebook',
      'color': Colors.blue,
      'icon': Icons.facebook,
    },
    {
      'name': 'TikTok',
      'color': Colors.black,
      'icon': Icons.music_note,
    },
    {
      'name': 'LinkedIn',
      'color': Colors.indigo,
      'icon': Icons.work,
    },
  ];

  final List<Map<String, dynamic>> posts = [
    {
      'username': 'John Doe',
      'time': '2 min ago',
      'caption':
          'Behind the scenes of our creative process ✨ #creative #socialmedia',
      'likes': 124,
      'comments': 33,
      'shares': 12,
      'color': Colors.purple,
    },
    {
      'username': 'Sarah Wilson',
      'time': '10 min ago',
      'caption':
          'New product launch is finally here 🚀 What do you think about the design?',
      'likes': 542,
      'comments': 88,
      'shares': 24,
      'color': Colors.blue,
    },
    {
      'username': 'Alex Carter',
      'time': '1 hour ago',
      'caption':
          'Working on our next big campaign today 🔥 Productivity mode ON.',
      'likes': 312,
      'comments': 41,
      'shares': 19,
      'color': Colors.orange,
    },
  ];

  void navigate(int index) {
    setState(() {
      currentIndex = index;
    });

    if (index == 0) {
      Get.toNamed('/home');
    }

    if (index == 1) {
      Get.toNamed('/calendar');
    }

    if (index == 2) {
      Get.toNamed('/create');
    }

    if (index == 3) {
      Get.toNamed('/stats');
    }

    if (index == 4) {
      Get.toNamed('/profile');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      body: SafeArea(
        child: Column(
          children: [
            // HEADER
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Social App',
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Colors.purple,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Manage all your social media',
                            style: TextStyle(
                              color: Colors.black54,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.purple.shade50,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Icon(
                          Icons.notifications_none,
                          color: Colors.purple,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // SEARCH BAR
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5F5F5),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        border: InputBorder.none,
                        icon: Icon(Icons.search),
                        hintText: 'Search posts, creators...',
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // STORIES
                  SizedBox(
                    height: 105,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: stories.length + 1,
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return _addStory();
                        }

                        final story = stories[index - 1];

                        return _storyItem(
                          story['name'],
                          story['color'],
                          story['icon'],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            // POSTS
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: posts.length,
                itemBuilder: (context, index) {
                  final post = posts[index];

                  return _postCard(post);
                },
              ),
            ),
          ],
        ),
      ),

      // FLOATING BUTTON
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple,
        elevation: 5,
        onPressed: () {
          Get.toNamed('/create');
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),

      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // NAV BAR
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 10,
        elevation: 20,
        color: Colors.white,
        child: SizedBox(
          height: 70,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.home_rounded, 'Home', 0),
              _navItem(Icons.calendar_month, 'Calendar', 1),
              const SizedBox(width: 20),
              _navItem(Icons.bar_chart_rounded, 'Stats', 3),
              _navItem(Icons.person_rounded, 'Profile', 4),
            ],
          ),
        ),
      ),
    );
  }

  // ADD STORY
  Widget _addStory() {
    return GestureDetector(
      onTap: () {
        Get.toNamed('/create');
      },
      child: Container(
        margin: const EdgeInsets.only(right: 15),
        child: Column(
          children: [
            Container(
              width: 65,
              height: 65,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Colors.purple, Colors.blue],
                ),
              ),
              child: const Icon(Icons.add, color: Colors.white, size: 30),
            ),
            const SizedBox(height: 8),
            const Text(
              'Add Story',
              style: TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  // STORY ITEM
  Widget _storyItem(String name, Color color, IconData icon) {
    return GestureDetector(
      onTap: () {
        Get.snackbar(
          'Story',
          '$name story opened',
          backgroundColor: Colors.white,
        );
      },
      child: Container(
        margin: const EdgeInsets.only(right: 15),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(3),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Colors.purple, Colors.blue],
                ),
              ),
              child: CircleAvatar(
                radius: 30,
                backgroundColor: color,
                child: Icon(icon, color: Colors.white, size: 30),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }

  // POST CARD
  Widget _postCard(Map<String, dynamic> post) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Row(
            children: [
              CircleAvatar(
                backgroundColor: post['color'],
                child: Text(
                  post['username'][0],
                  style: const TextStyle(color: Colors.white),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      post['username'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      post['time'],
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.more_vert),
              ),
            ],
          ),

          const SizedBox(height: 15),

          // CAPTION
          Text(
            post['caption'],
            style: const TextStyle(fontSize: 15),
          ),

          const SizedBox(height: 15),

          // IMAGE
          Container(
            height: 220,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(
                colors: [
                  post['color'].withOpacity(0.7),
                  Colors.black.withOpacity(0.3),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.image,
                color: Colors.white,
                size: 70,
              ),
            ),
          ),

          const SizedBox(height: 15),

          // ACTIONS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  _action(Icons.favorite_border, post['likes'].toString()),
                  const SizedBox(width: 15),
                  _action(
                      Icons.chat_bubble_outline, post['comments'].toString()),
                  const SizedBox(width: 15),
                  _action(Icons.send_outlined, post['shares'].toString()),
                ],
              ),
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.bookmark_border),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ACTION BUTTON
  Widget _action(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 5),
        Text(text),
      ],
    );
  }

  // NAV ITEM
  Widget _navItem(IconData icon, String label, int index) {
    final bool active = currentIndex == index;

    return GestureDetector(
      onTap: () {
        navigate(index);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: active ? Colors.purple : Colors.grey,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: active ? Colors.purple : Colors.grey,
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
