import 'package:eazifly/core/component/custom_appbar.dart';
import 'package:eazifly/core/helper_methods/helper_methods.dart';
import 'package:eazifly/core/theme/text_styles.dart/styles.dart';
import 'package:eazifly/presentation/controller/lecture/lecture_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../../../../core/extensions/context.dart';
import '../../../../core/extensions/num_extentions.dart';

class WordWallView extends StatefulWidget {
  final String iframeUrl;

  const WordWallView({super.key, required this.iframeUrl});

  @override
  State<WordWallView> createState() => _WordWallViewState();
}

class _WordWallViewState extends State<WordWallView> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();

    final cleanUrl = widget.iframeUrl.trim();
    final uri = Uri.tryParse(cleanUrl);

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.transparent);

    if (uri != null && uri.hasScheme) {
      _controller.loadRequest(uri);
    } else {
      // fallback: حمّل error page أو ارجع
      debugPrint('Invalid URL: $cleanUrl');
    }
  }

  @override
  Widget build(BuildContext context) {
    var cubit = context.read<LectureCubit>();
    var lang = context.loc!;
    return Scaffold(
      appBar: CustomAppBar(
        mainTitle: "Word Wall",
        leadingText: lang.back,
        isCenterTitle: true,
        onLeadinTap: () => back(context),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.ph,
              Text(
                cubit.wordWallEntity?.title ?? "",
                style: MainTextStyle.boldTextStyle(fontSize: 14),
              ),
              12.ph,
              Expanded( // ← بدل AnimatedContainer بـ height ثابتة
                child: ClipRRect(
                  borderRadius: 12.cr,
                  child: WebViewWidget(controller: _controller),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}