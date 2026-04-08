import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PatientEmergencyPage extends StatefulWidget {
  const PatientEmergencyPage({super.key});

  @override
  State<PatientEmergencyPage> createState() => _PatientEmergencyPageState();
}

class _PatientEmergencyPageState extends State<PatientEmergencyPage> {
  String? selectedDoctor;
  String? selectedType;
  String? selectedSeverity;
  final TextEditingController detailsController = TextEditingController();

  final List<String> doctors = ['Dr. Sarah Mitchell', 'Dr. John Doe', 'Dr. Mary Smith'];
  final List<String> alertTypes = ['High Blood Pressure', 'Missed Medication', 'Severe Symptoms', 'Other'];
  final List<String> severityLevels = ['High', 'Medium', 'Low'];

  void sendAlert() {
    if (selectedDoctor == null || selectedType == null || selectedSeverity == null || detailsController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Emergency alert sent to $selectedDoctor: $selectedType')),
    );

    setState(() {
      selectedDoctor = null;
      selectedType = null;
      selectedSeverity = null;
      detailsController.clear();
    });
  }

  void callAmbulance() async {
    const phone = 'tel:123';
    if (await canLaunch(phone)) {
      await launch(phone);
    }
  }

  void callDoctor() {
    if (selectedDoctor == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a doctor first')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Calling $selectedDoctor via app...')),
    );

    // هنا ممكن تضيف اللوجيك للاتصال بالصوت أو الفيديو داخل التطبيق
  }

  Color severityColor(String? severity) {
    switch (severity) {
      case 'High':
        return Colors.red.shade100;
      case 'Medium':
        return Colors.orange.shade100;
      case 'Low':
        return Colors.yellow.shade100;
      default:
        return Colors.grey.shade200;
    }
  }

  Color severityTextColor(String? severity) {
    switch (severity) {
      case 'High':
        return Colors.red.shade700;
      case 'Medium':
        return Colors.orange.shade700;
      case 'Low':
        return Colors.yellow.shade800;
      default:
        return Colors.grey.shade800;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Send Emergency Alert'),
        backgroundColor: Colors.red.shade700,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // اختيار الطبيب
              Text('Select Doctor', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: selectedDoctor,
                hint: const Text('Choose your doctor'),
                items: doctors.map((doctor) {
                  return DropdownMenuItem(value: doctor, child: Text(doctor));
                }).toList(),
                onChanged: (value) => setState(() => selectedDoctor = value),
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
              const SizedBox(height: 16),

              // نوع الإنذار
              Text('Select Alert Type', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: selectedType,
                hint: const Text('Choose alert type'),
                items: alertTypes.map((type) => DropdownMenuItem(value: type, child: Text(type))).toList(),
                onChanged: (value) => setState(() => selectedType = value),
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
              const SizedBox(height: 16),

              // مستوى الخطورة
              Text('Select Severity Level', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: selectedSeverity,
                hint: const Text('Choose severity'),
                items: severityLevels.map((level) {
                  return DropdownMenuItem(
                    value: level,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: severityColor(level),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        level,
                        style: TextStyle(
                          color: severityTextColor(level),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (value) => setState(() => selectedSeverity = value),
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
              const SizedBox(height: 16),

              // تفاصيل الحالة
              Text('Details / Description', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 8),
              TextField(
                controller: detailsController,
                maxLines: 5,
                decoration: InputDecoration(
                  hintText: 'Describe your emergency...',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey.shade100,
                ),
              ),
              const SizedBox(height: 24),

              // أزرار الإرسال
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: sendAlert,
                      icon: const Icon(Icons.send),
                      label: const Text('Send to Doctor'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red.shade700,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: callDoctor,
                      icon: const Icon(Icons.phone),
                      label: const Text('Call Doctor'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade700,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: callAmbulance,
                      icon: const Icon(Icons.local_hospital),
                      label: const Text('Call Ambulance'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange.shade700,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}