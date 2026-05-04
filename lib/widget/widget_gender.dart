import 'package:flutter/material.dart';

class WidgetGender extends StatelessWidget {
  final IconData iconData;
  final String gender;
  final Function() hanlde;
  final bool choosed;

  const WidgetGender({
    super.key,
    required this.iconData,
    required this.gender,
    required this.choosed,
    required this.hanlde,
  });

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: hanlde,
        child: Container(
          height: 180, // Thu nhỏ chiều cao một chút để thẻ trông cân đối hơn
          decoration: BoxDecoration(
            // Nền trắng nếu chưa chọn, nền hồng nhạt nếu được chọn
            color: choosed ? Colors.pink[50] : Colors.white,
            borderRadius: BorderRadius.circular(20),
            // Thêm viền hồng khi được chọn
            border: Border.all(
              color: choosed ? Colors.pink[300]! : Colors.transparent,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.pink.withOpacity(0.15),
                blurRadius: 15,
                spreadRadius: 2,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                iconData,
                // Phân biệt màu sắc nhẹ nhàng: Nam màu xanh pastel, Nữ màu hồng
                color: gender == "Male"
                    ? (choosed ? Colors.blue[400] : Colors.blue[200])
                    : (choosed ? Colors.pinkAccent : Colors.pink[200]),
                size: 80, // Thu nhỏ icon một chút cho tinh tế
              ),
              const SizedBox(height: 10),
              Text(
                gender,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  // Chữ đậm màu lên khi được chọn
                  color: choosed ? Colors.pink[800] : Colors.pink[300],
                  fontSize: 20,
                  letterSpacing: 1.2,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}