import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:rickandmorty/consrants.dart'; // تأكد من مسار الملف الصحيح عندك

class PaginationBar extends StatelessWidget {
  final int currentPage;
  final int totalPages;
  final Function(int) onPageChanged;

  const PaginationBar({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
  });

  @override
  Widget build(BuildContext context) {
    // استخدام الألوان من ملف الـ Constants الخاص بك
    final Color primaryColor = Constants.portalGreen;
    final Color bgColor = Constants.spaceBlue;

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: bgColor.withValues(alpha: 0.9), // استخدام لون الفضاء الخلفي
        border: Border(
          top: BorderSide(color: primaryColor.withValues(alpha: 0.2), width: 0.5),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // زرار الرجوع (دائرة مفرغة)
          _buildCircularArrow(
            icon: Icons.chevron_left_rounded,
            isEnabled: currentPage > 1,
            onTap: () => onPageChanged(currentPage - 1),
            color: primaryColor,
          ),

          const SizedBox(width: 24),

          // الكبسولة الوسطى (التصميم اللي في الصورة)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  primaryColor,
                  bgColor,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: primaryColor.withValues(alpha: 0.4),
                  blurRadius: 12,
                  spreadRadius: 5,
                  offset: const Offset(0, 0),
                ),
              ],
            ),
            child: Text(
              '$currentPage / $totalPages',
              style: GoogleFonts.orbitron(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white, // أسود عشان يظهر بوضوح فوق الأخضر الفسفوري
              ),
            ),
          ),

          const SizedBox(width: 24),

          // زرار التالي (دائرة مفرغة)
          _buildCircularArrow(
            icon: Icons.chevron_right_rounded,
            isEnabled: currentPage < totalPages,
            onTap: () => onPageChanged(currentPage + 1),
            color: primaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildCircularArrow({
    required IconData icon,
    required bool isEnabled,
    required VoidCallback onTap,
    required Color color,
  }) {
    return GestureDetector(
      onTap: isEnabled ? onTap : null,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 300),
        opacity: isEnabled ? 1.0 : 0.3,
        child: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: color,
              width: 2,
            ),
          ),
          child: Icon(
            icon,
            color: color,
            size: 30,
          ),
        ),
      ),
    );
  }
}