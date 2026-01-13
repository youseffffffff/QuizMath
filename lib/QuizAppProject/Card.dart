import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class clsCard extends StatelessWidget {
  final Widget leading;
  final String title;
  final String subTitle;
  final String trealin;
  final VoidCallback action;

  const clsCard({
    super.key,
    required this.leading,
    required this.title,
    required this.subTitle,
    required this.trealin,
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: action,
        leading: leading,
        title: Text(title),
        subtitle: Text(subTitle),
        trailing: Text(trealin),
      ),
    );
  }
}
