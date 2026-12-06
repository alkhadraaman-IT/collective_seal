import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class RosterIcon extends StatelessWidget {
  const RosterIcon(this.name, this.size, {super.key});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) => SvgPicture.asset(
    'assets/member_management/$name.svg',
    width: size.r,
    height: size.r,
    excludeFromSemantics: true,
  );
}
