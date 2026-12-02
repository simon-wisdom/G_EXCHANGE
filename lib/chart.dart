import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class CurrencyChartScreen extends StatefulWidget {
  const CurrencyChartScreen({super.key});

  @override
  State <CurrencyChartScreen> createState() => _CurrencyChartScreenState();
}

class _CurrencyChartScreenState extends State<CurrencyChartScreen> {
  late final WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse("https://www.tradingview.com/chart/9x1zjYjd/?symbol=FX_IDC%3ANGNUSD"));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Live NGN/USD Chart")),
      body: WebViewWidget(controller: _controller),
    );
  }
}
