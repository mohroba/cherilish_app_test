import 'package:cherlish/utils/app_colors.dart';
import 'package:flutter/material.dart';

class RangeSliderExample extends StatefulWidget {
  double? min;
  double? max;
  void Function(RangeValues)? onChangeStart;
  void Function(RangeValues)? onChangeEnd;
  void Function(RangeValues)? onChanged;
 final RangeValues values;

  RangeSliderExample(
      {super.key, this.min, this.max, this.onChangeStart, this.onChangeEnd, this.onChanged,required this.values});

  @override
  State<StatefulWidget> createState() {
    return _RangeSliderExampleState();
  }
}

class _RangeSliderExampleState extends State<RangeSliderExample> {

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Center(
          child: SliderTheme(
            // data: SliderTheme.of(context).copyWith(
            data: SliderThemeData(
              trackHeight: 4,
              activeTrackColor: kRedDE,
              inactiveTrackColor: kRedFB9,
              disabledActiveTrackColor: Colors.grey,
              disabledInactiveTrackColor: Colors.grey.withOpacity(0.5),
              activeTickMarkColor: Colors.white,
              inactiveTickMarkColor: Colors.white60,
              disabledActiveTickMarkColor: Colors.black26,
              disabledInactiveTickMarkColor: Colors.black12,
              rangeTickMarkShape: const RoundRangeSliderTickMarkShape(
                tickMarkRadius: 5,
              ),
              thumbColor: kRedDE,
              rangeThumbShape: const RoundRangeSliderThumbShape(
                enabledThumbRadius: 15,

              ),
            ),
            child: RangeSlider(
              min: widget.min ?? 0.0,
              max: widget.max ?? 300.0,
              // divisions: 100,
              labels: RangeLabels(widget.values.start.toStringAsFixed(1), widget.values.end.toStringAsFixed(1)),

              overlayColor: WidgetStateProperty.all(kRedE9),
              values: widget.values,
              onChangeStart: widget.onChangeStart,
              onChangeEnd: widget.onChangeEnd,
              onChanged: widget.onChanged,
            ),
          )
      ),
    );
  }
}


