import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'inicio_sesion_widget.dart' show InicioSesionWidget;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class InicioSesionModel extends FlutterFlowModel<InicioSesionWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField_Correo widget.
  FocusNode? textFieldCorreoFocusNode;
  TextEditingController? textFieldCorreoTextController;
  String? Function(BuildContext, String?)?
      textFieldCorreoTextControllerValidator;
  // State field(s) for TextField_Contrasena widget.
  FocusNode? textFieldContrasenaFocusNode;
  TextEditingController? textFieldContrasenaTextController;
  late bool textFieldContrasenaVisibility;
  String? Function(BuildContext, String?)?
      textFieldContrasenaTextControllerValidator;

  @override
  void initState(BuildContext context) {
    textFieldContrasenaVisibility = false;
  }

  @override
  void dispose() {
    textFieldCorreoFocusNode?.dispose();
    textFieldCorreoTextController?.dispose();

    textFieldContrasenaFocusNode?.dispose();
    textFieldContrasenaTextController?.dispose();
  }
}
