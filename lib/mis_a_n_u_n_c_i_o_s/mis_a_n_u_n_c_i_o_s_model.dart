import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'mis_a_n_u_n_c_i_o_s_widget.dart' show MisANUNCIOSWidget;
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:provider/provider.dart';

class MisANUNCIOSModel extends FlutterFlowModel<MisANUNCIOSWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for ListViewVOLUNTARIADOS widget.

  PagingController<DocumentSnapshot?, VoluntariadosRecord>?
      listViewVOLUNTARIADOSPagingController;
  Query? listViewVOLUNTARIADOSPagingQuery;
  List<StreamSubscription?> listViewVOLUNTARIADOSStreamSubscriptions = [];

  // State field(s) for ListViewPasantias widget.

  PagingController<DocumentSnapshot?, PasantiasRecord>?
      listViewPasantiasPagingController;
  Query? listViewPasantiasPagingQuery;
  List<StreamSubscription?> listViewPasantiasStreamSubscriptions = [];

  // State field(s) for ListViewServicios widget.

  PagingController<DocumentSnapshot?, ServiciosRecord>?
      listViewServiciosPagingController;
  Query? listViewServiciosPagingQuery;
  List<StreamSubscription?> listViewServiciosStreamSubscriptions = [];

  // State field(s) for ListViewTRABAJOS widget.

  PagingController<DocumentSnapshot?, TrabajoRecord>?
      listViewTRABAJOSPagingController;
  Query? listViewTRABAJOSPagingQuery;
  List<StreamSubscription?> listViewTRABAJOSStreamSubscriptions = [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    listViewVOLUNTARIADOSStreamSubscriptions.forEach((s) => s?.cancel());
    listViewVOLUNTARIADOSPagingController?.dispose();

    listViewPasantiasStreamSubscriptions.forEach((s) => s?.cancel());
    listViewPasantiasPagingController?.dispose();

    listViewServiciosStreamSubscriptions.forEach((s) => s?.cancel());
    listViewServiciosPagingController?.dispose();

    listViewTRABAJOSStreamSubscriptions.forEach((s) => s?.cancel());
    listViewTRABAJOSPagingController?.dispose();
  }

  /// Additional helper methods.
  PagingController<DocumentSnapshot?, VoluntariadosRecord>
      setListViewVOLUNTARIADOSController(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewVOLUNTARIADOSPagingController ??=
        _createListViewVOLUNTARIADOSController(query, parent);
    if (listViewVOLUNTARIADOSPagingQuery != query) {
      listViewVOLUNTARIADOSPagingQuery = query;
      listViewVOLUNTARIADOSPagingController?.refresh();
    }
    return listViewVOLUNTARIADOSPagingController!;
  }

  PagingController<DocumentSnapshot?, VoluntariadosRecord>
      _createListViewVOLUNTARIADOSController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller = PagingController<DocumentSnapshot?, VoluntariadosRecord>(
        firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryVoluntariadosRecordPage(
          queryBuilder: (_) => listViewVOLUNTARIADOSPagingQuery ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewVOLUNTARIADOSStreamSubscriptions,
          controller: controller,
          pageSize: 25,
          isStream: true,
        ),
      );
  }

  PagingController<DocumentSnapshot?, PasantiasRecord>
      setListViewPasantiasController(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewPasantiasPagingController ??=
        _createListViewPasantiasController(query, parent);
    if (listViewPasantiasPagingQuery != query) {
      listViewPasantiasPagingQuery = query;
      listViewPasantiasPagingController?.refresh();
    }
    return listViewPasantiasPagingController!;
  }

  PagingController<DocumentSnapshot?, PasantiasRecord>
      _createListViewPasantiasController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller = PagingController<DocumentSnapshot?, PasantiasRecord>(
        firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryPasantiasRecordPage(
          queryBuilder: (_) => listViewPasantiasPagingQuery ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewPasantiasStreamSubscriptions,
          controller: controller,
          pageSize: 25,
          isStream: true,
        ),
      );
  }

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

  PagingController<DocumentSnapshot?, TrabajoRecord>
      setListViewTRABAJOSController(
    Query query, {
    DocumentReference<Object?>? parent,
  }) {
    listViewTRABAJOSPagingController ??=
        _createListViewTRABAJOSController(query, parent);
    if (listViewTRABAJOSPagingQuery != query) {
      listViewTRABAJOSPagingQuery = query;
      listViewTRABAJOSPagingController?.refresh();
    }
    return listViewTRABAJOSPagingController!;
  }

  PagingController<DocumentSnapshot?, TrabajoRecord>
      _createListViewTRABAJOSController(
    Query query,
    DocumentReference<Object?>? parent,
  ) {
    final controller =
        PagingController<DocumentSnapshot?, TrabajoRecord>(firstPageKey: null);
    return controller
      ..addPageRequestListener(
        (nextPageMarker) => queryTrabajoRecordPage(
          queryBuilder: (_) => listViewTRABAJOSPagingQuery ??= query,
          nextPageMarker: nextPageMarker,
          streamSubscriptions: listViewTRABAJOSStreamSubscriptions,
          controller: controller,
          pageSize: 25,
          isStream: true,
        ),
      );
  }
}
