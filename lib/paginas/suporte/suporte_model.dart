import '/flutter_flow/flutter_flow_util.dart';
import 'suporte_widget.dart' show SuporteWidget;
import 'package:flutter/material.dart';

class SuporteModel extends FlutterFlowModel<SuporteWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for nomeSuporte widget.
  FocusNode? nomeSuporteFocusNode;
  TextEditingController? nomeSuporteTextController;
  String? Function(BuildContext, String?)? nomeSuporteTextControllerValidator;
  // State field(s) for descricaoSuporte widget.
  FocusNode? descricaoSuporteFocusNode;
  TextEditingController? descricaoSuporteTextController;
  String? Function(BuildContext, String?)?
      descricaoSuporteTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nomeSuporteFocusNode?.dispose();
    nomeSuporteTextController?.dispose();

    descricaoSuporteFocusNode?.dispose();
    descricaoSuporteTextController?.dispose();
  }
}
