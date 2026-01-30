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
  double _height = 300.h;

  @override
  void initState() {
    super.initState();

    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.transparent)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageFinished: (url) async {
            final height = await _controller.runJavaScriptReturningResult(
              'document.documentElement.scrollHeight',
            );
            if (mounted && height is num) {
              setState(() => _height = height.toDouble());
            }
          },
        ),
      )
      ..loadHtmlString('''
          <html lang="ar">
            <head>
              <meta name="viewport" content="width=device-width, initial-scale=1.0">
              <style>
                body, html {
                  margin: 0;
                  padding: 0;
                  overflow: hidden;
                  background: transparent;
                }
                iframe {
                  width: 100%;
                  height: 100vh;
                  border: none;
                }
              </style>
            </head>
            <body>
              <iframe src="https://wordwall.net/resource/106525811/test" allowfullscreen></iframe>
            </body>
          </html>
        ''');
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
                cubit.getWordWallByIdEntity?.data?.title ?? "",
                style: MainTextStyle.boldTextStyle(fontSize: 14),
              ),
              Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 400),
                  height: _height,
                  child: ClipRRect(
                    borderRadius: 12.cr,
                    child: WebViewWidget(controller: _controller),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
