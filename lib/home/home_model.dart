import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/forms/p_e_r_f_i_l_action_sheet_simple/p_e_r_f_i_l_action_sheet_simple_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:provider/provider.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for ListViewServicios widget.

  PagingController<DocumentSnapshot?, ServiciosRecord>?
      listViewServiciosPagingController;
  Query? listViewServiciosPagingQuery;
  List<StreamSubscription?> listViewServiciosStreamSubscriptions = [];

  // State field(s) for ListViewVOLUNTARIADO widget.

  PagingController<DocumentSnapshot?, VoluntariadosRecord>?
      listViewVOLUNTARIADOPagingController;
  Query? listViewVOLUNTARIADOPagingQuery;
  List<StreamSubscription?> listViewVOLUNTARIADOStreamSubscriptions = [];

  // State field(s) for ListViewTrabajo widget.

  PagingController<DocumentSnapshot?, TrabajoRecord>?
      listViewTrabajoPagingController;
  Query? listViewTrabajoPagingQuery;
  List<StreamSubscription?> listViewTrabajoStreamSubscriptions = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    listViewServiciosStreamSubscriptions.forEach((s) => s?.cancel());
    listViewServiciosPagingController?.dispose();

    listViewVOLUNTARIADOStreamSubscriptions.forEach((s) => s?.cancel());
    listViewVOLUNTARIADOPagingController?.dispose();

    listViewTrabajoStreamSubscriptions.forEach((s) => s?.cancel());
    listViewTrabajoPagingController?.dispose();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, ServiciosRecord>
      setListViewServiciosController(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewServiciosPagingController ??=
        _createListViewServiciosController(query, parent);
    if (listViewServiciosPagingQuery != query) {
      listViewServiciosPagingQuery = query;
      listViewServiciosPagingController?.refresh();
    }
    return listViewServiciosPagingController!;
  }

  PagingController<DocumentSnapshot?, ServiciosRecord>
      _createListViewServiciosController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller = PagingController<DocumentSnapshot?, ServiciosRecord>(
        firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryServiciosRecordPage(
          queryBuilder: (_) => listViewServiciosPagingQuery ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewServiciosStreamSubscriptions,
          controller: controller,
          pageSize: 25,
          isStream: true,
        ),
      );
  }

  PagingController<DocumentSnapshot?, VoluntariadosRecord>
      setListViewVOLUNTARIADOController(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewVOLUNTARIADOPagingController ??=
        _createListViewVOLUNTARIADOController(query, parent);
    if (listViewVOLUNTARIADOPagingQuery != query) {
      listViewVOLUNTARIADOPagingQuery = query;
      listViewVOLUNTARIADOPagingController?.refresh();
    }
    return listViewVOLUNTARIADOPagingController!;
  }

  PagingController<DocumentSnapshot?, VoluntariadosRecord>
      _createListViewVOLUNTARIADOController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller = PagingController<DocumentSnapshot?, VoluntariadosRecord>(
        firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryVoluntariadosRecordPage(
          queryBuilder: (_) => listViewVOLUNTARIADOPagingQuery ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewVOLUNTARIADOStreamSubscriptions,
          controller: controller,
          pageSize: 25,
          isStream: true,
        ),
      );
  }

  PagingController<DocumentSnapshot?, TrabajoRecord>
      setListViewTrabajoController(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewTrabajoPagingController ??=
        _createListViewTrabajoController(query, parent);
    if (listViewTrabajoPagingQuery != query) {
      listViewTrabajoPagingQuery = query;
      listViewTrabajoPagingController?.refresh();
    }
    return listViewTrabajoPagingController!;
  }

  PagingController<DocumentSnapshot?, TrabajoRecord>
      _createListViewTrabajoController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller =
        PagingController<DocumentSnapshot?, TrabajoRecord>(firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryTrabajoRecordPage(
          queryBuilder: (_) => listViewTrabajoPagingQuery ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewTrabajoStreamSubscriptions,
          controller: controller,
          pageSize: 25,
          isStream: true,
        ),
      );
  }
}
