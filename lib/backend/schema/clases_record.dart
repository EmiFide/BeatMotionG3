import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ClasesRecord extends FirestoreRecord {
  ClasesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nombreClase" field.
  String? _nombreClase;
  String get nombreClase => _nombreClase ?? '';
  bool hasNombreClase() => _nombreClase != null;

  // "dia" field.
  DateTime? _dia;
  DateTime? get dia => _dia;
  bool hasDia() => _dia != null;

  // "cursoRef" field.
  DocumentReference? _cursoRef;
  DocumentReference? get cursoRef => _cursoRef;
  bool hasCursoRef() => _cursoRef != null;

  void _initializeFields() {
    _nombreClase = snapshotData['nombreClase'] as String?;
    _dia = snapshotData['dia'] as DateTime?;
    _cursoRef = snapshotData['cursoRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('clases');

  static Stream<ClasesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ClasesRecord.fromSnapshot(s));

  static Future<ClasesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ClasesRecord.fromSnapshot(s));

  static ClasesRecord fromSnapshot(DocumentSnapshot snapshot) => ClasesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ClasesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ClasesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ClasesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ClasesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createClasesRecordData({
  String? nombreClase,
  DateTime? dia,
  DocumentReference? cursoRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nombreClase': nombreClase,
      'dia': dia,
      'cursoRef': cursoRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class ClasesRecordDocumentEquality implements Equality<ClasesRecord> {
  const ClasesRecordDocumentEquality();

  @override
  bool equals(ClasesRecord? e1, ClasesRecord? e2) {
    return e1?.nombreClase == e2?.nombreClase &&
        e1?.dia == e2?.dia &&
        e1?.cursoRef == e2?.cursoRef;
  }

  @override
  int hash(ClasesRecord? e) =>
      const ListEquality().hash([e?.nombreClase, e?.dia, e?.cursoRef]);

  @override
  bool isValidKey(Object? o) => o is ClasesRecord;
}
