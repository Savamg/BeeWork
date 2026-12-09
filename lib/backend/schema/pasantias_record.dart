import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PasantiasRecord extends FirestoreRecord {
  PasantiasRecord._(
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

  // "HorasDuracion" field.
  int? _horasDuracion;
  int get horasDuracion => _horasDuracion ?? 0;
  bool hasHorasDuracion() => _horasDuracion != null;

  // "EmpresaEncargada" field.
  String? _empresaEncargada;
  String get empresaEncargada => _empresaEncargada ?? '';
  bool hasEmpresaEncargada() => _empresaEncargada != null;

  // "ID_Pasantia" field.
  String? _iDPasantia;
  String get iDPasantia => _iDPasantia ?? '';
  bool hasIDPasantia() => _iDPasantia != null;

  void _initializeFields() {
    _titulo = snapshotData['Titulo'] as String?;
    _descripcion = snapshotData['Descripcion'] as String?;
    _numeroContacto = snapshotData['NumeroContacto'] as String?;
    _uid = snapshotData['uid'] as String?;
    _requisitos = snapshotData['Requisitos'] as String?;
    _fechaHora = snapshotData['Fecha_Hora'] as DateTime?;
    _horasDuracion = castToType<int>(snapshotData['HorasDuracion']);
    _empresaEncargada = snapshotData['EmpresaEncargada'] as String?;
    _iDPasantia = snapshotData['ID_Pasantia'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Pasantias');

  static Stream<PasantiasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PasantiasRecord.fromSnapshot(s));

  static Future<PasantiasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PasantiasRecord.fromSnapshot(s));

  static PasantiasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PasantiasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PasantiasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PasantiasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PasantiasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PasantiasRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPasantiasRecordData({
  String? titulo,
  String? descripcion,
  String? numeroContacto,
  String? uid,
  String? requisitos,
  DateTime? fechaHora,
  int? horasDuracion,
  String? empresaEncargada,
  String? iDPasantia,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Titulo': titulo,
      'Descripcion': descripcion,
      'NumeroContacto': numeroContacto,
      'uid': uid,
      'Requisitos': requisitos,
      'Fecha_Hora': fechaHora,
      'HorasDuracion': horasDuracion,
      'EmpresaEncargada': empresaEncargada,
      'ID_Pasantia': iDPasantia,
    }.withoutNulls,
  );

  return firestoreData;
}

class PasantiasRecordDocumentEquality implements Equality<PasantiasRecord> {
  const PasantiasRecordDocumentEquality();

  @override
  bool equals(PasantiasRecord? e1, PasantiasRecord? e2) {
    return e1?.titulo == e2?.titulo &&
        e1?.descripcion == e2?.descripcion &&
        e1?.numeroContacto == e2?.numeroContacto &&
        e1?.uid == e2?.uid &&
        e1?.requisitos == e2?.requisitos &&
        e1?.fechaHora == e2?.fechaHora &&
        e1?.horasDuracion == e2?.horasDuracion &&
        e1?.empresaEncargada == e2?.empresaEncargada &&
        e1?.iDPasantia == e2?.iDPasantia;
  }

  @override
  int hash(PasantiasRecord? e) => const ListEquality().hash([
        e?.titulo,
        e?.descripcion,
        e?.numeroContacto,
        e?.uid,
        e?.requisitos,
        e?.fechaHora,
        e?.horasDuracion,
        e?.empresaEncargada,
        e?.iDPasantia
      ]);

  @override
  bool isValidKey(Object? o) => o is PasantiasRecord;
}
