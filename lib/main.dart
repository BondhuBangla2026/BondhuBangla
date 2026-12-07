import 'package:flutter/material.dart';

void main() => runApp(const BondhuBanglaApp());

class BondhuBanglaApp extends StatelessWidget {
  const BondhuBanglaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'বাংলার বন্ধু',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF167D72)),
        useMaterial3: true,
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const _titles = ['হোম', 'বন্ধু', 'চ্যাট', 'প্রোফাইল'];

  @override
  Widget build(BuildContext context) {
    final pages = [
      const HomePage(),
      const FriendsPage(),
      const ChatPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_index]),
        centerTitle: false,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_outlined)),
        ],
      ),
      body: pages[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'হোম'),
          NavigationDestination(icon: Icon(Icons.people_outline), selectedIcon: Icon(Icons.people), label: 'বন্ধু'),
          NavigationDestination(icon: Icon(Icons.chat_bubble_outline), selectedIcon: Icon(Icons.chat_bubble), label: 'চ্যাট'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'প্রোফাইল'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          child: ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: const Text('আপনার কী ঘটছে?'),
            trailing: FilledButton(onPressed: () {}, child: const Text('পোস্ট')),
          ),
        ),
        const SizedBox(height: 8),
        for (var i = 0; i < 3; i++)
          Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(children: [
                    CircleAvatar(child: Icon(Icons.person)),
                    SizedBox(width: 12),
                    Expanded(child: Text('নমুনা ব্যবহারকারী')),
                  ]),
                  const SizedBox(height: 12),
                  Text('এটি হচ্ছে বাংলার বন্ধুর নমুনা ফিড পোস্ট ${i + 1}।'),
                  const SizedBox(height: 12),
                  Row(children: [
                    TextButton.icon(onPressed: () {}, icon: const Icon(Icons.favorite_border), label: const Text('লাইক')),
                    TextButton.icon(onPressed: () {}, icon: const Icon(Icons.comment_outlined), label: const Text('কমেন্ট')),
                  ]),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class FriendsPage extends StatelessWidget {
  const FriendsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: 6,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) => ListTile(
        leading: CircleAvatar(child: Text('${index + 1}')),
        title: Text('বন্ধু ${index + 1}'),
        subtitle: const Text('নমুনা ব্যবহারকারী'),
        trailing: OutlinedButton(onPressed: () {}, child: const Text('যোগ করুন')),
      ),
    );
  }
}

class ChatPage extends StatelessWidget {
  const ChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: 5,
      separatorBuilder: (_, __) => const Divider(),
      itemBuilder: (context, index) => ListTile(
        leading: const CircleAvatar(child: Icon(Icons.person)),
        title: Text('নমুনা চ্যাট ${index + 1}'),
        subtitle: const Text('সাদৃশ্য বার্তা'),
        trailing: const Text('১০:৩০'),
        onTap: () {},
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const CircleAvatar(radius: 48, child: Icon(Icons.person, size: 48)),
        const SizedBox(height: 12),
        const Center(child: Text('নমুনা ব্যবহারকারী', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
        const Center(child: Text('user@example.com')),
        const SizedBox(height: 24),
        ListTile(leading: const Icon(Icons.edit), title: const Text('প্রোফাইল সম্পাদনা'), onTap: () {}),
        ListTile(leading: const Icon(Icons.settings), title: const Text('সেটিংস'), onTap: () {}),
        ListTile(leading: const Icon(Icons.privacy_tip_outlined), title: const Text('গোপনীয়তা'), onTap: () {}),
      ],
    );
  }
}
