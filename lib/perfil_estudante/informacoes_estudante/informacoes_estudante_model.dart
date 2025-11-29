import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'informacoes_estudante_widget.dart' show InformacoesEstudanteWidget;
import 'package:flutter/material.dart';

class InformacoesEstudanteModel
    extends FlutterFlowModel<InformacoesEstudanteWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for faculdadeEstudante widget.
  FocusNode? faculdadeEstudanteFocusNode;
  TextEditingController? faculdadeEstudanteTextController;
  String? Function(BuildContext, String?)?
      faculdadeEstudanteTextControllerValidator;
  // State field(s) for cursoEstudante widget.
  FocusNode? cursoEstudanteFocusNode;
  TextEditingController? cursoEstudanteTextController;
  String? Function(BuildContext, String?)?
      cursoEstudanteTextControllerValidator;
  // State field(s) for metaEstudante widget.
  FocusNode? metaEstudanteFocusNode;
  TextEditingController? metaEstudanteTextController;
  String? Function(BuildContext, String?)? metaEstudanteTextControllerValidator;
  // State field(s) for descricaoEstudante widget.
  FocusNode? descricaoEstudanteFocusNode;
  TextEditingController? descricaoEstudanteTextController;
  String? Function(BuildContext, String?)?
      descricaoEstudanteTextControllerValidator;
  // State field(s) for linkedinEstudante widget.
  FocusNode? linkedinEstudanteFocusNode;
  TextEditingController? linkedinEstudanteTextController;
  String? Function(BuildContext, String?)?
      linkedinEstudanteTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    faculdadeEstudanteFocusNode?.dispose();
    faculdadeEstudanteTextController?.dispose();

    cursoEstudanteFocusNode?.dispose();
    cursoEstudanteTextController?.dispose();

    metaEstudanteFocusNode?.dispose();
    metaEstudanteTextController?.dispose();

    descricaoEstudanteFocusNode?.dispose();
    descricaoEstudanteTextController?.dispose();

    linkedinEstudanteFocusNode?.dispose();
    linkedinEstudanteTextController?.dispose();
  }
}
