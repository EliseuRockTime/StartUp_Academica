import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'esqueceu_senha_widget.dart' show EsqueceuSenhaWidget;
import 'package:flutter/material.dart';

class EsqueceuSenhaModel extends FlutterFlowModel<EsqueceuSenhaWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for caixaEmail widget.
  FocusNode? caixaEmailFocusNode;
  TextEditingController? caixaEmailTextController;
  String? Function(BuildContext, String?)? caixaEmailTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    caixaEmailFocusNode?.dispose();
    caixaEmailTextController?.dispose();
  }
}
