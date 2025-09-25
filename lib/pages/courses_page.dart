import 'package:flutter/material.dart';

// Data Model for a Course
class CourseItemData {
  final String title;
  final String description;
  final String imageUrl; // URL for the course image
  final IconData icon;   // An icon for the course

  CourseItemData({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.icon,
  });
}

// courses_page.dart (continued)

class CoursesPage extends StatelessWidget {
  // --- Red Theme Colors (consistent with other pages) ---
  static final Color primaryRed = Colors.red[700]!;
  static final Color accentRed = Colors.redAccent;
  static final Color lightRedBackground = Colors.red[50]!;
  static final Color textOnPrimary = Colors.white;
  static final Color darkText = Colors.black87;
  static final Color subtleText = Colors.grey[700]!;

  // --- List of Courses ---
  final List<CourseItemData> courses = [
    CourseItemData(
      title: 'Information Technology',
      description: 'Explore the world of computers, software development, networking, and cybersecurity. Prepare for a dynamic career in the tech industry.',
      imageUrl: 'https://images.pexels.com/photos/3861964/pexels-photo-3861964.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1', // Replace with actual relevant image URL
      icon: Icons.computer,
    ),
    CourseItemData(
      title: 'Accountancy',
      description: 'Master the principles of accounting, financial reporting, auditing, and taxation. Build a foundation for a career as a CPA or financial professional.',
      imageUrl: 'https://images.pexels.com/photos/7567434/pexels-photo-7567434.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1', // Replace with actual relevant image URL
      icon: Icons.account_balance_wallet,
    ),
    CourseItemData(
      title: 'Education',
      description: 'Inspire future generations by learning the art and science of teaching, curriculum development, and educational psychology.',
      imageUrl: 'https://images.pexels.com/photos/4145153/pexels-photo-4145153.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1', // Replace with actual relevant image URL
      icon: Icons.school,
    ),
    CourseItemData(
      title: 'Marketing',
      description: 'Learn strategies for market research, branding, digital marketing, advertising, and consumer behavior to drive business growth.',
      imageUrl: 'https://images.pexels.com/photos/6476582/pexels-photo-6476582.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1', // Replace with actual relevant image URL
      icon: Icons.campaign,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    const double maxContentWidth = 900; // Max width for the content area

    return Scaffold(
      appBar: AppBar(
        title: Text('Our Courses'),
        backgroundColor: primaryRed,
        foregroundColor: textOnPrimary,
        centerTitle: true,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxContentWidth),
          child: ListView.builder(
            padding: EdgeInsets.all(16.0),
            itemCount: courses.length,
            itemBuilder: (context, index) {
              return _buildCourseCard(courses[index]);
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCourseCard(CourseItemData course) {
    return Card(
      elevation: 4.0,
      margin: EdgeInsets.symmetric(vertical: 12.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
        // side: BorderSide(color: primaryRed.withOpacity(0.3), width: 1), // Optional border
      ),
      color: lightRedBackground, // Light red background for the card
      clipBehavior: Clip.antiAlias, // Ensures image respects rounded corners
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 200, // Fixed height for the image
            child: Image.network(
              course.imageUrl,
              fit: BoxFit.cover,
              loadingBuilder: (BuildContext context, Widget child, ImageChunkEvent? loadingProgress) {
                if (loadingProgress == null) return child;
                return Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(primaryRed),
                    value: loadingProgress.expectedTotalBytes != null
                        ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                        : null,
                  ),
                );
              },
              errorBuilder: (context, error, stackTrace) => Container(
                color: Colors.grey[300],
                child: Icon(Icons.broken_image, size: 80, color: subtleText),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(course.icon, color: primaryRed, size: 28),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        course.title,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: primaryRed,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 12),
                Text(
                  course.description,
                  style: TextStyle(
                    fontSize: 15,
                    color: darkText, // Using darkText for readability on lightRedBackground
                    height: 1.5,
                  ),
                ),
                SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    icon: Icon(Icons.arrow_forward, size: 18),
                    label: Text('Learn More'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryRed,
                      foregroundColor: textOnPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                    ),
                    onPressed: () {
                      // TODO: Implement navigation to a detailed page for this course
                      // Or show a dialog with more info
                      print('Learn More about ${course.title}');
                    },
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}

