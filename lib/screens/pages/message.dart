import 'package:flutter/material.dart';

class Message extends StatefulWidget {
  const Message({super.key});

  @override
  State<Message> createState() => _MessageState();
}

class _MessageState extends State<Message> {

  final companies = [
            {
              'name': 'Google',
              'snippet': 'Are you available for an interview?',
              'time': '11:45 am',
              'avatar': 'lib/assets/images/google.png',
              'unread': 4,
            },
            {
              'name': 'HP',
              'snippet': 'We are looking forward to taking this further...',
              'time': '11:45 am',
              'avatar': 'lib/assets/images/hp.png.jpeg',
              'unread': 1,
            },
            {
              'name': 'Spotify',
              'snippet': 'Are you available for an interview?',
              'time': '11:45 am',
              'avatar': 'lib/assets/images/sportify.png',
              'unread': 0,
            },
          ];

          final individuals = [
            {
              'name': 'Erik John',
              'snippet': 'We are looking for a web developer...',
              'time': '11:45 am',
              'avatar': 'lib/assets/images/Profile1.png',
              'unread': 7,
            },
            {
             'name': 'David Amule',
              'snippet': 'I checked your portfolio. It looks great...',
              'time': '11:45 am',
              'avatar': 'lib/assets/images/Profile1.png',
              'unread': 2,
            },
            {
              'name': 'Jessica Jenith',
              'snippet': 'Are you available for an interview?',
              'time': '11:45 am',
              'avatar': 'lib/assets/images/Profile1.png',
              'unread': 0,
            },
            {
              'name': 'Rowling Kint',
              'snippet': 'Are you available for an interview?',
              'time': '11:45 am',
              'avatar': 'lib/assets/images/Profile1.png',
              'unread': 0,
            },
          ];

          Widget buildMessageTile(Map<String, dynamic> item) {
            final unread = (item['unread'] as int?) ?? 0;
            final avatarPath = item['avatar'] as String?;

            return ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              leading: CircleAvatar(
                radius: 24,
                backgroundColor: Colors.grey[200],
                backgroundImage: avatarPath != null ? AssetImage(avatarPath) : null,
                child: avatarPath == null ? const Icon(Icons.person) : null,
              ),
              title: Text(item['name'] as String? ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(
                item['snippet'] as String? ?? '',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(item['time'] as String? ?? '', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  const SizedBox(height: 8),
                  if (unread > 0)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(color: Colors.green, borderRadius: BorderRadius.circular(15)),
                      child: Text(unread.toString(), style: const TextStyle(color: Colors.white, fontSize: 12)),
                    ),
                ],
              ),
              onTap: () {},
            );
          }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Title on the left
        title: const Text(
          'Messages',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        centerTitle: false,
      //  backgroundColor: Colors.white,
        elevation: 0,
        // Icons on the right
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            color: Colors.green,
            iconSize: 28,
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.edit),
            color: Colors.green,
            iconSize: 28,
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
  body: ListView(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    children: [
      // Search box
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: Colors.black12.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 3))],
        ),
        child: TextField(
          decoration: InputDecoration(
            icon: const Icon(Icons.search, color: Colors.grey),
            hintText: 'Search a chat or message',
            border: InputBorder.none,
          ),
        ),
      ),
      const SizedBox(height: 10),
      const Text('Companies', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      ...companies.map((c) => buildMessageTile(c)),
      const SizedBox(height: 10),
      const Text('Individual Messages', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      ...individuals.map((i) => buildMessageTile(i)),
      const SizedBox(height: 20),
    ],
  ),
      
    );
  }
}
