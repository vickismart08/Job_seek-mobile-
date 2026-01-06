import 'package:flutter/material.dart';

class TrackJobPage extends StatelessWidget {
  const TrackJobPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            // ===== HEADER =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                children:  [
                  IconButton(
                    icon: Icon(Icons.arrow_back_ios),
                    onPressed: () {
                      Navigator.maybePop(context);
                    },
                  ),
                  Expanded(
                    child: Center(
                      child: Text(
                        "Applied Job Details",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 24),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // ===== JOB INFO =====
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 22,
                    backgroundColor: Color(0xFF1877F2),
                    child: Icon(
                      Icons.facebook,
                      color: Colors.white,
                      size: 26,
                    ),
                  ),
                  const SizedBox(width: 12),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Software Engineer",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Facebook",
                        style: TextStyle(
                          color: Colors.black45,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),

                  const Spacer(),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      Text(
                        "\$200,000/y",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Texas, US",
                        style: TextStyle(
                          color: Colors.black45,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // ===== TRACK APPLICATION =====
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Track Application",
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 24),

                    _timelineItem(
                      title: "Offer letter",
                      subtitle: "Not yet",
                      active: false,
                    ),
                    _timelineItem(
                      title: "Team matching",
                      subtitle: "29/06/22   02:00 pm",
                      active: true,
                    ),
                    _timelineItem(
                      title: "Final HR interview",
                      subtitle: "21/06/22   04:00 pm",
                      active: true,
                    ),
                    _timelineItem(
                      title: "Technical interview",
                      subtitle: "12/06/22   10:00 am",
                      active: true,
                    ),
                    _timelineItem(
                      title: "Screening interview",
                      subtitle: "05/06/22   11:00 am",
                      active: true,
                    ),
                    _timelineItem(
                      title: "Reviewed by Facebook team",
                      subtitle: "25/05/22   09:00 am",
                      active: true,
                    ),
                    _timelineItem(
                      title: "Application submitted",
                      subtitle: "17/05/22   11:00 am",
                      active: true,
                      isLast: true,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _timelineItem({
    required String title,
    required String subtitle,
    required bool active,
    bool isLast = false,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Icon(
              active ? Icons.check_circle : Icons.radio_button_unchecked,
              color: active ? Colors.green : Colors.grey,
              size: 22,
            ),
            if (!isLast)
              Container(
                width: 2,
                height: 40,
                color: Colors.green,
              ),
          ],
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black45,
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ],
    );
  }
}