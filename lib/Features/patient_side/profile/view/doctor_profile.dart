import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool darkMode = false;
  bool emailNotifications = true;
  bool emergencyAlerts = true;
  bool medicationReminders = true;
  bool patientMessages = true;

  final fullNameController = TextEditingController(text: 'Dr. Sarah Mitchell');
  final emailController = TextEditingController(text: 'sarah.mitchell@hospital.com');
  final specialtyController = TextEditingController(text: 'Cardiologist');
  final phoneController = TextEditingController(text: '+1 (555) 123-4567');
  final licenseController = TextEditingController(text: 'MD123456');

  String language = 'English';
  String timeZone = 'UTC-5 (Eastern Time)';

  void handleSaveSettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Settings saved successfully!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile Settings
            buildCard(
              title: 'Profile Settings',
              icon: Icons.person,
              child: Column(
                children: [
                  buildTextField('Full Name', fullNameController),
                  buildTextField('Email', emailController, keyboardType: TextInputType.emailAddress),
                  buildTextField('Specialty', specialtyController),
                  buildTextField('Phone Number', phoneController, keyboardType: TextInputType.phone),
                  buildTextField('Medical License', licenseController),
                ],
              ),
            ),
            SizedBox(height: 16),

            // Notification Preferences
            buildCard(
              title: 'Notification Preferences',
              icon: Icons.notifications,
              child: Column(
                children: [
                  buildSwitchTile('Email Notifications', 'Receive email updates about patients', emailNotifications, (val) {
                    setState(() => emailNotifications = val);
                  }),
                  buildSwitchTile('Emergency Alerts', 'Get notified of critical patient alerts', emergencyAlerts, (val) {
                    setState(() => emergencyAlerts = val);
                  }),
                  buildSwitchTile('Medication Reminders', 'Alerts for missed patient medications', medicationReminders, (val) {
                    setState(() => medicationReminders = val);
                  }),
                  buildSwitchTile('Patient Messages', 'Notifications for new patient messages', patientMessages, (val) {
                    setState(() => patientMessages = val);
                  }),
                ],
              ),
            ),
            SizedBox(height: 16),

            // Change Password
            // buildCard(
            //   title: 'Change Password',
            //   icon: Icons.lock,
            //   child: Column(
            //     children: [
            //       buildPasswordField('Current Password'),
            //       buildPasswordField('New Password'),
            //       buildPasswordField('Confirm New Password'),
            //       SizedBox(height: 8),
            //       ElevatedButton(
            //         onPressed: () {},
            //         child: Text('Update Password'),
            //         style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 48)),
            //       ),
            //     ],
            //   ),
            // ),
            // SizedBox(height: 16),

            // Appearance
            // buildCard(
            //   title: 'Appearance',
            //   icon: Icons.palette,
            //   child: Column(
            //     children: [
            //       buildSwitchTile('Dark Mode', 'Toggle dark mode theme', darkMode, (val) {
            //         setState(() => darkMode = val);
            //       }),
            //       SizedBox(height: 8),
            //       buildDropdown('Language', ['English', 'Spanish', 'French', 'German'], language, (val) {
            //         setState(() => language = val!);
            //       }),
            //       SizedBox(height: 8),
            //       buildDropdown('Time Zone', [
            //         'UTC-5 (Eastern Time)',
            //         'UTC-6 (Central Time)',
            //         'UTC-7 (Mountain Time)',
            //         'UTC-8 (Pacific Time)',
            //       ], timeZone, (val) {
            //         setState(() => timeZone = val!);
            //       }),
            //     ],
            //   ),
            // ),

            // Save Button
            ElevatedButton.icon(
              onPressed: handleSaveSettings,
              icon: Icon(Icons.save),
              label: Text('Save All Settings'),
              style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 48)),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCard({required String title, required IconData icon, required Widget child}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.blue),
                SizedBox(width: 8),
                Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ],
            ),
            Divider(height: 20, thickness: 1),
            child,
          ],
        ),
      ),
    );
  }

  Widget buildTextField(String label, TextEditingController controller, {TextInputType? keyboardType}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Widget buildPasswordField(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextField(
        obscureText: true,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
    );
  }

  Widget buildSwitchTile(String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return SwitchListTile(
      title: Text(title),
      subtitle: Text(subtitle),
      value: value,
      onChanged: onChanged,
      activeColor: Colors.blue,
      contentPadding: EdgeInsets.zero,
    );
  }

  Widget buildDropdown(String label, List<String> options, String currentValue, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontWeight: FontWeight.w600)),
        SizedBox(height: 4),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade400),
            borderRadius: BorderRadius.circular(8),
            color: Colors.white,
          ),
          child: DropdownButton<String>(
            value: currentValue,
            isExpanded: true,
            underline: SizedBox(),
            onChanged: onChanged,
            items: options.map((e) => DropdownMenuItem(child: Text(e), value: e)).toList(),
          ),
        ),
      ],
    );
  }
}