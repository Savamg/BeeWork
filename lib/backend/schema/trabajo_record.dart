import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TrabajoRecord extends FirestoreRecord {
  TrabajoRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Titulo" field.
  String? _titulo;
  String get titulo => _titulo ?? '';
  bool hasTitulo() => _titulo != null;

  // "Descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "NumeroContacto" field.
  String? _numeroContacto;
  String get numeroContacto => _numeroContacto ?? '';
  bool hasNumeroContacto() => _numeroContacto != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "Requisitos" field.
  String? _requisitos;
  String get requisitos => _requisitos ?? '';
  bool hasRequisitos() => _requisitos != null;

  // "Fecha_Hora" field.
  DateTime? _fechaHora;
  DateTime? get fechaHora => _fechaHora;
  bool hasFechaHora() => _fechaHora != null;

  // "EmpresaEncargada" field.
  String? _empresaEncargada;
  String get empresaEncargada => _empresaEncargada ?? '';
  bool hasEmpresaEncargada() => _empresaEncargada != null;

  // "ID_Trabajo" field.
  String? _iDTrabajo;
  String get iDTrabajo => _iDTrabajo ?? '';
  bool hasIDTrabajo() => _iDTrabajo != null;

  void _initializeFields() {
    _titulo = snapshotData['Titulo'] as String?;
    _descripcion = snapshotData['Descripcion'] as String?;
    _numeroContacto = snapshotData['NumeroContacto'] as String?;
    _uid = snapshotData['uid'] as String?;
    _requisitos = snapshotData['Requisitos'] as String?;
    _fechaHora = snapshotData['Fecha_Hora'] as DateTime?;
    _empresaEncargada = snapshotData['EmpresaEncargada'] as String?;
    _iDTrabajo = snapshotData['ID_Trabajo'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Trabajo');

  static Stream<TrabajoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TrabajoRecord.fromSnapshot(s));

  static Future<TrabajoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TrabajoRecord.fromSnapshot(s));

  static TrabajoRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TrabajoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TrabajoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TrabajoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TrabajoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TrabajoRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTrabajoRecordData({
  String? titulo,
  String? descripcion,
  String? numeroContacto,
  String? uid,
  String? requisitos,
  DateTime? fechaHora,
  String? empresaEncargada,
  String? iDTrabajo,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Titulo': titulo,
      'Descripcion': descripcion,
      'NumeroContacto': numeroContacto,
      'uid': uid,
      'Requisitos': requisitos,
      'Fecha_Hora': fechaHora,
      'EmpresaEncargada': empresaEncargada,
      'ID_Trabajo': iDTrabajo,
    }.withoutNulls,
  );

  return firestoreData;
}

class TrabajoRecordDocumentEquality implements Equality<TrabajoRecord> {
  const TrabajoRecordDocumentEquality();

  @override
  bool equals(TrabajoRecord? e1, TrabajoRecord? e2) {
    return e1?.titulo == e2?.titulo &&
        e1?.descripcion == e2?.descripcion &&
        e1?.numeroContacto == e2?.numeroContacto &&
        e1?.uid == e2?.uid &&
        e1?.requisitos == e2?.requisitos &&
        e1?.fechaHora == e2?.fechaHora &&
        e1?.empresaEncargada == e2?.empresaEncargada &&
        e1?.iDTrabajo == e2?.iDTrabajo;
  }

  @override
  int hash(TrabajoRecord? e) => const ListEquality().hash([
        e?.titulo,
        e?.descripcion,
        e?.numeroContacto,
        e?.uid,
        e?.requisitos,
        e?.fechaHora,
        e?.empresaEncargada,
        e?.iDTrabajo
      ]);

  @override
  bool isValidKey(Object? o) => o is TrabajoRecord;
}
