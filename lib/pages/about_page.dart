import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Define a maximum width for the content area
    const double maxContentWidth = 700;

    // --- Red Theme Colors ---
    final Color primaryRed = Colors.red[700]!; // A deep red, good for primary elements
    final Color lightRedBackground = Colors.red[50]!; // Very light red, for subtle backgrounds if needed
    final Color accentRed = Colors.redAccent; // A brighter red for accents

    // Text colors (adjust based on background)
    final Color textOnPrimary = Colors.white; // Text color on primaryRed background
    final Color darkText = Colors.black87;    // For text on light backgrounds
    final Color subtleText = Colors.grey[700]!;


    return Scaffold(
      appBar: AppBar(
        title: Text('About Me'),
        backgroundColor: primaryRed, // Use primary red for AppBar
        foregroundColor: textOnPrimary, // Ensure title text is visible
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20),

                  // Profile picture
                  Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: primaryRed, width: 4), // Red border
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.network(
                        'https://picsum.photos/300/300?random=1',
                        fit: BoxFit.cover,
                        loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Center(
                            child: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation<Color>(primaryRed), // Red progress indicator
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) => Icon(Icons.person, size: 80, color: Colors.grey),
                      ),
                    ),
                  ),
                  SizedBox(height: 25),

                  // Name and title
                  Text(
                    'Cristian Paul Salibio',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: darkText),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'GRC Student',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 18, color: accentRed, fontWeight: FontWeight.w500), // Accent red for title
                  ),
                  SizedBox(height: 30),

                  // About me card
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      // color: Colors.white, // Keep card white for contrast with red text
                      // OR for a more themed card background:
                        color: lightRedBackground,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(color: primaryRed.withOpacity(0.15), blurRadius: 8, offset: Offset(0, 3)), // Subtle red shadow
                        ],
                        border: Border.all(color: primaryRed.withOpacity(0.3)) // Optional: light red border for card
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          'About Me',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: primaryRed), // Primary red for card title
                        ),
                        SizedBox(height: 15),
                        Text(
                          'Hello! I\'m Cristian, a 3rd year college student here in Global Reciprocal Colleges.',
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16, color: darkText, height: 1.6), // Dark text on lightRedBackground
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
