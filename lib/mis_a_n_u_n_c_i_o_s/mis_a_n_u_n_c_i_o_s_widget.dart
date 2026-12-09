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
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:provider/provider.dart';
import 'mis_a_n_u_n_c_i_o_s_model.dart';
export 'mis_a_n_u_n_c_i_o_s_model.dart';

class MisANUNCIOSWidget extends StatefulWidget {
  const MisANUNCIOSWidget({super.key});

  static String routeName = 'MisANUNCIOS';
  static String routePath = '/misANUNCIOS';

  @override
  State<MisANUNCIOSWidget> createState() => _MisANUNCIOSWidgetState();
}

class _MisANUNCIOSWidgetState extends State<MisANUNCIOSWidget> {
  late MisANUNCIOSModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MisANUNCIOSModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return Title(
        title: 'MisANUNCIOS',
        color: FlutterFlowTheme.of(context).primary.withAlpha(0XFF),
        child: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: Scaffold(
            key: scaffoldKey,
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            appBar: AppBar(
              backgroundColor: FlutterFlowTheme.of(context).primary,
              automaticallyImplyLeading: false,
              leading: FlutterFlowIconButton(
                borderColor: Colors.transparent,
                borderRadius: 30.0,
                borderWidth: 1.0,
                buttonSize: 60.0,
                icon: Icon(
                  Icons.arrow_back_rounded,
                  color: Colors.white,
                  size: 30.0,
                ),
                onPressed: () async {
                  context.pop();
                },
              ),
              title: Text(
                FFLocalizations.of(context).getText(
                  '8ywlp9jd' /* Mis Anuncios */,
                ),
                style: FlutterFlowTheme.of(context).headlineMedium.override(
                      font: FlutterFlowTheme.of(context).headlineMedium,
                      color: Colors.white,
                      fontSize: 22.0,
                      letterSpacing: 0.0,
                    ),
              ),
              actions: [],
              centerTitle: true,
              elevation: 2.0,
            ),
            body: SafeArea(
              top: true,
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(20.0, 40.0, 20.0, 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Expanded(
                              child: FlutterFlowChoiceChips(
                                options: [
                                  ChipData(FFLocalizations.of(context).getText(
                                    'flo5izw5' /* Voluntariados */,
                                  )),
                                  ChipData(FFLocalizations.of(context).getText(
                                    'qiitvux9' /* Pasantías */,
                                  )),
                                  ChipData(FFLocalizations.of(context).getText(
                                    '3q13jiv8' /* Trabajos */,
                                  )),
                                  ChipData(FFLocalizations.of(context).getText(
                                    '1zg2bd2v' /* Servicios */,
                                  ))
                                ],
                                onChanged: (val) async {
                                  safeSetState(() => _model.choiceChipsValue =
                                      val?.firstOrNull);
                                  FFAppState().TipoSeleccionado =
                                      _model.choiceChipsValue!;
                                  safeSetState(() {});
                                },
                                selectedChipStyle: ChipStyle(
                                  backgroundColor:
                                      FlutterFlowTheme.of(context).primary,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: FlutterFlowTheme.of(context)
                                            .bodyMedium,
                                        color:
                                            FlutterFlowTheme.of(context).info,
                                        letterSpacing: 0.0,
                                      ),
                                  iconColor: FlutterFlowTheme.of(context).info,
                                  iconSize: 16.0,
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                unselectedChipStyle: ChipStyle(
                                  backgroundColor: FlutterFlowTheme.of(context)
                                      .secondaryBackground,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: FlutterFlowTheme.of(context)
                                            .bodyMedium,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                      ),
                                  iconColor: FlutterFlowTheme.of(context)
                                      .secondaryText,
                                  iconSize: 16.0,
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                chipSpacing: 8.0,
                                rowSpacing: 8.0,
                                multiselect: false,
                                alignment: WrapAlignment.start,
                                controller:
                                    _model.choiceChipsValueController ??=
                                        FormFieldController<List<String>>(
                                  [],
                                ),
                                wrapped: true,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    if (FFAppState().TipoSeleccionado == 'Voluntariados')
                      PagedListView<DocumentSnapshot<Object?>?,
                          VoluntariadosRecord>(
                        pagingController:
                            _model.setListViewVOLUNTARIADOSController(
                          VoluntariadosRecord.collection.where(
                            'uid',
                            isEqualTo: currentUserUid,
                          ),
                        ),
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        reverse: false,
                        scrollDirection: Axis.vertical,
                        builderDelegate:
                            PagedChildBuilderDelegate<VoluntariadosRecord>(
                          // Customize what your widget looks like when it's loading the first page.
                          firstPageProgressIndicatorBuilder: (_) => Center(
                            child: SizedBox(
                              width: 50.0,
                              height: 50.0,
                              child: SpinKitWanderingCubes(
                                color: FlutterFlowTheme.of(context).primary,
                                size: 50.0,
                              ),
                            ),
                          ),
                          // Customize what your widget looks like when it's loading another page.
                          newPageProgressIndicatorBuilder: (_) => Center(
                            child: SizedBox(
                              width: 50.0,
                              height: 50.0,
                              child: SpinKitWanderingCubes(
                                color: FlutterFlowTheme.of(context).primary,
                                size: 50.0,
                              ),
                            ),
                          ),

                          itemBuilder:
                              (context, _, listViewVOLUNTARIADOSIndex) {
                            final listViewVOLUNTARIADOSVoluntariadosRecord =
                                _model.listViewVOLUNTARIADOSPagingController!
                                    .itemList![listViewVOLUNTARIADOSIndex];
                            return Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 20.0, 0.0, 0.0),
                              child: Slidable(
                                endActionPane: ActionPane(
                                  motion: const ScrollMotion(),
                                  extentRatio: 0.5,
                                  children: [
                                    SlidableAction(
                                      label:
                                          FFLocalizations.of(context).getText(
                                        '7nx3xr1r' /* VER */,
                                      ),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).accent2,
                                      icon: Icons.remove_red_eye,
                                      onPressed: (_) async {
                                        context.pushNamed(
                                          DetalleVoluntariadoWidget.routeName,
                                          queryParameters: {
                                            'opData': serializeParam(
                                              listViewVOLUNTARIADOSVoluntariadosRecord,
                                              ParamType.Document,
                                            ),
                                          }.withoutNulls,
                                          extra: <String, dynamic>{
                                            'opData':
                                                listViewVOLUNTARIADOSVoluntariadosRecord,
                                          },
                                        );
                                      },
                                    ),
                                    SlidableAction(
                                      label:
                                          FFLocalizations.of(context).getText(
                                        'wti6g1gs' /* Delete */,
                                      ),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).error,
                                      icon: Icons.delete_outline_rounded,
                                      onPressed: (_) async {
                                        await listViewVOLUNTARIADOSVoluntariadosRecord
                                            .reference
                                            .delete();
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Eliminado exitosamente!',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                            duration:
                                                Duration(milliseconds: 4000),
                                            backgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .accent3,
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: ListTile(
                                    leading: Icon(
                                      Icons.volunteer_activism_outlined,
                                    ),
                                    title: Text(
                                      listViewVOLUNTARIADOSVoluntariadosRecord
                                          .titulo,
                                      style: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            font: FlutterFlowTheme.of(context)
                                                .titleLarge,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                    subtitle: Text(
                                      valueOrDefault<String>(
                                        listViewVOLUNTARIADOSVoluntariadosRecord
                                            .fechaHora
                                            ?.toString(),
                                        'No especificado',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                            font: FlutterFlowTheme.of(context)
                                                .labelMedium,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                    trailing: Icon(
                                      Icons.arrow_back_ios_new,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    tileColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    dense: false,
                                    contentPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 12.0, 0.0),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    if (FFAppState().TipoSeleccionado == 'Pasantías')
                      PagedListView<DocumentSnapshot<Object?>?,
                          PasantiasRecord>(
                        pagingController: _model.setListViewPasantiasController(
                          PasantiasRecord.collection.where(
                            'uid',
                            isEqualTo: currentUserUid,
                          ),
                        ),
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        reverse: false,
                        scrollDirection: Axis.vertical,
                        builderDelegate:
                            PagedChildBuilderDelegate<PasantiasRecord>(
                          // Customize what your widget looks like when it's loading the first page.
                          firstPageProgressIndicatorBuilder: (_) => Center(
                            child: SizedBox(
                              width: 50.0,
                              height: 50.0,
                              child: SpinKitWanderingCubes(
                                color: FlutterFlowTheme.of(context).primary,
                                size: 50.0,
                              ),
                            ),
                          ),
                          // Customize what your widget looks like when it's loading another page.
                          newPageProgressIndicatorBuilder: (_) => Center(
                            child: SizedBox(
                              width: 50.0,
                              height: 50.0,
                              child: SpinKitWanderingCubes(
                                color: FlutterFlowTheme.of(context).primary,
                                size: 50.0,
                              ),
                            ),
                          ),

                          itemBuilder: (context, _, listViewPasantiasIndex) {
                            final listViewPasantiasPasantiasRecord = _model
                                .listViewPasantiasPagingController!
                                .itemList![listViewPasantiasIndex];
                            return Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 20.0, 0.0, 0.0),
                              child: Slidable(
                                endActionPane: ActionPane(
                                  motion: const ScrollMotion(),
                                  extentRatio: 0.5,
                                  children: [
                                    SlidableAction(
                                      label:
                                          FFLocalizations.of(context).getText(
                                        '23m61dxy' /* VER */,
                                      ),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).accent2,
                                      icon: Icons.remove_red_eye,
                                      onPressed: (_) async {
                                        context.pushNamed(
                                          DetallePasantiaWidget.routeName,
                                          queryParameters: {
                                            'opData': serializeParam(
                                              listViewPasantiasPasantiasRecord,
                                              ParamType.Document,
                                            ),
                                          }.withoutNulls,
                                          extra: <String, dynamic>{
                                            'opData':
                                                listViewPasantiasPasantiasRecord,
                                          },
                                        );
                                      },
                                    ),
                                    SlidableAction(
                                      label:
                                          FFLocalizations.of(context).getText(
                                        '8bjirx4u' /* Delete */,
                                      ),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).error,
                                      icon: Icons.delete_outline_rounded,
                                      onPressed: (_) async {
                                        await listViewPasantiasPasantiasRecord
                                            .reference
                                            .delete();
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Eliminado exitosamente!',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                            duration:
                                                Duration(milliseconds: 4000),
                                            backgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .accent3,
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: ListTile(
                                    leading: Icon(
                                      Icons.content_paste_outlined,
                                    ),
                                    title: Text(
                                      listViewPasantiasPasantiasRecord.titulo,
                                      style: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            font: FlutterFlowTheme.of(context)
                                                .titleLarge,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                    subtitle: Text(
                                      valueOrDefault<String>(
                                        listViewPasantiasPasantiasRecord
                                            .fechaHora
                                            ?.toString(),
                                        'No especificado',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                            font: FlutterFlowTheme.of(context)
                                                .labelMedium,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                    trailing: Icon(
                                      Icons.arrow_back_ios_new,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    tileColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    dense: false,
                                    contentPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 12.0, 0.0),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    if (FFAppState().TipoSeleccionado == 'Servicios')
                      PagedListView<DocumentSnapshot<Object?>?,
                          ServiciosRecord>(
                        pagingController: _model.setListViewServiciosController(
                          ServiciosRecord.collection.where(
                            'UID',
                            isEqualTo: currentUserUid,
                          ),
                        ),
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        reverse: false,
                        scrollDirection: Axis.vertical,
                        builderDelegate:
                            PagedChildBuilderDelegate<ServiciosRecord>(
                          // Customize what your widget looks like when it's loading the first page.
                          firstPageProgressIndicatorBuilder: (_) => Center(
                            child: SizedBox(
                              width: 50.0,
                              height: 50.0,
                              child: SpinKitWanderingCubes(
                                color: FlutterFlowTheme.of(context).primary,
                                size: 50.0,
                              ),
                            ),
                          ),
                          // Customize what your widget looks like when it's loading another page.
                          newPageProgressIndicatorBuilder: (_) => Center(
                            child: SizedBox(
                              width: 50.0,
                              height: 50.0,
                              child: SpinKitWanderingCubes(
                                color: FlutterFlowTheme.of(context).primary,
                                size: 50.0,
                              ),
                            ),
                          ),

                          itemBuilder: (context, _, listViewServiciosIndex) {
                            final listViewServiciosServiciosRecord = _model
                                .listViewServiciosPagingController!
                                .itemList![listViewServiciosIndex];
                            return Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 20.0, 0.0, 0.0),
                              child: Slidable(
                                endActionPane: ActionPane(
                                  motion: const ScrollMotion(),
                                  extentRatio: 0.5,
                                  children: [
                                    SlidableAction(
                                      label:
                                          FFLocalizations.of(context).getText(
                                        'pa5r669y' /* VER */,
                                      ),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).accent2,
                                      icon: Icons.remove_red_eye,
                                      onPressed: (_) async {
                                        context.pushNamed(
                                          DetalleServicioWidget.routeName,
                                          queryParameters: {
                                            'opDataS': serializeParam(
                                              listViewServiciosServiciosRecord,
                                              ParamType.Document,
                                            ),
                                          }.withoutNulls,
                                          extra: <String, dynamic>{
                                            'opDataS':
                                                listViewServiciosServiciosRecord,
                                          },
                                        );
                                      },
                                    ),
                                    SlidableAction(
                                      label:
                                          FFLocalizations.of(context).getText(
                                        'jh5620f5' /* Delete */,
                                      ),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).error,
                                      icon: Icons.delete_outline_rounded,
                                      onPressed: (_) async {
                                        await listViewServiciosServiciosRecord
                                            .reference
                                            .delete();
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Eliminado exitosamente!',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                            duration:
                                                Duration(milliseconds: 4000),
                                            backgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .accent3,
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: ListTile(
                                    title: Text(
                                      valueOrDefault<String>(
                                        listViewServiciosServiciosRecord.nombre,
                                        'Título',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            font: FlutterFlowTheme.of(context)
                                                .titleLarge,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                    subtitle: Text(
                                      valueOrDefault<String>(
                                        listViewServiciosServiciosRecord
                                            .fechaHora
                                            ?.toString(),
                                        'Fecha y hora',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                            font: FlutterFlowTheme.of(context)
                                                .labelMedium,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                    trailing: Icon(
                                      Icons.arrow_back_ios_new,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    tileColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    dense: false,
                                    contentPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 12.0, 0.0),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    if (FFAppState().TipoSeleccionado == 'Trabajos')
                      PagedListView<DocumentSnapshot<Object?>?, TrabajoRecord>(
                        pagingController: _model.setListViewTRABAJOSController(
                          TrabajoRecord.collection.where(
                            'uid',
                            isEqualTo: currentUserUid,
                          ),
                        ),
                        padding: EdgeInsets.zero,
                        shrinkWrap: true,
                        reverse: false,
                        scrollDirection: Axis.vertical,
                        builderDelegate:
                            PagedChildBuilderDelegate<TrabajoRecord>(
                          // Customize what your widget looks like when it's loading the first page.
                          firstPageProgressIndicatorBuilder: (_) => Center(
                            child: SizedBox(
                              width: 50.0,
                              height: 50.0,
                              child: SpinKitWanderingCubes(
                                color: FlutterFlowTheme.of(context).primary,
                                size: 50.0,
                              ),
                            ),
                          ),
                          // Customize what your widget looks like when it's loading another page.
                          newPageProgressIndicatorBuilder: (_) => Center(
                            child: SizedBox(
                              width: 50.0,
                              height: 50.0,
                              child: SpinKitWanderingCubes(
                                color: FlutterFlowTheme.of(context).primary,
                                size: 50.0,
                              ),
                            ),
                          ),

                          itemBuilder: (context, _, listViewTRABAJOSIndex) {
                            final listViewTRABAJOSTrabajoRecord = _model
                                .listViewTRABAJOSPagingController!
                                .itemList![listViewTRABAJOSIndex];
                            return Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 20.0, 0.0, 0.0),
                              child: Slidable(
                                endActionPane: ActionPane(
                                  motion: const ScrollMotion(),
                                  extentRatio: 0.5,
                                  children: [
                                    SlidableAction(
                                      label:
                                          FFLocalizations.of(context).getText(
                                        'ni4r8vsy' /* VER */,
                                      ),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).accent2,
                                      icon: Icons.remove_red_eye,
                                      onPressed: (_) async {
                                        context.pushNamed(
                                          DetalleTrabajoWidget.routeName,
                                          queryParameters: {
                                            'opData': serializeParam(
                                              listViewTRABAJOSTrabajoRecord,
                                              ParamType.Document,
                                            ),
                                          }.withoutNulls,
                                          extra: <String, dynamic>{
                                            'opData':
                                                listViewTRABAJOSTrabajoRecord,
                                          },
                                        );
                                      },
                                    ),
                                    SlidableAction(
                                      label:
                                          FFLocalizations.of(context).getText(
                                        'rfxq2c6d' /* Delete */,
                                      ),
                                      backgroundColor:
                                          FlutterFlowTheme.of(context).error,
                                      icon: Icons.delete_outline_rounded,
                                      onPressed: (_) async {
                                        await listViewTRABAJOSTrabajoRecord
                                            .reference
                                            .delete();
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              'Eliminado exitosamente!',
                                              style:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .override(
                                                        font:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .titleSmall,
                                                        color:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primaryText,
                                                        letterSpacing: 0.0,
                                                      ),
                                            ),
                                            duration:
                                                Duration(milliseconds: 4000),
                                            backgroundColor:
                                                FlutterFlowTheme.of(context)
                                                    .accent3,
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: ListTile(
                                    title: Text(
                                      listViewTRABAJOSTrabajoRecord.titulo,
                                      style: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .override(
                                            font: FlutterFlowTheme.of(context)
                                                .titleLarge,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                    subtitle: Text(
                                      valueOrDefault<String>(
                                        listViewTRABAJOSTrabajoRecord.fechaHora
                                            ?.toString(),
                                        'fecha y hora',
                                      ),
                                      style: FlutterFlowTheme.of(context)
                                          .labelMedium
                                          .override(
                                            font: FlutterFlowTheme.of(context)
                                                .labelMedium,
                                            letterSpacing: 0.0,
                                          ),
                                    ),
                                    trailing: Icon(
                                      Icons.arrow_back_ios_new,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 24.0,
                                    ),
                                    tileColor: FlutterFlowTheme.of(context)
                                        .secondaryBackground,
                                    dense: false,
                                    contentPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            12.0, 0.0, 12.0, 0.0),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8.0),
                                    ),
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ));
  }
}
