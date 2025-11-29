import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EstudanteUserRecord extends FirestoreRecord {
  EstudanteUserRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "faculdade" field.
  String? _faculdade;
  String get faculdade => _faculdade ?? '';
  bool hasFaculdade() => _faculdade != null;

  // "curso" field.
  String? _curso;
  String get curso => _curso ?? '';
  bool hasCurso() => _curso != null;

  // "meta" field.
  String? _meta;
  String get meta => _meta ?? '';
  bool hasMeta() => _meta != null;

  // "descricao" field.
  String? _descricao;
  String get descricao => _descricao ?? '';
  bool hasDescricao() => _descricao != null;

  // "linkedin" field.
  String? _linkedin;
  String get linkedin => _linkedin ?? '';
  bool hasLinkedin() => _linkedin != null;

  // "udi" field.
  String? _udi;
  String get udi => _udi ?? '';
  bool hasUdi() => _udi != null;

  void _initializeFields() {
    _faculdade = snapshotData['faculdade'] as String?;
    _curso = snapshotData['curso'] as String?;
    _meta = snapshotData['meta'] as String?;
    _descricao = snapshotData['descricao'] as String?;
    _linkedin = snapshotData['linkedin'] as String?;
    _udi = snapshotData['udi'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('estudante_user');

  static Stream<EstudanteUserRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EstudanteUserRecord.fromSnapshot(s));

  static Future<EstudanteUserRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EstudanteUserRecord.fromSnapshot(s));

  static EstudanteUserRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EstudanteUserRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EstudanteUserRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EstudanteUserRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EstudanteUserRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EstudanteUserRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEstudanteUserRecordData({
  String? faculdade,
  String? curso,
  String? meta,
  String? descricao,
  String? linkedin,
  String? udi,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'faculdade': faculdade,
      'curso': curso,
      'meta': meta,
      'descricao': descricao,
      'linkedin': linkedin,
      'udi': udi,
    }.withoutNulls,
  );

  return firestoreData;
}

class EstudanteUserRecordDocumentEquality
    implements Equality<EstudanteUserRecord> {
  const EstudanteUserRecordDocumentEquality();

  @override
  bool equals(EstudanteUserRecord? e1, EstudanteUserRecord? e2) {
    return e1?.faculdade == e2?.faculdade &&
        e1?.curso == e2?.curso &&
        e1?.meta == e2?.meta &&
        e1?.descricao == e2?.descricao &&
        e1?.linkedin == e2?.linkedin &&
        e1?.udi == e2?.udi;
  }

  @override
  int hash(EstudanteUserRecord? e) => const ListEquality().hash(
      [e?.faculdade, e?.curso, e?.meta, e?.descricao, e?.linkedin, e?.udi]);

  @override
  bool isValidKey(Object? o) => o is EstudanteUserRecord;
}
