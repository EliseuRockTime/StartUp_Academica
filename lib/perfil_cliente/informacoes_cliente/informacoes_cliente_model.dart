import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'informacoes_cliente_widget.dart' show InformacoesClienteWidget;
import 'package:flutter/material.dart';

class InformacoesClienteModel
    extends FlutterFlowModel<InformacoesClienteWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for empresaCliente widget.
  FocusNode? empresaClienteFocusNode;
  TextEditingController? empresaClienteTextController;
  String? Function(BuildContext, String?)?
      empresaClienteTextControllerValidator;
  // State field(s) for cargoCliente widget.
  FocusNode? cargoClienteFocusNode;
  TextEditingController? cargoClienteTextController;
  String? Function(BuildContext, String?)? cargoClienteTextControllerValidator;
  // State field(s) for metaCliente widget.
  FocusNode? metaClienteFocusNode1;
  TextEditingController? metaClienteTextController1;
  String? Function(BuildContext, String?)? metaClienteTextController1Validator;
  // State field(s) for descricaoCliente widget.
  FocusNode? descricaoClienteFocusNode;
  TextEditingController? descricaoClienteTextController;
  String? Function(BuildContext, String?)?
      descricaoClienteTextControllerValidator;
  // State field(s) for metaCliente widget.
  FocusNode? metaClienteFocusNode2;
  TextEditingController? metaClienteTextController2;
  String? Function(BuildContext, String?)? metaClienteTextController2Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    empresaClienteFocusNode?.dispose();
    empresaClienteTextController?.dispose();

    cargoClienteFocusNode?.dispose();
    cargoClienteTextController?.dispose();

    metaClienteFocusNode1?.dispose();
    metaClienteTextController1?.dispose();

    descricaoClienteFocusNode?.dispose();
    descricaoClienteTextController?.dispose();

    metaClienteFocusNode2?.dispose();
    metaClienteTextController2?.dispose();
  }
}
