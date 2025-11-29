import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'atualizar_projeto_widget.dart' show AtualizarProjetoWidget;
import 'package:flutter/material.dart';

class AtualizarProjetoModel extends FlutterFlowModel<AtualizarProjetoWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for Titulo_Projeto widget.
  FocusNode? tituloProjetoFocusNode;
  TextEditingController? tituloProjetoTextController;
  String? Function(BuildContext, String?)? tituloProjetoTextControllerValidator;
  // State field(s) for Descricao_Projeto widget.
  FocusNode? descricaoProjetoFocusNode;
  TextEditingController? descricaoProjetoTextController;
  String? Function(BuildContext, String?)?
      descricaoProjetoTextControllerValidator;
  // State field(s) for Escolha_Projeto widget.
  FormFieldController<List<String>>? escolhaProjetoValueController;
  String? get escolhaProjetoValue =>
      escolhaProjetoValueController?.value?.firstOrNull;
  set escolhaProjetoValue(String? val) =>
      escolhaProjetoValueController?.value = val != null ? [val] : [];
  // State field(s) for Tecnologias_Projeto widget.
  FocusNode? tecnologiasProjetoFocusNode;
  TextEditingController? tecnologiasProjetoTextController;
  String? Function(BuildContext, String?)?
      tecnologiasProjetoTextControllerValidator;
  // State field(s) for Prazo_Projeto widget.
  FocusNode? prazoProjetoFocusNode;
  TextEditingController? prazoProjetoTextController;
  String? Function(BuildContext, String?)? prazoProjetoTextControllerValidator;
  // State field(s) for Contato_Cliente widget.
  FocusNode? contatoClienteFocusNode;
  TextEditingController? contatoClienteTextController;
  String? Function(BuildContext, String?)?
      contatoClienteTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tituloProjetoFocusNode?.dispose();
    tituloProjetoTextController?.dispose();

    descricaoProjetoFocusNode?.dispose();
    descricaoProjetoTextController?.dispose();

    tecnologiasProjetoFocusNode?.dispose();
    tecnologiasProjetoTextController?.dispose();

    prazoProjetoFocusNode?.dispose();
    prazoProjetoTextController?.dispose();

    contatoClienteFocusNode?.dispose();
    contatoClienteTextController?.dispose();
  }
}
