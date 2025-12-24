import 'package:flutter/material.dart';

class Mycalc extends StatelessWidget {
  final String firstName;
  final String lastName;
  final String age;
  final String weight;
  final String height;
  final String gender;

  const Mycalc({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.age,
    required this.weight,
    required this.height,
    required this.gender,
  });

  @override
  Widget build(BuildContext context) {
    double w = double.tryParse(weight) ?? 0;
    double h = double.tryParse(height) ?? 0;
    double bmi = 0;

    if (h > 0) {
      double heightInMeters = h / 100;
      bmi = w / (heightInMeters * heightInMeters);
    }

    String getBmiStatus(double bmiValue) {
      if (bmiValue >= 30) return "อ้วนมาก (ระดับ 3)";
      if (bmiValue >= 25) return "อ้วน (ระดับ 2)";
      if (bmiValue >= 23) return "น้ำหนักเกิน (ระดับ 1)";
      if (bmiValue >= 18.5) return "ปกติ สุขภาพดี";
      return "น้ำหนักน้อยกว่าเกณฑ์";
    }

    Color getStatusColor(double bmiValue) {
      if (bmiValue >= 30) return Colors.red[900]!;
      if (bmiValue >= 25) return Colors.orange[800]!;
      if (bmiValue >= 23) return Colors.orange[400]!;
      if (bmiValue >= 18.5) return Colors.green[600]!;
      return Colors.blue[600]!;
    }

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Health Analysis", style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        elevation: 0,
        foregroundColor: Colors.white,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.blueAccent, Colors.lightBlue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.blueAccent.shade700,
              Colors.blue.shade50,
            ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.9),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 5))
                      ],
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.blueAccent.withOpacity(0.1),
                          child: Icon(
                            gender == 'Male' ? Icons.male : Icons.female,
                            size: 35,
                            color: Colors.blueAccent,
                          ),
                        ),
                        const SizedBox(width: 15),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "$firstName $lastName",
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87),
                            ),
                            Text(
                              "อายุ $age ปี • ${gender == 'Male' ? 'เพศชาย' : 'เพศหญิง'}",
                              style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 220,
                        height: 220,
                        child: CircularProgressIndicator(
                          value: (bmi / 40).clamp(0, 1),
                          strokeWidth: 12,
                          backgroundColor: Colors.white.withOpacity(0.3),
                          color: getStatusColor(bmi),
                        ),
                      ),
                      Column(
                        children: [
                          const Text("BMI Value", style: TextStyle(fontSize: 16, color: Colors.blueGrey)),
                          Text(
                            bmi.toStringAsFixed(1),
                            style: TextStyle(
                              fontSize: 65,
                              fontWeight: FontWeight.w900,
                              color: getStatusColor(bmi),
                              letterSpacing: -2,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    decoration: BoxDecoration(
                      color: getStatusColor(bmi),
                      borderRadius: BorderRadius.circular(50),
                      boxShadow: [
                        BoxShadow(
                          color: getStatusColor(bmi).withOpacity(0.4),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        )
                      ],
                    ),
                    child: Text(
                      getBmiStatus(bmi),
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.lightbulb_outline, color: Colors.orange, size: 30),
                        const SizedBox(height: 10),
                        const Text(
                          "“สุขภาพดีไม่มีขาย ถ้าอยากได้ต้องทำเอง”",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            fontStyle: FontStyle.italic,
                            color: Colors.blueGrey,
                          ),
                        ),
                        const Divider(height: 30),
                        _buildInfoRow(Icons.monitor_weight_outlined, "Weight", "$weight kg"),
                        const SizedBox(height: 10),
                        _buildInfoRow(Icons.height, "Height", "$height cm"),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.blueAccent,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      elevation: 0,
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.arrow_back_ios, size: 16),
                        SizedBox(width: 8),
                        Text("ย้อนกลับ", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Icon(icon, size: 20, color: Colors.grey),
            const SizedBox(width: 10),
            Text(label, style: const TextStyle(color: Colors.grey, fontSize: 16)),
          ],
        ),
        Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ],
    );
  }
}