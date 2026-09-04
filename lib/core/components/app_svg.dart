import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppSvg extends StatelessWidget {
  final String path;
  final double? width;
  final double? height;

  const AppSvg(this.path, {super.key, this.width, this.height});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset('assets/svg/$path', width: width, height: height);
  }
}
