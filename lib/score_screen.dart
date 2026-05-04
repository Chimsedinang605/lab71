import 'package:flutter/material.dart';
import 'package:pretty_gauge/pretty_gauge.dart';

class ScoreScreen extends StatelessWidget {
  final double bmiScore;
  final int age;

  const ScoreScreen({super.key, required this.age, required this.bmiScore});

  @override
  Widget build(BuildContext context) {
    // 1. Calculate status locally
    String bmiStatus;
    String bmiInterpretation;
    Color bmiStatusColor;

    if (bmiScore > 30) {
      bmiStatus = "Obese";
      bmiInterpretation = "Please work to reduce obesity 🌸";
      bmiStatusColor = Colors.pink;
    } else if (bmiScore >= 25) {
      bmiStatus = "Overweight";
      bmiInterpretation = "Do regular exercise & reduce the weight 🌷";
      bmiStatusColor = Colors.orange;
    } else if (bmiScore >= 18.5) {
      bmiStatus = "Normal";
      bmiInterpretation = "Enjoy, You are fit ✨";
      bmiStatusColor = Colors.green;
    } else {
      bmiStatus = "Underweight";
      bmiInterpretation = "Try to increase the weight 🎀";
      bmiStatusColor = Colors.red;
    }

    return Scaffold(
      extendBodyBehindAppBar: true, // Để Gradient phủ lên cả phần AppBar
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Nền trong suốt
        elevation: 0, // Xóa bóng mờ của AppBar
        iconTheme: IconThemeData(color: Colors.pink[800]), // Nút Back màu hồng
        title: Text(
          "BMI CALCULATOR",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.pink[800], // Chữ màu hồng đậm
            letterSpacing: 1.5,
          ),
        ),
        centerTitle: true,
      ),
      // Tạo nền Gradient nữ tính
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.pink[100]!, // Hồng phấn
              Colors.orange[50]!, // Cam đào cực nhạt
            ],
          ),
        ),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: SafeArea(
          child: SingleChildScrollView(
            child: Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
              // Thẻ trắng bo góc đổ bóng mềm mại
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30), // Bo góc tròn hơn
                boxShadow: [
                  BoxShadow(
                    color: Colors.pink.withOpacity(0.15), // Bóng mờ màu hồng
                    blurRadius: 20,
                    spreadRadius: 5,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Your Score",
                    style: TextStyle(
                      fontSize: 28,
                      color: Colors.pink[300], // Màu chữ nhẹ nhàng
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 20),
                  PrettyGauge(
                    gaugeSize: 280, // Thu nhỏ một xíu để nhìn gọn gàng hơn
                    minValue: 0,
                    maxValue: 40,
                    segments: [
                      GaugeSegment("UnderWeight", 18.5, Colors.red[300]!),
                      GaugeSegment("Normal", 6.4, Colors.green[300]!),
                      GaugeSegment("OverWeight", 5, Colors.orange[300]!),
                      GaugeSegment("Obese", 10.1, Colors.pink[300]!),
                    ],
                    valueWidget: Text(
                      bmiScore.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 45,
                        fontWeight: FontWeight.bold,
                        color: Colors.pink[800], // Số điểm nổi bật với hồng đậm
                      ),
                    ),
                    currentValue: bmiScore,
                    needleColor: Colors.pinkAccent, // Kim chỉ thị màu hồng
                  ),
                  const SizedBox(height: 10),
                  Text(
                    bmiStatus,
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: bmiStatusColor
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    bmiInterpretation,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey[700], // Đổi sang xám để dễ đọc
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 40),
                  // Nút bấm bo tròn điệu đà
                  SizedBox(
                    width: double.infinity, // Nút dài ra trông sẽ sang hơn
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pink[300], // Nút màu hồng pastel
                        padding: const EdgeInsets.symmetric(vertical: 18),
                        elevation: 5,
                        shadowColor: Colors.pink.withOpacity(0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30), // Nút dạng viên thuốc
                        ),
                      ),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      child: const Text(
                        "Re-calculate",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}