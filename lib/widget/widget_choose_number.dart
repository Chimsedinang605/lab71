import 'package:flutter/material.dart';

class WidgetChooseNumber extends StatelessWidget {
  final int number;
  final String title;
  final Function() add;
  final Function() mul; // Giữ nguyên tên biến của bạn (dù nó mang chức năng trừ)

  const WidgetChooseNumber({
    super.key,
    required this.title,
    required this.number,
    required this.add,
    required this.mul,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180, // Đồng bộ chiều cao với WidgetGender cho cân đối
      decoration: BoxDecoration(
        color: Colors.white, // Nền trắng
        borderRadius: BorderRadius.circular(20), // Bo góc 20
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.15), // Đổ bóng hồng mờ
            blurRadius: 15,
            spreadRadius: 2,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.pink[300], // Tiêu đề màu hồng nhạt
              fontSize: 20,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            number.toString(),
            style: TextStyle(
              color: Colors.pink[800], // Số liệu màu hồng đậm nổi bật
              fontSize: 45,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Nút Trừ
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.pink[200], // Nút màu hồng nhạt
                  foregroundColor: Colors.white, // Icon màu trắng
                  padding: const EdgeInsets.all(12),
                ),
                onPressed: mul,
                icon: const Icon(Icons.remove, size: 28),
              ),
              const SizedBox(width: 20),
              // Nút Cộng
              IconButton(
                style: IconButton.styleFrom(
                  backgroundColor: Colors.pink[300], // Nút màu hồng đậm hơn một chút
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(12),
                ),
                onPressed: add,
                icon: const Icon(Icons.add, size: 28),
              )
            ],
          )
        ],
      ),
    );
  }
}