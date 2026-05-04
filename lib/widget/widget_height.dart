import 'package:flutter/material.dart';

class WidgetHeight extends StatelessWidget {
  final int height;
  final Function(int value) hanlde; // Giữ nguyên tên biến của bạn để không bị lỗi ở trang main

  const WidgetHeight({super.key, required this.height, required this.hanlde});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white, // Đổi sang nền trắng tinh khôi
        borderRadius: BorderRadius.circular(20), // Bo góc mềm mại hơn
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.15), // Đổ bóng màu hồng nhạt
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            "Height",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              color: Colors.pink[300], // Chữ màu hồng nhạt nhẹ nhàng
              fontWeight: FontWeight.w600,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline, // Căn đáy cho chữ số và chữ "cm" đều nhau
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                height.toString(),
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: Colors.pink[800], // Số nổi bật với hồng đậm
                ),
              ),
              const SizedBox(width: 5),
              Text(
                "cm",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.pink[300],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          // Tạo kiểu cho thanh trượt kéo (Slider)
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: Colors.pink[300], // Màu thanh phần đã kéo
              inactiveTrackColor: Colors.pink[100], // Màu thanh phần chưa kéo
              thumbColor: Colors.pinkAccent, // Màu cục tròn để kéo
              overlayColor: Colors.pink.withOpacity(0.2), // Màu hiệu ứng tỏa ra khi bấm giữ
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12.0),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 24.0),
            ),
            child: Slider(
              min: 0,
              max: 240,
              value: height.toDouble(),
              onChanged: (value) {
                hanlde(value.toInt());
              },
            ),
          )
        ],
      ),
    );
  }
}