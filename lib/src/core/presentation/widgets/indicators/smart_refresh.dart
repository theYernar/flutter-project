import 'package:flutter/material.dart';
import 'package:pull_to_refresh_flutter3/pull_to_refresh_flutter3.dart';

class SmartRefresh extends StatefulWidget {
  const SmartRefresh({required this.onRefresh, required this.child, super.key});

  final Future<void> Function() onRefresh;
  final Widget child;

  @override
  State<SmartRefresh> createState() => _SmartRefreshState();
}

class _SmartRefreshState extends State<SmartRefresh> {
  final RefreshController _controller = RefreshController();

  Future<void> _handleRefresh() async {
    try {
      await widget.onRefresh();
      if (!mounted) return;
      _controller.refreshCompleted();
    } on Object {
      if (!mounted) return;
      _controller.refreshFailed();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: _controller,
      onRefresh: _handleRefresh,
      header: const ClassicHeader(),
      child: widget.child,
    );
  }
}
