import 'package:cherlish/widget/helper.dart';
import 'package:flutter/material.dart';
import '../../../Response Model/ChatHistoryModel.dart';
import '../../../utils/app_colors.dart';
import '../../../utils/text_style.dart';

class SenderRowView extends StatelessWidget {
  ChatHistoryModel? modal;
  SenderRowView({super.key, this.modal, required this.index});

  final int index;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 50,
      ),
      visualDensity: VisualDensity.comfortable,
      title: Wrap(alignment: WrapAlignment.end, children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: const BoxDecoration(
            shape: BoxShape.rectangle,
            color: kRedDE,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12),
              bottomRight: Radius.circular(12),
              topLeft: Radius.circular(12),
            ),
          ),
          child: Text(
            modal?.message ?? "",
            textAlign: TextAlign.left,
            style: kRegularTextStyle.copyWith(color: kPureWhite, fontSize: 16),
            softWrap: true,
          ),
        ),
      ]),
      subtitle: Padding(
        padding: const EdgeInsets.only(right: 8, top: 4),
        child: Text(
          getTimeFormatted(modal?.createdAt ?? "".toString()),
          textAlign: TextAlign.right,
          style: kRegularTextStyle.copyWith(color: kGrayA7, fontSize: 12),
        ),
      ),
      /*trailing: CircleAvatar(
        backgroundImage: NetworkImage(urlTwo),
      ),*/
    );
  }
}
