import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'redefinir_senha_estudante_widget.dart'
    show RedefinirSenhaEstudanteWidget;
import 'package:flutter/material.dart';

class RedefinirSenhaEstudanteModel
    extends FlutterFlowModel<RedefinirSenhaEstudanteWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for senhaAtual widget.
  FocusNode? senhaAtualFocusNode;
  TextEditingController? senhaAtualTextController;
  String? Function(BuildContext, String?)? senhaAtualTextControllerValidator;
  // State field(s) for senhaNova widget.
  FocusNode? senhaNovaFocusNode;
  TextEditingController? senhaNovaTextController;
  String? Function(BuildContext, String?)? senhaNovaTextControllerValidator;
  // State field(s) for repetirSenha widget.
  FocusNode? repetirSenhaFocusNode;
  TextEditingController? repetirSenhaTextController;
  String? Function(BuildContext, String?)? repetirSenhaTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    senhaAtualFocusNode?.dispose();
    senhaAtualTextController?.dispose();

    senhaNovaFocusNode?.dispose();
    senhaNovaTextController?.dispose();

    repetirSenhaFocusNode?.dispose();
    repetirSenhaTextController?.dispose();
  }
}
