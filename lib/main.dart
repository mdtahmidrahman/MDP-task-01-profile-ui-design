import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile UI Design',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const ProfilePage(title: 'User Profile'),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key, required this.title});

  final String title;

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // Theme control state
  bool isDarkMode = true;

  // Follow button control state
  bool isFollowing = false;
  int baseFollowers = 964;

  void _showNotification(
    BuildContext context,
    String message,
    Color accentColor,
  ) {
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: TextStyle(
            color: isDarkMode ? Colors.black : Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: accentColor,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = isDarkMode ? Colors.black : const Color(0xFFF5F6F8);
    final Color cardColor = isDarkMode ? const Color(0xFF121212) : Colors.white;
    final Color textColor = isDarkMode ? const Color(0xFFECECEC) : const Color(0xFF1E293B);
    final Color subTextColor = isDarkMode ? const Color(0xFF9E9E9E) : const Color(0xFF64748B);
    final Color accentColor = isDarkMode ? const Color(0xFFFFA000) : const Color(0xFFD97706);
    final Color dividerColor = isDarkMode ? const Color(0xFF2C2C2C) : const Color(0xFFE2E8F0);
    final Color buttonColor = isDarkMode ? const Color(0xFF1A1A1A) : const Color(0xFFE2E8F0);

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: cardColor,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          "Profile",
          style: TextStyle(
            color: textColor,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        actions: [
          // Dark/Light Mode toggle button using setState()
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              icon: Icon(
                isDarkMode ? Icons.wb_sunny_rounded : Icons.nightlight_round,
                color: accentColor,
              ),
              tooltip: "Switch Theme",
              onPressed: () {
                setState(() {
                  isDarkMode = !isDarkMode;
                });
                _showNotification(
                  context,
                  isDarkMode ? "Switched to Dark Mode" : "Switched to Light Mode",
                  accentColor,
                );
              },
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover Photo & Profile Picture Stack
            Stack(
              clipBehavior: Clip.none,
              alignment: Alignment.center,
              children: [
                // Cover photo container
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: isDarkMode ? Colors.grey[900] : Colors.grey[300],
                  ),
                  child: ClipRRect(
                    child: Image.asset(
                      'assets/cover.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: isDarkMode ? [const Color(0xFF37251B), const Color(0xFF0F0B08), Colors.black,] :
                                    [const Color(0xFFFFE3B3), const Color(0xFFFFD194), const Color(0xFFFFB75E),],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),

                // Avatar overlay
                Positioned(
                  bottom: -50,
                  left: 16,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: backgroundColor, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: CircleAvatar(
                      radius: 54,
                      backgroundColor: cardColor,
                      child: ClipOval(
                        child: Image.asset(
                          'assets/profile.jpg',
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.person_rounded,
                              size: 54,
                              color: accentColor,
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(width: 128),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 12),
                        Text("Md. Tahmid Rahman",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text("Software Engineering Student",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: accentColor,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Action Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  // Follow Action Button - Updates UI with setState()
                  Expanded(
                    child: Container(
                      height: 46,
                      decoration: BoxDecoration(
                        color: isFollowing ? buttonColor : accentColor,
                        borderRadius: BorderRadius.circular(8),
                        border: isFollowing ? Border.all(color: dividerColor, width: 1.5) : null,
                      ),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            isFollowing = !isFollowing;
                          });
                          _showNotification(
                            context,
                            isFollowing ? "You are now following Tahmid" : "Unfollowed Tahmid",
                            accentColor,
                          );
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(isFollowing ? Icons.done : Icons.person_add_alt_1,
                                color: isFollowing ? textColor : (isDarkMode ? Colors.black : Colors.white),
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Text(isFollowing ? "Following" : "Follow",
                                style: TextStyle(color: isFollowing ? textColor : (isDarkMode ? Colors.black : Colors.white),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),

                  // Message Action Button
                  Expanded(
                    child: Container(
                      height: 46,
                      decoration: BoxDecoration(
                        color: buttonColor,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: dividerColor, width: 1),
                      ),
                      child: InkWell(
                        onTap: () {
                          _showNotification(
                            context,
                            "Direct message feature coming soon!",
                            accentColor,
                          );
                        },
                        borderRadius: BorderRadius.circular(8),
                        child: Center(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.chat_bubble_outline_rounded,
                                color: textColor,
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Text("Message",
                                style: TextStyle(
                                  color: textColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),

                  // Call/Contact button
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: buttonColor,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: dividerColor, width: 1),
                    ),
                    child: InkWell(
                      onTap: () {
                        _showNotification(
                          context,
                          "Contact call initiated (+880-19XX-XXXXXX)",
                          accentColor,
                        );
                      },
                      borderRadius: BorderRadius.circular(8),
                      child: Center(
                        child: Icon(
                          Icons.phone_outlined,
                          color: textColor,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Statistics Dashboard
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: dividerColor, width: 1),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Text("16",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text("Projects",
                            style: TextStyle(
                              fontSize: 12,
                              color: subTextColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Stats divider
                    Container(width: 1, height: 30, color: dividerColor),

                    Expanded(
                      child: Column(
                        children: [
                          Text("${baseFollowers + (isFollowing ? 1 : 0)}",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text("Followers",
                            style: TextStyle(
                              fontSize: 12,
                              color: subTextColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Stats divider
                    Container(width: 1, height: 30, color: dividerColor),

                    Expanded(
                      child: Column(
                        children: [
                          Text("2+ Years",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text("Experience",
                            style: TextStyle(
                              fontSize: 12,
                              color: subTextColor,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // About Me
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: dividerColor, width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.face_unlock_rounded,
                          size: 18,
                          color: accentColor,
                        ),
                        const SizedBox(width: 8),
                        Text("About Me",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text("Aspiring Software Engineer passionate about crafting beautiful mobile apps and elegant backend services. Currently focused on building responsive layouts in Flutter and mastering modern systems design.",
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.5,
                        color: textColor.withValues(alpha: 0.85),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Profile Details Section Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: dividerColor, width: 1),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.badge_outlined,
                              size: 18,
                              color: accentColor,
                            ),
                            const SizedBox(width: 8),
                            Text("Personal Details",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: textColor,
                              ),
                            ),
                          ],
                        ),
                        Icon(
                          Icons.edit_outlined,
                          size: 16,
                          color: subTextColor,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    _buildDetailItem(
                      icon: Icons.email_outlined,
                      label: "Email",
                      value: "mdtahmidr@gmail.com",
                      textColor: textColor,
                      subTextColor: subTextColor,
                      accentColor: accentColor,
                    ),

                    _buildDetailItem(
                      icon: Icons.fingerprint_rounded,
                      label: "Student ID",
                      value: "232-134-039",
                      textColor: textColor,
                      subTextColor: subTextColor,
                      accentColor: accentColor,
                    ),

                    _buildDetailItem(
                      icon: Icons.school_outlined,
                      label: "Department",
                      value: "Software Engineering",
                      textColor: textColor,
                      subTextColor: subTextColor,
                      accentColor: accentColor,
                    ),

                    _buildDetailItem(
                      icon: Icons.layers_outlined,
                      label: "Batch",
                      value: "5th",
                      textColor: textColor,
                      subTextColor: subTextColor,
                      accentColor: accentColor,
                    ),

                    _buildDetailItem(
                      icon: Icons.location_on_outlined,
                      label: "Current City",
                      value: "Sylhet, Bangladesh",
                      textColor: textColor,
                      subTextColor: subTextColor,
                      accentColor: accentColor,
                    ),

                    _buildDetailItem(
                      icon: Icons.account_balance_outlined,
                      label: "Institution",
                      value: "Metropolitan University Bangladesh",
                      isLast: true,
                      textColor: textColor,
                      subTextColor: subTextColor,
                      accentColor: accentColor,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailItem({
    required IconData icon,
    required String label,
    required String value,
    required Color textColor,
    required Color subTextColor,
    required Color accentColor,
    bool isLast = false,
  }) {
    return Column(
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isDarkMode ? const Color(0xFF1E1E1E) : const Color(0xFFF1F5F9),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 18, color: accentColor),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: subTextColor,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: textColor,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (!isLast)
          Padding(
            padding: const EdgeInsets.only(left: 40.0),
            child: Divider(
              height: 20,
              thickness: 1,
              color: isDarkMode ? const Color(0xFF2C2C2C) : const Color(0xFFF1F5F9),
            ),
          ),
      ],
    );
  }
}