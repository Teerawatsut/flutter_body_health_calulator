import 'package:flutter/material.dart';

class BmrUi extends StatefulWidget {
  const BmrUi({super.key});

  @override
  State<BmrUi> createState() => _BmrUiState();
}

class _BmrUiState extends State<BmrUi> {
  // ตัวแปรเพศ
  String gender = 'ชาย';

  // Controller
  final TextEditingController wCtrl = TextEditingController();
  final TextEditingController hCtrl = TextEditingController();
  final TextEditingController aCtrl = TextEditingController();

  // ค่า BMR
  String showBmrValue = '0.00';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('BMR Calculator')),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                'คำนวณ BMR',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),

              Image.asset(
                'assets/images/bmr.png',
                width: 120,
              ),

              const SizedBox(height: 20),

              // เลือกเพศ
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => setState(() => gender = 'ชาย'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            gender == 'ชาย' ? Colors.blue : Colors.grey,
                      ),
                      child: const Text('ชาย'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => setState(() => gender = 'หญิง'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            gender == 'หญิง' ? Colors.pink : Colors.grey,
                      ),
                      child: const Text('หญิง'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              _buildInput('น้ำหนัก (kg.)', wCtrl),
              const SizedBox(height: 10),

              _buildInput('ส่วนสูง (cm.)', hCtrl),
              const SizedBox(height: 10),

              _buildInput('อายุ (ปี)', aCtrl),
              const SizedBox(height: 20),

              // ปุ่มคำนวณ
              ElevatedButton(
                onPressed: () {
                  if (wCtrl.text.isEmpty ||
                      hCtrl.text.isEmpty ||
                      aCtrl.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('กรุณากรอกข้อมูลให้ครบ'),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  double? w = double.tryParse(wCtrl.text);
                  double? h = double.tryParse(hCtrl.text);
                  int? a = int.tryParse(aCtrl.text);

                  if (w == null || h == null || a == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('กรุณากรอกตัวเลขให้ถูกต้อง'),
                        backgroundColor: Colors.red,
                      ),
                    );
                    return;
                  }

                  double result;

                  if (gender == 'ชาย') {
                    result = 66 + (13.7 * w) + (5 * h) - (6.8 * a);
                  } else {
                    result = 655 + (9.6 * w) + (1.8 * h) - (4.7 * a);
                  }

                  setState(() {
                    showBmrValue = result.toStringAsFixed(2);
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('คำนวณ BMR'),
              ),

              const SizedBox(height: 10),

              // ปุ่มล้าง
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    wCtrl.clear();
                    hCtrl.clear();
                    aCtrl.clear();
                    showBmrValue = '0.00';
                    gender = 'ชาย';
                  });
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('ล้างข้อมูล'),
              ),

              const SizedBox(height: 20),

              // แสดงผล
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    const Text(
                      'BMR',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      showBmrValue,
                      style: const TextStyle(
                        fontSize: 35,
                        fontWeight: FontWeight.bold,
                        color: Colors.red,
                      ),
                    ),
                    const Text('kcal/day'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(String label, TextEditingController ctrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        const SizedBox(height: 5),
        TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            hintText: 'กรอก$label',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ],
    );
  }
}
