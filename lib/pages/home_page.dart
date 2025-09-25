import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:grc_website/pages/about_page.dart';
import 'package:grc_website/pages/contact_page.dart';
import 'package:grc_website/pages/courses_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, String>> imgList = [
    // ... your imgList data ...
    {
      'url': 'https://tse4.mm.bing.net/th/id/OIP.-YRSLMznMNoB2G2LGt0B9wHaFj?rs=1&pid=ImgDetMain&o=7&rm=3',
      'description': 'MISSION : GRC is creating a culture for successful, socially responsible, morally upright skilled workers, and highly competent professionals through values based quality education.',
    },
    {
      'url': 'https://thvnext.bing.com/th/id/OIP.jtphV0yUkY6-LOwrPcmosAHaFj?w=229&h=180&c=7&r=0&o=7&cb=ucfimg2&dpr=1.3&pid=1.7&rm=3&ucfimg=1',
      'description': 'VISION: A global community of excellent individuals with values.',
    },
    {
      'url': 'https://www.google.com/url?sa=i&url=https%3A%2F%2Fgrc.edu.ph%2Fcollege-of-education%2F&psig=AOvVaw0rqHQqq0zAzQjsviFEpSl-&ust=1758863967839000&source=images&cd=vfe&opi=89978449&ved=0CBUQjRxqFwoTCKD3s4WV848DFQAAAAAdAAAAABBA',
      'description': ' CORE VALUES: God-fearing, Reciprocating, Committing to excellence.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final Color themePrimaryRed = Theme.of(context).colorScheme.primary;
    final Color themeAccentRed = Colors.red;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'GRC',
          style: TextStyle(
            fontSize: 28,
          ),
        ),
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(
                color: themePrimaryRed,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Image.network(
                    'https://grc.edu.ph/wp-content/uploads/2020/08/LOGO_ORIGINAL-removebg-preview.png',
                    height: 80,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) =>
                        Icon(Icons.school, size: 60, color: Colors.white),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'GRC Menu',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home, color: themeAccentRed),
              title: Text('Home'),
              onTap: () {
                Navigator.pop(context); // Close the drawer
              },
            ),
            ListTile(
              leading: Icon(Icons.info_outline, color: themeAccentRed),
              title: Text('About'),
              onTap: () {
                Navigator.pop(context); // Close the drawer first
                Navigator.push( // Navigate to AboutPage
                  context,
                  MaterialPageRoute(builder: (context) => AboutPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.contact_mail_outlined, color: themeAccentRed),
              title: Text('Contact'),
              onTap: () {
                Navigator.pop(context); // Close the drawer first
                Navigator.push( // Navigate to ContactPage
                  context,
                  MaterialPageRoute(builder: (context) => ContactPage()),
                );
              },
            ),
            ListTile(
              leading: Icon(Icons.important_devices, color: themeAccentRed),
              title: Text('courses'),
              onTap: () {
                Navigator.pop(context); // Close the drawer first
                Navigator.push( // Navigate to AboutPage
                  context,
                  MaterialPageRoute(builder: (context) => CoursesPage()),
                );
              },
            ),
            // Gallery and Settings are still removed as per previous request
          ],
        ),
      ),
      body: SingleChildScrollView(
        // ... rest of your HomePage body ...
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16.5, 16.5, 16.5, 8.10),
              child: Text(
                'Welcome to GRC',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: themeAccentRed,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: CarouselSlider(
                options: CarouselOptions(
                  height: 300.0,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  aspectRatio: 16 / 9,
                  viewportFraction: 0.8,
                ),
                items: imgList.map((item) {
                  return Builder(
                    builder: (BuildContext context) {
                      return Container(
                        width: MediaQuery.of(context).size.width,
                        margin: const EdgeInsets.symmetric(horizontal: 5.0),
                        decoration: BoxDecoration(
                            color: Colors.grey[200],
                            borderRadius: BorderRadius.circular(8.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              )
                            ]
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.vertical(top: Radius.circular(8.0)),
                                child: Image.network(
                                  item['url']!,
                                  fit: BoxFit.cover,
                                  width: double.infinity,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Center(child: Icon(Icons.error, color: themeAccentRed, size: 50)),
                                  loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                                    if (loadingProgress == null) return child;
                                    return Center(
                                      child: CircularProgressIndicator(
                                        valueColor: AlwaysStoppedAnimation<Color>(themeAccentRed),
                                        value: loadingProgress.expectedTotalBytes != null
                                            ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                            : null,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              color: themeAccentRed.withOpacity(0.9),
                              padding: const EdgeInsets.all(10.0),
                              child: Text(
                                item['description']!,
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                }).toList(),
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 35.0, vertical: 20.0),
              child: Center(
                child: Text(
                  'Touching Hearts, Renewing Minds, Transforming Lives',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    color: themeAccentRed,
                    fontWeight: FontWeight.bold,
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
