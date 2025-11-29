import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'tela_inicial_widget.dart' show TelaInicialWidget;
import 'package:flutter/material.dart';

class TelaInicialModel extends FlutterFlowModel<TelaInicialWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
