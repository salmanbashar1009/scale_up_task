import 'package:flutter/material.dart';


final List categoryChipList = ["All","Action","Anime","Sci fi","Thriller"];

class CategoryChip extends StatelessWidget {
  final String label;

  const CategoryChip({super.key, required this.label,});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color:Color(0xFF221821),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: Colors.white,
          fontSize: 14,
        ),
      ),
    );
  }
}