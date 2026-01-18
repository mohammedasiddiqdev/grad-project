import 'package:flutter/material.dart';
import '../consts/app_styles.dart';

class RangeSliderWidget extends StatefulWidget {
  final double minPrice;
  final double maxPrice;
  final double currentMin;
  final double currentMax;
  final ValueChanged<RangeValues> onChanged;

  const RangeSliderWidget({
    Key? key,
    required this.minPrice,
    required this.maxPrice,
    required this.currentMin,
    required this.currentMax,
    required this.onChanged,
  }) : super(key: key);

  @override
  State<RangeSliderWidget> createState() => _RangeSliderWidgetState();
}

class _RangeSliderWidgetState extends State<RangeSliderWidget> {
  late double _min;
  late double _max;

  @override
  void initState() {
    super.initState();
    _min = widget.currentMin;
    _max = widget.currentMax;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Display values
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Harga Range', style: AppStyles.textStyle14w500colorBlack),
            Row(
              children: [
                Text(
                  'Rp ${_min.toInt()}',
                  style: AppStyles.textStyle12w400colorGrey,
                ),
                SizedBox(width: AppStyles.spacing10),
                Text(
                  'Rp ${_max.toInt()}',
                  style: AppStyles.textStyle12w400colorGrey,
                ),
              ],
            ),
          ],
        ),
        SizedBox(height: AppStyles.spacing15),
        // Range Slider
        RangeSlider(
          values: RangeValues(_min, _max),
          min: widget.minPrice,
          max: widget.maxPrice,
          divisions: 100,
          onChanged: (RangeValues values) {
            setState(() {
              _min = values.start;
              _max = values.end;
            });
            widget.onChanged(values);
          },
          activeColor: AppStyles.primaryBlue,
          inactiveColor: const Color(0xFFE0E0E0),
        ),
      ],
    );
  }
}
