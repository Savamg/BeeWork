import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class VoluntariadosRecord extends FirestoreRecord {
  VoluntariadosRecord._(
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

  // "ONGEncargada" field.
  String? _oNGEncargada;
  String get oNGEncargada => _oNGEncargada ?? '';
  bool hasONGEncargada() => _oNGEncargada != null;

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

  // "ID_Voluntariado" field.
  String? _iDVoluntariado;
  String get iDVoluntariado => _iDVoluntariado ?? '';
  bool hasIDVoluntariado() => _iDVoluntariado != null;

  void _initializeFields() {
    _titulo = snapshotData['Titulo'] as String?;
    _descripcion = snapshotData['Descripcion'] as String?;
    _numeroContacto = snapshotData['NumeroContacto'] as String?;
    _oNGEncargada = snapshotData['ONGEncargada'] as String?;
    _uid = snapshotData['uid'] as String?;
    _requisitos = snapshotData['Requisitos'] as String?;
    _fechaHora = snapshotData['Fecha_Hora'] as DateTime?;
    _horasDuracion = castToType<int>(snapshotData['HorasDuracion']);
    _iDVoluntariado = snapshotData['ID_Voluntariado'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Voluntariados');

  static Stream<VoluntariadosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => VoluntariadosRecord.fromSnapshot(s));

  static Future<VoluntariadosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => VoluntariadosRecord.fromSnapshot(s));

  static VoluntariadosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      VoluntariadosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static VoluntariadosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      VoluntariadosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'VoluntariadosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is VoluntariadosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createVoluntariadosRecordData({
  String? titulo,
  String? descripcion,
  String? numeroContacto,
  String? oNGEncargada,
  String? uid,
  String? requisitos,
  DateTime? fechaHora,
  int? horasDuracion,
  String? iDVoluntariado,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Titulo': titulo,
      'Descripcion': descripcion,
      'NumeroContacto': numeroContacto,
      'ONGEncargada': oNGEncargada,
      'uid': uid,
      'Requisitos': requisitos,
      'Fecha_Hora': fechaHora,
      'HorasDuracion': horasDuracion,
      'ID_Voluntariado': iDVoluntariado,
    }.withoutNulls,
  );

  return firestoreData;
}

class VoluntariadosRecordDocumentEquality
    implements Equality<VoluntariadosRecord> {
  const VoluntariadosRecordDocumentEquality();

  @override
  bool equals(VoluntariadosRecord? e1, VoluntariadosRecord? e2) {
    return e1?.titulo == e2?.titulo &&
        e1?.descripcion == e2?.descripcion &&
        e1?.numeroContacto == e2?.numeroContacto &&
        e1?.oNGEncargada == e2?.oNGEncargada &&
        e1?.uid == e2?.uid &&
        e1?.requisitos == e2?.requisitos &&
        e1?.fechaHora == e2?.fechaHora &&
        e1?.horasDuracion == e2?.horasDuracion &&
        e1?.iDVoluntariado == e2?.iDVoluntariado;
  }

  @override
  int hash(VoluntariadosRecord? e) => const ListEquality().hash([
        e?.titulo,
        e?.descripcion,
        e?.numeroContacto,
        e?.oNGEncargada,
        e?.uid,
        e?.requisitos,
        e?.fechaHora,
        e?.horasDuracion,
        e?.iDVoluntariado
      ]);

  @override
  bool isValidKey(Object? o) => o is VoluntariadosRecord;
}
