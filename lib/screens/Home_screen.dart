import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:job_seek_mobile/screens/pages/job_detail.dart';
import 'package:job_seek_mobile/screens/widget/Custom_textfield.dart';
import 'package:job_seek_mobile/screens/widget/custom_carousel.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, dynamic>> featuredItems = [
    {
      'title': 'Product Designer',
      'subtitle': 'Google',
      'boxtitle_1': 'Design',
      'boxtitle_2': 'Full-Time',
      'boxtitle_3': 'Junior',
      'color': const Color.fromARGB(255, 43, 111, 46),
      'image': 'lib/assets/images/google.png',
      'width': 300.0,
      'payment': '\$160,00/year',
      'location': 'California, USA',
    },
    {
      'title': 'Software Engineer',
      'subtitle': 'Facebook',
      // 'gradient': [Color(0xFF56ab2f), Color(0xFFa8e063)],
      'color': const Color.fromARGB(255, 104, 23, 119),
      'width': 280.0,
      'image': 'lib/assets/images/communication.png',
      'boxtitle_1': 'IT',
      'boxtitle_2': 'Full-Time',
      'boxtitle_3': 'Junior',
      'payment': '\$200,00/year',
      'location': 'Texas, USA',
    },
    {
      'title': 'Junior Executive',
      'subtitle': 'Shell plc',
      'color': Colors.indigo,
      'width': 300.0,
      'image': 'lib/assets/images/shell.webp',
      'boxtitle_1': 'Admin',
      'boxtitle_2': 'Full-Time',
      'boxtitle_3': 'Senior',
      'payment': '\$280,00/year',
      'location': 'Atlanta, USA',
    },
    {
      'title': 'supervisor',
      'subtitle': 'Mcdonalds',
      'color': Colors.deepOrange,
      'width': 260.0,
      'image': 'lib/assets/images/mcdonalds.png',
      'boxtitle_1': 'Admin',
      'boxtitle_2': 'Full-Time',
      'boxtitle_3': 'Senior',
      'payment': '\$80,00/year',
      'location': 'New York, USA',
    },
    {
      'title': 'SofeWare Developer',
      'subtitle': 'Apple Inc',
      'color': Colors.blue,
      //'gradient': [Color(0xFF8E2DE2), Color(0xFF4A00E0)],
      'width': 300.0,
      'image': 'lib/assets/images/apple.png',
      'boxtitle_1': 'IT',
      'boxtitle_2': 'Full-Time',
      'boxtitle_3': 'Junior',
      'payment': '\$350,00/year',
      'location': 'San Francisco, USA',
    },
  ];

  final List<Map<String, dynamic>> carouselItems = [
    {
      'title': 'UI/UX Designer',
      'color': const Color.fromARGB(255, 254, 236, 243),
      'image': 'lib/assets/images/dribbble.png',
      'subtitle': 'Dribbble',
      'payment': '\$50,000/y',
    },

    {
      'title': 'Sr Engineer',
      'color': const Color.fromARGB(255, 189, 221, 247),
      'image': 'lib/assets/images/communication.png',
      'subtitle': 'Facebook',
      'payment': '\$96,000/y',
    },

    {
      'title': 'Jr Executive',
      'color': const Color.fromARGB(255, 253, 247, 192),
      'image': 'lib/assets/images/buger.jpg',
      'subtitle': 'Burger King',
      'payment': '\$76,000/y',
    },

    {
      'title': 'Sr Executive',
      'color': const Color.fromARGB(255, 255, 184, 179),
      'image': 'lib/assets/images/pin.png',
      'subtitle': 'Pinterest',
      'payment': '\$76,000/y',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Row(
            //crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('welcome Back!', style: TextStyle(color: Colors.grey)),
                  Text(
                    'Victor Amule 🔥',
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w800,
                      fontSize: 22,
                    ),
                  ),
                ],
              ),
              Padding(padding: EdgeInsets.only(right: 170)),
              Stack(
                children: [
                  Container(
                    height: 50,
                    width: 49,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.amber,
                    ),
                    child: Image(
                      image: AssetImage('lib/assets/images/Profile1.png'),
                    ),
                  ),
                  Positioned(
                    left: 35,
                    bottom: 35,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      radius: 9,
                      child: CircleAvatar(
                        backgroundColor: Colors.red[700],
                        radius: 5,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(padding: EdgeInsets.all(10)),
            ],
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  CustomTextfield(hintText: "Search for Job position"),
                  SizedBox(width: 27),
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(
                      Icons.swap_vert_sharp,
                      color: Colors.grey,
                      size: 30,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Featured Jobs',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'see all',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
              SizedBox(height: 20),
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: featuredItems.length,
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  itemBuilder: (context, index) {
                    final cfg = featuredItems[index];
                    final double width = (cfg['width'] as double?) ?? 300.0;
                    final List<Color>? gradientColors = cfg['gradient'] != null
                        ? List<Color>.from(cfg['gradient'] as List)
                        : null;
                    return Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 8,
                      ),
                      width: width,
                      decoration: BoxDecoration(
                        color: cfg['color'] as Color?,
                        gradient: gradientColors != null
                            ? LinearGradient(colors: gradientColors)
                            : null,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      foregroundDecoration: BoxDecoration(
                        image: DecorationImage(
                          // corrected asset path (was 'llib/...')
                          image: AssetImage('lib/assets/images/OQREI00.jpg'),
                          fit: BoxFit.cover,
                          colorFilter: ColorFilter.mode(
                            Colors.white.withOpacity(0.15),
                            BlendMode.dstATop,
                          ),
                        ),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () {
                            Navigator.push(
                              context,
                              gradientColors != null
                                  ? MaterialPageRoute(
                                      builder: (context) => JobDetailPage(),
                                    )
                                  : MaterialPageRoute(
                                      builder: (context) => JobDetailPage(),
                                    ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (cfg['image'] != null) ...[
                                      CircleAvatar(
                                        backgroundColor: Colors.white,
                                        radius: 28,
                                        child: CircleAvatar(
                                          backgroundColor: Colors.white,
                                          radius: 17,
                                          backgroundImage: AssetImage(
                                            cfg['image'] as String,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                    ],
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          Text(
                                            cfg['title'] as String? ?? '',
                                            style: const TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white,
                                            ),
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            cfg['subtitle'] as String? ?? '',
                                            style: const TextStyle(
                                              color: Colors.white70,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    const SizedBox(width: 20),
                                    Icon(
                                      Icons.bookmark_add,
                                      color: Colors.grey[400],
                                    ),
                                  ],
                                ),
                                SizedBox(height: 20),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 25,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: Colors.white.withOpacity(0.3),
                                      ),
                                      child: Center(
                                        child: Text(
                                          cfg['boxtitle_1'] as String? ?? '',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      height: 25,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: Colors.white.withOpacity(0.3),
                                      ),
                                      child: Center(
                                        child: Text(
                                          cfg['boxtitle_2'] as String? ?? '',
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      height: 25,
                                      width: 60,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: Colors.white.withOpacity(0.3),
                                      ),
                                      child: Center(
                                        child: Text(
                                          cfg['boxtitle_3'] as String? ?? '',
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: 25),

                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      cfg['payment'] as String? ?? '',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.white,
                                      ),
                                    ),

                                    Text(
                                      cfg['location'] as String? ?? '',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Recommended Jobs',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'see all',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),
              SizedBox(height: 20),
              // SizedBox(
              //     height: 230,
              //     child: ListView.builder(
              //       scrollDirection: Axis.horizontal,
              //       itemCount: 4,
              //       padding: const EdgeInsets.symmetric(horizontal: 8),
              //     itemBuilder: (context, index) {
              //       return Container(
              //      // height: 200,
              //        margin: const EdgeInsets.symmetric(
              //           horizontal: 8,
              //           vertical: 8,),
              //         width: 180,
              //         decoration: BoxDecoration(
              //           borderRadius: BorderRadius.circular(12),
              //           color: const Color.fromARGB(255, 199, 225, 248),
              //           boxShadow: [
              //             BoxShadow(
              //               color: Colors.grey.withOpacity(0.2),
              //               spreadRadius: 2,
              //               blurRadius: 5,
              //               offset: const Offset(0, 3),
              //             ),
              //           ],
              //         ),
              //       );
              //     },
              //   ),
              // ),
              CustomCarousel(items: carouselItems),
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Popular Jobs',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  Text(
                    'see all',
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ],
              ),

              SizedBox(height: 10),
              Card(
                elevation: 1,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                // margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(
                      'lib/assets/images/sportify.png',
                    ),
                  ),
                  title: Text(
                    'Sr Developer',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Spotify',
                    style: TextStyle(
                      // fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  trailing: Text('\$20,000/y'),
                  onTap: () {},
                ),
              ),
              Card(
                elevation: 1,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                // margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage('lib/assets/images/bmw.jpg'),
                  ),
                  title: Text(
                    'Sr Developer',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Spotify',
                    style: TextStyle(
                      // fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  trailing: Text('\$20,000/y'),
                  onTap: () {},
                ),
              ),
              Card(
                elevation: 1,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                // margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(
                      'lib/assets/images/mcdonalds.png',
                    ),
                  ),
                  title: Text(
                    'Sr Developer',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Spotify',
                    style: TextStyle(
                      // fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  trailing: Text('\$20,000/y'),
                  onTap: () {},
                ),
              ),
              Card(
                elevation: 1,
                shadowColor: Colors.black26,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                // margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(
                      'lib/assets/images/hp.png.jpeg',
                    ),
                  ),
                  title: Text(
                    'Sr Developer',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Spotify',
                    style: TextStyle(
                      // fontWeight: FontWeight.bold,
                      color: Colors.grey,
                    ),
                  ),
                  trailing: Text('\$20,000/y'),
                  onTap: () {},
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
