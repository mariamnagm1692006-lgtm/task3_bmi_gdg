import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class InfoUserWidget extends StatelessWidget {
  const InfoUserWidget({
    super.key,
    required this.title,
    required this.value,
    required this.onPressedAdd,
    required this.onPressedRemove,
  });
  final String title;
  final String value;
  final void Function()? onPressedAdd;
  final void Function()? onPressedRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: Color(0xff24263B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisAlignment: .center,
        spacing: 8,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 30,
              fontWeight: .w400,
              color: Color(0xff8B8C9E),
            ),
          ),
          Text(
            value.toString(),
            style: TextStyle(
              color: Colors.white,
              fontSize: 25,
              fontWeight: .bold,
            ),
          ),
          Row(
            mainAxisAlignment: .spaceEvenly,
            children: [
              FloatingActionButton(
                onPressed: onPressedAdd,
                shape: CircleBorder(),
                backgroundColor: Color(0xff333244),
                child: Icon(Icons.add, color: Colors.white),
              ),
              FloatingActionButton(
                onPressed: onPressedRemove,
                shape: CircleBorder(),
                backgroundColor: Color(0xff333244),
                child: Icon(Icons.remove, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
