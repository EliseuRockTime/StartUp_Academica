import '/flutter_flow/flutter_flow_util.dart';
import 'visualizar_proposta_widget.dart' show VisualizarPropostaWidget;
import 'package:flutter/material.dart';

class VisualizarPropostaModel
    extends FlutterFlowModel<VisualizarPropostaWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for observacao widget.
  FocusNode? observacaoFocusNode;
  TextEditingController? observacaoTextController;
  String? Function(BuildContext, String?)? observacaoTextControllerValidator;
  // State field(s) for contato widget.
  FocusNode? contatoFocusNode;
  TextEditingController? contatoTextController;
  String? Function(BuildContext, String?)? contatoTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    observacaoFocusNode?.dispose();
    observacaoTextController?.dispose();

    contatoFocusNode?.dispose();
    contatoTextController?.dispose();
  }
}
