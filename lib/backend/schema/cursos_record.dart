import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CursosRecord extends FirestoreRecord {
  CursosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombreCurso" field.
  String? _nombreCurso;
  String get nombreCurso => _nombreCurso ?? '';
  bool hasNombreCurso() => _nombreCurso != null;

  // "nivelCurso" field.
  String? _nivelCurso;
  String get nivelCurso => _nivelCurso ?? '';
  bool hasNivelCurso() => _nivelCurso != null;

  // "profesor" field.
  String? _profesor;
  String get profesor => _profesor ?? '';
  bool hasProfesor() => _profesor != null;

  // "dias" field.
  String? _dias;
  String get dias => _dias ?? '';
  bool hasDias() => _dias != null;

  // "tipoCurso" field.
  String? _tipoCurso;
  String get tipoCurso => _tipoCurso ?? '';
  bool hasTipoCurso() => _tipoCurso != null;

  // "estudiantes" field.
  double? _estudiantes;
  double get estudiantes => _estudiantes ?? 0.0;
  bool hasEstudiantes() => _estudiantes != null;

  void _initializeFields() {
    _nombreCurso = snapshotData['nombreCurso'] as String?;
    _nivelCurso = snapshotData['nivelCurso'] as String?;
    _profesor = snapshotData['profesor'] as String?;
    _dias = snapshotData['dias'] as String?;
    _tipoCurso = snapshotData['tipoCurso'] as String?;
    _estudiantes = castToType<double>(snapshotData['estudiantes']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cursos');

  static Stream<CursosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CursosRecord.fromSnapshot(s));

  static Future<CursosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CursosRecord.fromSnapshot(s));

  static CursosRecord fromSnapshot(DocumentSnapshot snapshot) => CursosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CursosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CursosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CursosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CursosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCursosRecordData({
  String? nombreCurso,
  String? nivelCurso,
  String? profesor,
  String? dias,
  String? tipoCurso,
  double? estudiantes,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombreCurso': nombreCurso,
      'nivelCurso': nivelCurso,
      'profesor': profesor,
      'dias': dias,
      'tipoCurso': tipoCurso,
      'estudiantes': estudiantes,
    }.withoutNulls,
  );

  return firestoreData;
}

class CursosRecordDocumentEquality implements Equality<CursosRecord> {
  const CursosRecordDocumentEquality();

  @override
  bool equals(CursosRecord? e1, CursosRecord? e2) {
    return e1?.nombreCurso == e2?.nombreCurso &&
        e1?.nivelCurso == e2?.nivelCurso &&
        e1?.profesor == e2?.profesor &&
        e1?.dias == e2?.dias &&
        e1?.tipoCurso == e2?.tipoCurso &&
        e1?.estudiantes == e2?.estudiantes;
  }

  @override
  int hash(CursosRecord? e) => const ListEquality().hash([
        e?.nombreCurso,
        e?.nivelCurso,
        e?.profesor,
        e?.dias,
        e?.tipoCurso,
        e?.estudiantes
      ]);

  @override
  bool isValidKey(Object? o) => o is CursosRecord;
}
