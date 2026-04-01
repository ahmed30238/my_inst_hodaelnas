import 'package:eazifly/core/extensions/num_extentions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HtmlIframeWidget extends StatefulWidget {
  final String iframeUrl;

  const HtmlIframeWidget({super.key, required this.iframeUrl});

  @override
  State<HtmlIframeWidget> createState() => _HtmlIframeWidgetState();
}

class _HtmlIframeWidgetState extends State<HtmlIframeWidget> {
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
              <iframe src="${widget.iframeUrl}" allowfullscreen></iframe>
            </body>
          </html>
        ''');
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      height: _height,
      child: ClipRRect(
        borderRadius: 12.cr,
        child: WebViewWidget(controller: _controller),
      ),
    );
  }
}
