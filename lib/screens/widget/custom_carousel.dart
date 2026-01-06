import 'package:flutter/material.dart';

class CustomCarousel extends StatelessWidget {
  final List<Map<String, dynamic>> items;
  const CustomCarousel({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        children: items.map((cfg) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            width: 180,
            decoration: BoxDecoration(
              color: cfg['color'] as Color? ?? Colors.grey,
              borderRadius: BorderRadius.circular(25),
            ),
            child: Center(
              child: Column(
                // crossAxisAlignment: CrossAxisAlignment.start,
                // mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 20,
                    backgroundImage: cfg['image'] != null
                        ? AssetImage(cfg['image'] as String)
                        : null,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    cfg['title'] as String? ?? '',
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    cfg['subtitle'] as String? ?? '',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    cfg['payment'] as String? ?? '',
                    style: const TextStyle(color: Colors.black, fontSize: 12),
                  ),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
