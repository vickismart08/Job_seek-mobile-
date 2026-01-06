import 'package:flutter/material.dart';

class Notification1 extends StatefulWidget {
  const Notification1({super.key});

  @override
  State<Notification1> createState() => _NotificationState();
}

class _NotificationState extends State<Notification1> {
  final List<Map<String, String>> newActivity = [
    {
      'title': 'Fiverr',
      'body':
          'want to take a final interview of you where head of HR will see you!',
      'time': '12 min ago',
    },
    {
      'title': 'Macdonald',
      'body': 'want to contact with you in 24 hours with proper preparation',
      'time': '47 min ago',
    },
  ];

  final List<Map<String, String>> applications = [
    {
      'title': 'BMW',
      'body':
          'Your application is submitted successfully to BMW. You can check the status here.',
      'time': '1 hrs ago',
    },
    {
      'title': 'Booking.com',
      'body':
          'reviewing your application, cover letter and portfolio. All the best!',
      'time': '3 hrs ago',
    },
  ];

  final List<Map<String, String>> interviews = [
    {
      'title': 'Beats',
      'body':
          'Congratulations! Beats liked your resume and want to take an interview of you.',
      'time': '4 hrs ago',
    },
    {
      'title': 'Behance',
      'body':
          'Congratulations! You passed the first round on Behance. Be prepare for next!',
      'time': '6 hrs ago',
    },
  ];

  Widget _sectionHeader(
    String text, {
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            text,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          if (actionLabel != null)
            GestureDetector(
              onTap: onAction,
              child: Text(
                actionLabel,
                style: TextStyle(color: Colors.grey[600]),
              ),
            ),
        ],
      ),
    );
  }

  Widget _newActivityTile(Map<String, String> item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Colors.green,
            child: Text(
              item['title']!.substring(0, 1),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['title']!,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(item['body']!, style: TextStyle(color: Colors.grey[700])),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                item['time']!,
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
              const SizedBox(height: 6),
              Container(
                width: 10,
                height: 10,
                decoration: const BoxDecoration(
                  color: Colors.green,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _applicationTile(Map<String, String> item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.grey[200],
            child: Text(
              item['title']!.substring(0, 1),
              style: const TextStyle(color: Colors.black),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${item['title']!} ',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: item['body']!,
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            item['time']!,
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
        ],
      ),
    );
  }

  Widget _interviewTile(Map<String, String> item) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.red[400],
            child: Text(
              item['title']!.substring(0, 1),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '${item['title']!} ',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  TextSpan(
                    text: item['body']!,
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            item['time']!,
            style: TextStyle(color: Colors.grey[600], fontSize: 12),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        // leading: IconButton(
        //   onPressed: () => Navigator.maybePop(context),
        //   icon: const Icon(Icons.arrow_back, color: Colors.black),
        // ),
        title: const Text(
          'Notifications',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sectionHeader('New activity'),
                const SizedBox(height: 6),
                ...newActivity.map((e) => _newActivityTile(e)).toList(),
                const SizedBox(height: 12),
                _sectionHeader(
                  'Applications',
                  actionLabel: 'See all',
                  onAction: () {},
                ),
                const SizedBox(height: 6),
                ...applications.map((e) => _applicationTile(e)).toList(),
                const SizedBox(height: 12),
                _sectionHeader(
                  'Interview',
                  actionLabel: 'See all',
                  onAction: () {},
                ),
                const SizedBox(height: 6),
                ...interviews.map((e) => _interviewTile(e)).toList(),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
