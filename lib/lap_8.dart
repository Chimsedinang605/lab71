import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:lab8_1/score_screen.dart';
import 'package:lab8_1/widget/widget_choose_number.dart';
import 'package:lab8_1/widget/widget_gender.dart';
import 'package:lab8_1/widget/widget_height.dart';

class Lap8 extends StatefulWidget {
  const Lap8({super.key});

  @override
  State<Lap8> createState() => _Lap8State();
}

class _Lap8State extends State<Lap8> {
  int _choose = 1; // Đổi mặc định sang 1 (Female) cho hợp concept nữ tính 🎀

  int _weight = 50; // Mức cân nặng và chiều cao khởi điểm hợp lý hơn
  int _height = 160;
  int _age = 20;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true, // Cho phép nền tràn lên thanh AppBar
      appBar: AppBar(
        backgroundColor: Colors.transparent, // Trong suốt
        elevation: 0,
        centerTitle: true,
        title: Text(
          "BMI CALCULATOR",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.pink[800], // Màu chữ hồng đậm
            letterSpacing: 1.5,
          ),
        ),
      ),
      // Dùng Gradient làm nền cho toàn bộ màn hình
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
        child: SafeArea( // Dùng SafeArea để content không bị lẹm vào tai thỏ
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
            child: ListView(
              physics: const BouncingScrollPhysics(), // Hiệu ứng cuộn mượt mà kiểu iOS
              children: [
                Row(
                  children: [
                    Expanded(
                      child: WidgetGender(
                        iconData: Icons.male,
                        gender: "Male",
                        choosed: _choose == 0,
                        hanlde: () {
                          setState(() {
                            _choose = 0;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: WidgetGender(
                        iconData: Icons.female,
                        gender: "Female",
                        choosed: _choose == 1,
                        hanlde: () {
                          setState(() {
                            _choose = 1;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                WidgetHeight(
                  height: _height,
                  hanlde: (value) {
                    setState(() {
                      _height = value;
                    });
                  },
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: WidgetChooseNumber(
                        title: "Weight",
                        number: _weight,
                        add: () {setState(() {_weight++;});},
                        mul: () {setState(() {_weight--;});},
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: WidgetChooseNumber(
                        title: "Age",
                        number: _age,
                        add: () {setState(() {_age++;});},
                        mul: () {setState(() {_age--;});},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),

                // Nút tính toán nữ tính, bo tròn điệu đà
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink[300], // Nút màu hồng
                    foregroundColor: Colors.white, // Chữ và Icon màu trắng
                    elevation: 5,
                    shadowColor: Colors.pink.withOpacity(0.4),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30), // Bo tròn thành hình viên thuốc
                    ),
                  ),
                  icon: const Icon(
                    Icons.favorite, // Thay icon mũi tên cứng nhắc bằng trái tim xinh xắn
                    size: 28,
                  ),
                  onPressed: () async {
                    await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ScoreScreen(age: _age, bmiScore: calculateBmi()),
                        )
                    );
                  },
                  label: const Text(
                    "CALCULATE",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      letterSpacing: 1.2,
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  double calculateBmi() {
    return _weight / pow(_height / 100, 2);
  }
}