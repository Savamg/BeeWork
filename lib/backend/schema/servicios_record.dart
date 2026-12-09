import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ServiciosRecord extends FirestoreRecord {
  ServiciosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "Descripcion" field.
  String? _descripcion;
  String get descripcion => _descripcion ?? '';
  bool hasDescripcion() => _descripcion != null;

  // "Contacto" field.
  String? _contacto;
  String get contacto => _contacto ?? '';
  bool hasContacto() => _contacto != null;

  // "UID" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "Fecha_hora" field.
  DateTime? _fechaHora;
  DateTime? get fechaHora => _fechaHora;
  bool hasFechaHora() => _fechaHora != null;

  // "Requisitos" field.
  String? _requisitos;
  String get requisitos => _requisitos ?? '';
  bool hasRequisitos() => _requisitos != null;

  // "UsuarioAutor" field.
  String? _usuarioAutor;
  String get usuarioAutor => _usuarioAutor ?? '';
  bool hasUsuarioAutor() => _usuarioAutor != null;

  void _initializeFields() {
    _nombre = snapshotData['Nombre'] as String?;
    _descripcion = snapshotData['Descripcion'] as String?;
    _contacto = snapshotData['Contacto'] as String?;
    _uid = snapshotData['UID'] as String?;
    _fechaHora = snapshotData['Fecha_hora'] as DateTime?;
    _requisitos = snapshotData['Requisitos'] as String?;
    _usuarioAutor = snapshotData['UsuarioAutor'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Servicios');

  static Stream<ServiciosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ServiciosRecord.fromSnapshot(s));

  static Future<ServiciosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ServiciosRecord.fromSnapshot(s));

  static ServiciosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ServiciosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ServiciosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ServiciosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ServiciosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ServiciosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createServiciosRecordData({
  String? nombre,
  String? descripcion,
  String? contacto,
  String? uid,
  DateTime? fechaHora,
  String? requisitos,
  String? usuarioAutor,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Nombre': nombre,
      'Descripcion': descripcion,
      'Contacto': contacto,
      'UID': uid,
      'Fecha_hora': fechaHora,
      'Requisitos': requisitos,
      'UsuarioAutor': usuarioAutor,
    }.withoutNulls,
  );

  return firestoreData;
}

class ServiciosRecordDocumentEquality implements Equality<ServiciosRecord> {
  const ServiciosRecordDocumentEquality();

  @override
  bool equals(ServiciosRecord? e1, ServiciosRecord? e2) {
    return e1?.nombre == e2?.nombre &&
        e1?.descripcion == e2?.descripcion &&
        e1?.contacto == e2?.contacto &&
        e1?.uid == e2?.uid &&
        e1?.fechaHora == e2?.fechaHora &&
        e1?.requisitos == e2?.requisitos &&
        e1?.usuarioAutor == e2?.usuarioAutor;
  }

  @override
  int hash(ServiciosRecord? e) => const ListEquality().hash([
        e?.nombre,
        e?.descripcion,
        e?.contacto,
        e?.uid,
        e?.fechaHora,
        e?.requisitos,
        e?.usuarioAutor
      ]);

  @override
  bool isValidKey(Object? o) => o is ServiciosRecord;
}
