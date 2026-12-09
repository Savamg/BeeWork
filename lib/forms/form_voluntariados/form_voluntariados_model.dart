import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/flutter_flow/random_data_util.dart' as random_data;
import '/index.dart';
import 'form_voluntariados_widget.dart' show FormVoluntariadosWidget;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class FormVoluntariadosModel extends FlutterFlowModel<FormVoluntariadosWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextFieldNombre widget.
  FocusNode? textFieldNombreFocusNode;
  TextEditingController? textFieldNombreTextController;
  String? Function(BuildContext, String?)?
      textFieldNombreTextControllerValidator;
  // State field(s) for TextFieldOrganizacion widget.
  FocusNode? textFieldOrganizacionFocusNode;
  TextEditingController? textFieldOrganizacionTextController;
  String? Function(BuildContext, String?)?
      textFieldOrganizacionTextControllerValidator;
  // State field(s) for CountControllerHoras widget.
  int? countControllerHorasValue;
  // State field(s) for TextFieldDescripcion widget.
  FocusNode? textFieldDescripcionFocusNode;
  TextEditingController? textFieldDescripcionTextController;
  String? Function(BuildContext, String?)?
      textFieldDescripcionTextControllerValidator;
  // State field(s) for TextFieldRequisitos widget.
  FocusNode? textFieldRequisitosFocusNode;
  TextEditingController? textFieldRequisitosTextController;
  String? Function(BuildContext, String?)?
      textFieldRequisitosTextControllerValidator;
  DateTime? datePicked;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldNombreFocusNode?.dispose();
    textFieldNombreTextController?.dispose();

    textFieldOrganizacionFocusNode?.dispose();
    textFieldOrganizacionTextController?.dispose();

    textFieldDescripcionFocusNode?.dispose();
    textFieldDescripcionTextController?.dispose();

    textFieldRequisitosFocusNode?.dispose();
    textFieldRequisitosTextController?.dispose();
  }
}
