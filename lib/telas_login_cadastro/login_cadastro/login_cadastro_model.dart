import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'login_cadastro_widget.dart' show LoginCadastroWidget;
import 'package:flutter/material.dart';

class LoginCadastroModel extends FlutterFlowModel<LoginCadastroWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for criarContaNome widget.
  FocusNode? criarContaNomeFocusNode;
  TextEditingController? criarContaNomeTextController;
  String? Function(BuildContext, String?)?
      criarContaNomeTextControllerValidator;
  // State field(s) for criarContaSobrenome widget.
  FocusNode? criarContaSobrenomeFocusNode;
  TextEditingController? criarContaSobrenomeTextController;
  String? Function(BuildContext, String?)?
      criarContaSobrenomeTextControllerValidator;
  // State field(s) for criarContaEmail widget.
  FocusNode? criarContaEmailFocusNode;
  TextEditingController? criarContaEmailTextController;
  String? Function(BuildContext, String?)?
      criarContaEmailTextControllerValidator;
  // State field(s) for criarContaTelefone widget.
  FocusNode? criarContaTelefoneFocusNode;
  TextEditingController? criarContaTelefoneTextController;
  String? Function(BuildContext, String?)?
      criarContaTelefoneTextControllerValidator;
  // State field(s) for criarContaCPFeCNPJ widget.
  FocusNode? criarContaCPFeCNPJFocusNode;
  TextEditingController? criarContaCPFeCNPJTextController;
  String? Function(BuildContext, String?)?
      criarContaCPFeCNPJTextControllerValidator;
  // State field(s) for criarContaSenha widget.
  FocusNode? criarContaSenhaFocusNode;
  TextEditingController? criarContaSenhaTextController;
  late bool criarContaSenhaVisibility;
  String? Function(BuildContext, String?)?
      criarContaSenhaTextControllerValidator;
  // State field(s) for criarContaConfirmarSenha widget.
  FocusNode? criarContaConfirmarSenhaFocusNode;
  TextEditingController? criarContaConfirmarSenhaTextController;
  late bool criarContaConfirmarSenhaVisibility;
  String? Function(BuildContext, String?)?
      criarContaConfirmarSenhaTextControllerValidator;
  // State field(s) for Escolha_Perfil widget.
  FormFieldController<List<String>>? escolhaPerfilValueController;
  String? get escolhaPerfilValue =>
      escolhaPerfilValueController?.value?.firstOrNull;
  set escolhaPerfilValue(String? val) =>
      escolhaPerfilValueController?.value = val != null ? [val] : [];
  // State field(s) for Checkbox widget.
  bool? checkboxValue;
  // State field(s) for emailLogin widget.
  FocusNode? emailLoginFocusNode;
  TextEditingController? emailLoginTextController;
  String? Function(BuildContext, String?)? emailLoginTextControllerValidator;
  // State field(s) for senhaLogin widget.
  FocusNode? senhaLoginFocusNode;
  TextEditingController? senhaLoginTextController;
  late bool senhaLoginVisibility;
  String? Function(BuildContext, String?)? senhaLoginTextControllerValidator;

  @override
  void initState(BuildContext context) {
    criarContaSenhaVisibility = false;
    criarContaConfirmarSenhaVisibility = false;
    senhaLoginVisibility = false;
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    criarContaNomeFocusNode?.dispose();
    criarContaNomeTextController?.dispose();

    criarContaSobrenomeFocusNode?.dispose();
    criarContaSobrenomeTextController?.dispose();

    criarContaEmailFocusNode?.dispose();
    criarContaEmailTextController?.dispose();

    criarContaTelefoneFocusNode?.dispose();
    criarContaTelefoneTextController?.dispose();

    criarContaCPFeCNPJFocusNode?.dispose();
    criarContaCPFeCNPJTextController?.dispose();

    criarContaSenhaFocusNode?.dispose();
    criarContaSenhaTextController?.dispose();

    criarContaConfirmarSenhaFocusNode?.dispose();
    criarContaConfirmarSenhaTextController?.dispose();

    emailLoginFocusNode?.dispose();
    emailLoginTextController?.dispose();

    senhaLoginFocusNode?.dispose();
    senhaLoginTextController?.dispose();
  }
}
