import '/flutter_flow/flutter_flow_util.dart';
import 'redefinir_senha_cliente_widget.dart' show RedefinirSenhaClienteWidget;
import 'package:flutter/material.dart';

class RedefinirSenhaClienteModel
    extends FlutterFlowModel<RedefinirSenhaClienteWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for senhaAtualCliente widget.
  FocusNode? senhaAtualClienteFocusNode;
  TextEditingController? senhaAtualClienteTextController;
  String? Function(BuildContext, String?)?
      senhaAtualClienteTextControllerValidator;
  // State field(s) for senhaNovaCliente widget.
  FocusNode? senhaNovaClienteFocusNode;
  TextEditingController? senhaNovaClienteTextController;
  String? Function(BuildContext, String?)?
      senhaNovaClienteTextControllerValidator;
  // State field(s) for repetirSenhaNovaCliente widget.
  FocusNode? repetirSenhaNovaClienteFocusNode;
  TextEditingController? repetirSenhaNovaClienteTextController;
  String? Function(BuildContext, String?)?
      repetirSenhaNovaClienteTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    senhaAtualClienteFocusNode?.dispose();
    senhaAtualClienteTextController?.dispose();

    senhaNovaClienteFocusNode?.dispose();
    senhaNovaClienteTextController?.dispose();

    repetirSenhaNovaClienteFocusNode?.dispose();
    repetirSenhaNovaClienteTextController?.dispose();
  }
}
