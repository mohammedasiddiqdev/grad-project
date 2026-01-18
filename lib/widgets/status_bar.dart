import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class StatusBar extends StatelessWidget {
  final String time;

  const StatusBar({Key? key, this.time = '9:41'}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppStyles.spacing25),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(time, style: AppStyles.textStyle16w500colorBlack),
            Container(
              width: 18,
              height: 8,
              decoration: ShapeDecoration(
                color: AppStyles.darkBlue,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
