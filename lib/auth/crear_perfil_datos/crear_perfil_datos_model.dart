import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'crear_perfil_datos_widget.dart' show CrearPerfilDatosWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CrearPerfilDatosModel extends FlutterFlowModel<CrearPerfilDatosWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextFieldNAME widget.
  FocusNode? textFieldNAMEFocusNode;
  TextEditingController? textFieldNAMETextController;
  String? Function(BuildContext, String?)? textFieldNAMETextControllerValidator;
  // State field(s) for TextFieldPHONE widget.
  FocusNode? textFieldPHONEFocusNode;
  TextEditingController? textFieldPHONETextController;
  String? Function(BuildContext, String?)?
      textFieldPHONETextControllerValidator;
  // State field(s) for TextFieldBIO widget.
  FocusNode? textFieldBIOFocusNode;
  TextEditingController? textFieldBIOTextController;
  String? Function(BuildContext, String?)? textFieldBIOTextControllerValidator;
  // State field(s) for TextFieldEXPERIENCIA widget.
  FocusNode? textFieldEXPERIENCIAFocusNode;
  TextEditingController? textFieldEXPERIENCIATextController;
  String? Function(BuildContext, String?)?
      textFieldEXPERIENCIATextControllerValidator;
  // State field(s) for TextFieldHABILIDADES widget.
  FocusNode? textFieldHABILIDADESFocusNode;
  TextEditingController? textFieldHABILIDADESTextController;
  String? Function(BuildContext, String?)?
      textFieldHABILIDADESTextControllerValidator;
  // State field(s) for DropDownROL widget.
  String? dropDownROLValue;
  FormFieldController<String>? dropDownROLValueController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldNAMEFocusNode?.dispose();
    textFieldNAMETextController?.dispose();

    textFieldPHONEFocusNode?.dispose();
    textFieldPHONETextController?.dispose();

    textFieldBIOFocusNode?.dispose();
    textFieldBIOTextController?.dispose();

    textFieldEXPERIENCIAFocusNode?.dispose();
    textFieldEXPERIENCIATextController?.dispose();

    textFieldHABILIDADESFocusNode?.dispose();
    textFieldHABILIDADESTextController?.dispose();
  }
}
