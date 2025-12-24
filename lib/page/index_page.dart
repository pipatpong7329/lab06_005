import 'package:flutter/material.dart';
import 'bmi_page.dart';
import 'package:flutter/services.dart';

class Myindex extends StatefulWidget {
  const Myindex({super.key});

  @override
  State<Myindex> createState() => _MyindexState();
}

class _MyindexState extends State<Myindex> {
  final _formkey = GlobalKey<FormState>();
  
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _heightController = TextEditingController();

  
  double _currentAge = 25.0; 
  String _gender = '';

  Widget _buildFieldTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 15, 
          fontWeight: FontWeight.w600, 
          color: Colors.blueGrey
        ),
      ),
    );
  }

  InputDecoration _buildInputDecoration(String hint, IconData icon) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: Icon(icon, color: Colors.blueAccent),
      filled: true,
      fillColor: Colors.grey[50],
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.grey[200]!, width: 1),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.blueAccent, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FD),
      appBar: AppBar(
        title: const Text(
          "BMI Calculator",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.2),
        ),
        centerTitle: true,
        elevation: 0,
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
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              const SizedBox(height: 20),
              const Icon(Icons.monitor_weight_outlined, size: 60, color: Colors.blueAccent),
              const Text(
                "วิเคราะห์สุขภาพของคุณ",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.blueGrey),
              ),
              const SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Card(
                  elevation: 8,
                  shadowColor: Colors.black12,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: _formkey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildFieldTitle("ข้อมูลส่วนบุคคล"),
                          TextFormField(
                            controller: _firstNameController,
                            decoration: _buildInputDecoration("ชื่อจริง", Icons.person_rounded),
                            validator: (value) => value!.isEmpty ? "กรุณากรอกชื่อ" : null,
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _lastNameController,
                            decoration: _buildInputDecoration("นามสกุล", Icons.badge_outlined),
                            validator: (value) => value!.isEmpty ? "กรุณากรอกนามสกุล" : null,
                          ),
                          const SizedBox(height: 12),
                          
                          // ส่วนของ อายุ และ เพศ
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 3,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildFieldTitle("อายุ: ${_currentAge.toInt()} ปี"),
                                    SliderTheme(
                                      data: SliderTheme.of(context).copyWith(
                                        activeTrackColor: Colors.blueAccent,
                                        inactiveTrackColor: Colors.blue[50],
                                        thumbColor: Colors.blueAccent,
                                        overlayColor: Colors.blueAccent.withOpacity(0.2),
                                        valueIndicatorShape: const PaddleSliderValueIndicatorShape(),
                                        valueIndicatorColor: Colors.blueAccent,
                                        valueIndicatorTextStyle: const TextStyle(color: Colors.white),
                                      ),
                                      child: Slider(
                                        value: _currentAge,
                                        min: 1,
                                        max: 100,
                                        divisions: 99,
                                        label: _currentAge.round().toString(),
                                        onChanged: (value) {
                                          setState(() => _currentAge = value);
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildFieldTitle("เลือกเพศ"),
                                    Wrap(
                                      spacing: 8,
                                      children: [
                                        ChoiceChip(
                                          label: const Text("ชาย"),
                                          selected: _gender == 'Male',
                                          onSelected: (s) => setState(() => _gender = 'Male'),
                                          selectedColor: Colors.blue[100],
                                        ),
                                        ChoiceChip(
                                          label: const Text("หญิง"),
                                          selected: _gender == 'Female',
                                          onSelected: (s) => setState(() => _gender = 'Female'),
                                          selectedColor: Colors.pink[100],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          
                          const Divider(height: 40),
                          _buildFieldTitle("สัดส่วนร่างกาย"),
                          TextFormField(
                            controller: _weightController,
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                            inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'(^\d*\.?\d*)'))],
                            decoration: _buildInputDecoration("น้ำหนัก (กก.)", Icons.scale_rounded),
                            validator: (value) => value!.isEmpty ? "กรุณากรอกน้ำหนัก" : null,
                          ),
                          const SizedBox(height: 12),
                          TextFormField(
                            controller: _heightController,
                            keyboardType: TextInputType.number,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                            decoration: _buildInputDecoration("ส่วนสูง (ซม.)", Icons.height_rounded),
                            validator: (value) => value!.isEmpty ? "กรุณากรอกส่วนสูง" : null,
                          ),
                          const SizedBox(height: 40),
                          
                          // ปุ่มคำนวณ
                          Container(
                            width: double.infinity,
                            height: 60,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(15),
                              gradient: const LinearGradient(
                                colors: [Colors.blueAccent, Colors.blue],
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.blueAccent.withOpacity(0.3),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                )
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: () {
                                if (_formkey.currentState!.validate()) {
                                  if (_gender.isEmpty) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(content: Text('กรุณาเลือกเพศก่อนดำเนินการ')),
                                    );
                                    return;
                                  }
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => Mycalc(
                                        firstName: _firstNameController.text,
                                        lastName: _lastNameController.text,
                                        age: _currentAge.toInt().toString(), // ส่งค่าอายุจาก Slider
                                        weight: _weightController.text,
                                        height: _heightController.text,
                                        gender: _gender,
                                      ),
                                    ),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                              ),
                              child: const Text(
                                "คำนวณ BMI",
                                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}