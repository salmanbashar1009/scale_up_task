import 'package:flutter/material.dart';

class FilterBar extends StatelessWidget {
  const FilterBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: TextFormField(
            decoration: InputDecoration(
              hintText: 'Search',
              hintStyle: TextStyle(color: Colors.grey),
              border: InputBorder.none,
              // Removes the default border
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
                borderSide:
                BorderSide(color: Color(0xFF888A8F), width: 1.0),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(24),
                borderSide:
                BorderSide(color: Color(0xFF888A8F), width: 1.5),
              ),
            ),
          ),
        ),
        SizedBox(
          width: 16,
        ),
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
              color: Color(0xFF888A8F),
              borderRadius: BorderRadius.circular(8)),
          child: Image.asset(
            "assets/images/filter.png",
            width: 24,
            height: 24,
          ),
        ),
      ],
    );
  }
}
