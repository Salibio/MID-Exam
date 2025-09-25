import 'package:flutter/material.dart';

class ContactPage extends StatelessWidget {
  // --- Red Theme Colors (can be defined globally or passed via Theme.of(context)) ---
  static final Color primaryRed = Colors.red[700]!;
  static final Color accentRed = Colors.redAccent;
  static final Color lightRedBackground = Colors.red[50]!;
  static final Color textOnPrimary = Colors.white;
  static final Color darkText = Colors.black87;
  static final Color subtleText = Colors.grey[700]!;

  // Updated contactItems to use the red theme
  final List<ContactInfo> contactItems = [
    ContactInfo(Icons.email, 'Email', 'admissions@grc.edu.ph', primaryRed), // Use primaryRed
    ContactInfo(Icons.phone, 'Phone', '09519637603 – 09283875420', primaryRed), // Use primaryRed
    ContactInfo(Icons.location_on, 'Location', 'GRC Building, Grace Park East, Caloocan', primaryRed), // Use primaryRed
    ContactInfo(Icons.language, 'Website', 'https://grc.edu.ph/', primaryRed), // Use primaryRed
  ];

  @override
  Widget build(BuildContext context) {
    // Define a maximum width for the content area, similar to AboutPage for consistency
    const double maxContentWidth = 700;

    return Scaffold(
      appBar: AppBar(
        title: Text('Contact Me'),
        backgroundColor: primaryRed, // Red AppBar
        foregroundColor: textOnPrimary, // Light text on red AppBar
        centerTitle: true,
      ),
      body: Center( // Center the main content block
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center, // Center children like the header
                children: [
                  SizedBox(height: 20),

                  // Contact header
                  Container(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Icon(Icons.contact_mail, size: 80, color: primaryRed), // Red header icon
                        SizedBox(height: 20),
                        Text(
                          'Get In Touch',
                          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: darkText),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'Feel free to reach out to me through any of these channels',
                          style: TextStyle(fontSize: 16, color: subtleText),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: 20),

                  // Contact items
                  // The map function will now use the updated contactItems list
                  ...contactItems.map((item) => _buildContactItem(item)).toList(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContactItem(ContactInfo info) {
    // This method now uses the color from the ContactInfo object, which we've updated to be red.
    return Container(
      width: double.infinity, // Ensure card takes full constrained width
      margin: EdgeInsets.only(bottom: 16.0),
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white, // Keep card background white for now for good contrast with item icons
        // Or use lightRedBackground for a more themed card:
        // color: lightRedBackground,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
              color: primaryRed.withOpacity(0.1), // Subtle red shadow
              blurRadius: 6,
              offset: Offset(0, 3)
          )
        ],
        // border: Border.all(color: primaryRed.withOpacity(0.2)), // Optional: light red border
      ),
      child: Row(
        children: [
          // Icon container
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: info.color.withOpacity(0.1), // Uses the color from ContactInfo (now red)
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(info.icon, color: info.color, size: 24), // Uses color from ContactInfo
          ),
          SizedBox(width: 16),

          // Contact details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                    info.title,
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: darkText)
                ),
                SizedBox(height: 4),
                Text(
                    info.value,
                    style: TextStyle(fontSize: 14, color: subtleText)
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Contact info data model - unchanged, but its instances will use red theme colors
class ContactInfo {
  final IconData icon;
  final String title;
  final String value;
  final Color color; // This color will now be a shade of red from our theme

  ContactInfo(this.icon, this.title, this.value, this.color);
}

