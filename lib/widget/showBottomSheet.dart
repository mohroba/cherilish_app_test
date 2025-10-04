import 'package:flutter/material.dart';

class NotificationSheet extends StatelessWidget {
  const NotificationSheet({
    super.key,
    required this.child,
  });

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: const EdgeInsets.all(16.0),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: const BorderRadius.all(Radius.circular(16.0)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          buildHandle(context),
          child
        ],
      ),
    );
  }

  Widget buildHandle(BuildContext context) {
    final theme = Theme.of(context);

    return FractionallySizedBox(
      widthFactor: 0.25,
      child: Container(
        margin: const EdgeInsets.symmetric(
          vertical: 12.0,
        ),
        child: Container(
          height: 5.0,
          decoration: BoxDecoration(
            color: theme.dividerColor,
            borderRadius: const BorderRadius.all(Radius.circular(2.5)),
          ),
        ),
      ),
    );
  }
}


Widget buildListItem(
    BuildContext context, {
      required Widget title,
       required TextStyle style,
      required Widget leading,

    }) {
  final theme = Theme.of(context);

  return Container(
    padding: const EdgeInsets.symmetric(
      horizontal: 24.0,
      vertical: 16.0,
    ),
    decoration: BoxDecoration(
      border: Border(
        bottom: BorderSide(
          color: theme.dividerColor,
          width: 0.5,
        ),
      ),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.max,
      children: [
        leading,
        Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 16.0,
          ),
          child: DefaultTextStyle(
            style: style,
            child: title,
          ),
        ),
      ],
    ),
  );
}
