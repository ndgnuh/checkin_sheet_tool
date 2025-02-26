import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

abstract class EzPage<T extends ChangeNotifier> extends StatelessWidget {
  const EzPage({super.key});

  /// Returns the page's name, this will be displayed on the [AppBar]
  String pageName();

  /// Build the body widget
  Widget buildBody(BuildContext context);

  /// Page state
  T createState(BuildContext context);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<T>(
      create: createState,
      child: Scaffold(
        body: Builder(builder: buildBody),
        appBar: AppBar(
          title: Text(pageName()),
        ),
      ),
    );
  }
}
