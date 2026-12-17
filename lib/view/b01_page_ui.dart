import 'package:flutter/material.dart';
import 'b02_page_ui.dart';
import 'b03_page_ui.dart';

class B01PageUI extends StatefulWidget {
  const B01PageUI({super.key});

  @override
  State<B01PageUI> createState() => _B01PageUIState();
}

class _B01PageUIState extends State<B01PageUI> {
  static const Color _bluePrimary = Color(0xFF1D44C4);
  static const Color _softBlueAccent = Color(0xFFEDF2FC);
  static const Color _headingColor = Color(0xFF222222);
  static const Color _bodyColor = Color(0xFF4A4A4A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // ลวดลายพื้นหลังโทนฟ้าอ่อนจางๆ ตามแบบ
          Positioned(
            top: -90,
            right: -90,
            child: Container(
              width: 300,
              height: 300,
              decoration: const BoxDecoration(
                color: _softBlueAccent,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Positioned(
            top: -120,
            left: -110,
            child: Container(
              width: 340,
              height: 340,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: _softBlueAccent,
                  width: 1.5,
                ),
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24.0, 12.0, 24.0, 28.0),
              child: Column(
                children: [
                  // ปุ่มย้อนกลับไปหน้าก่อนหน้า
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back_ios_new, size: 20),
                      color: _headingColor,
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ),

                  // รูปภาพด้านบนจาก assets/images/img_b1.png
                  Expanded(
                    flex: 6,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Image.asset(
                        'assets/images/img_b1.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  // หัวข้อและคำอธิบายตรงกลาง
                  Expanded(
                    flex: 3,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'Discover Your\nDream Job here',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 30,
                            height: 1.22,
                            fontWeight: FontWeight.w800,
                            color: _bluePrimary,
                          ),
                        ),
                        SizedBox(height: 14),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.0),
                          child: Text(
                            'Explore all the existing job roles based on your\n'
                            'interest and study major',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13.5,
                              height: 1.4,
                              color: _bodyColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // ปุ่ม Login และ Register ด้านล่าง
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 54,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const B02PageUI(),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: _bluePrimary,
                              foregroundColor: Colors.white,
                              elevation: 6,
                              shadowColor: _bluePrimary.withValues(alpha: 0.45),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Login',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 54,
                          child: TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const B03PageUI(),
                                ),
                              );
                            },
                            style: TextButton.styleFrom(
                              foregroundColor: _headingColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text(
                              'Register',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}