import '/flutter_flow/flutter_flow_util.dart';
import 'editar_perfil_estudante_widget.dart' show EditarPerfilEstudanteWidget;
import 'package:flutter/material.dart';

class EditarPerfilEstudanteModel
    extends FlutterFlowModel<EditarPerfilEstudanteWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for nomeCompletoEditar widget.
  FocusNode? nomeCompletoEditarFocusNode;
  TextEditingController? nomeCompletoEditarTextController;
  String? Function(BuildContext, String?)?
      nomeCompletoEditarTextControllerValidator;
  // State field(s) for TelefoneEditar widget.
  FocusNode? telefoneEditarFocusNode;
  TextEditingController? telefoneEditarTextController;
  String? Function(BuildContext, String?)?
      telefoneEditarTextControllerValidator;
  // State field(s) for ObjetivoEditar widget.
  FocusNode? objetivoEditarFocusNode;
  TextEditingController? objetivoEditarTextController;
  String? Function(BuildContext, String?)?
      objetivoEditarTextControllerValidator;
  // State field(s) for sobreVoceEditar widget.
  FocusNode? sobreVoceEditarFocusNode1;
  TextEditingController? sobreVoceEditarTextController1;
  String? Function(BuildContext, String?)?
      sobreVoceEditarTextController1Validator;
  // State field(s) for sobreVoceEditar widget.
  FocusNode? sobreVoceEditarFocusNode2;
  TextEditingController? sobreVoceEditarTextController2;
  String? Function(BuildContext, String?)?
      sobreVoceEditarTextController2Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nomeCompletoEditarFocusNode?.dispose();
    nomeCompletoEditarTextController?.dispose();

    telefoneEditarFocusNode?.dispose();
    telefoneEditarTextController?.dispose();

    objetivoEditarFocusNode?.dispose();
    objetivoEditarTextController?.dispose();

    sobreVoceEditarFocusNode1?.dispose();
    sobreVoceEditarTextController1?.dispose();

    sobreVoceEditarFocusNode2?.dispose();
    sobreVoceEditarTextController2?.dispose();
  }
}
