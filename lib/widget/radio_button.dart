import 'package:cherlish/utils/text_style.dart';
import 'package:flutter/material.dart';

import '../utils/app_colors.dart';

class CustomRadio extends StatefulWidget {
  final String labelText;
  final int value;
  final int groupValue;
  final void Function(int) onChanged;
  bool comeToCompleteProfile;

  CustomRadio({
    super.key,
    required this.value,
    required this.groupValue,
    required this.onChanged,
    required this.labelText,
    this.comeToCompleteProfile = false,
  });

  @override
  CustomRadioState createState() => CustomRadioState();
}

class CustomRadioState extends State<CustomRadio> {
  @override
  Widget build(BuildContext context) {
    bool selected = (widget.value == widget.groupValue);

    return Row(
      mainAxisAlignment: widget.comeToCompleteProfile ? MainAxisAlignment.start : MainAxisAlignment.spaceBetween,
      children: [
        widget.comeToCompleteProfile
            ? const SizedBox()
            : Text(
          widget.labelText,
          style: kBoldTextStyle.copyWith(
            fontSize: 16.0,
            color: kBlack,
          ),
        ),
        widget.comeToCompleteProfile ? const SizedBox() : const Spacer(),
        InkWell(
          onTap: () => widget.onChanged(widget.value),
          child: Container(
            height: 20.0,
            width: 20.0,
            alignment: Alignment.center,
            // margin: const EdgeInsets.all(4),
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              border: Border.all(color: selected ? kRedDE : kBlack12, width: 1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.circle,
              size: 10,
              color: selected ? kRedDE : kPureWhite,
            ),
          ),
        ),
        widget.comeToCompleteProfile
            ? const SizedBox(
          width: 10.0,
        )
            : const SizedBox(),
        widget.comeToCompleteProfile
            ? Flexible(
            child: Text(
              widget.labelText,
              maxLines: 2,
              textAlign: TextAlign.start,
              style: kRegularTextStyle.copyWith(fontSize: 16.0, color: kBlack),
            ))
            : const SizedBox(),
      ],
    );
  }
}