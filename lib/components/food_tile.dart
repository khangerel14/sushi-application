import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../models/food.dart';

class FoodTile extends StatelessWidget {
  final Food food;
  const FoodTile({super.key, required this.food});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
      ),
      margin: EdgeInsets.only(left: 25),
      padding: EdgeInsets.all(25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(food.imagePath, height: 140),

          Text(food.name, style: GoogleFonts.dmSerifDisplay(fontSize: 20)),

          SizedBox(
            width: 160,
            child: Row(
              children: [
                Text(
                  '\$' + food.price.toString(),
                  style: GoogleFonts.dmSerifDisplay(fontSize: 20),
                ),

                Icon(Icons.star, color: const Color.fromARGB(255, 230, 226, 1)),

                Text(food.rating.toString()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
