import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PropostaEstudanteRecord extends FirestoreRecord {
  PropostaEstudanteRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "demanda_id" field.
  DocumentReference? _demandaId;
  DocumentReference? get demandaId => _demandaId;
  bool hasDemandaId() => _demandaId != null;

  // "estudante_id" field.
  DocumentReference? _estudanteId;
  DocumentReference? get estudanteId => _estudanteId;
  bool hasEstudanteId() => _estudanteId != null;

  // "observacao" field.
  String? _observacao;
  String get observacao => _observacao ?? '';
  bool hasObservacao() => _observacao != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "data_envio" field.
  DateTime? _dataEnvio;
  DateTime? get dataEnvio => _dataEnvio;
  bool hasDataEnvio() => _dataEnvio != null;

  // "contato" field.
  String? _contato;
  String get contato => _contato ?? '';
  bool hasContato() => _contato != null;

  void _initializeFields() {
    _demandaId = snapshotData['demanda_id'] as DocumentReference?;
    _estudanteId = snapshotData['estudante_id'] as DocumentReference?;
    _observacao = snapshotData['observacao'] as String?;
    _status = snapshotData['status'] as String?;
    _dataEnvio = snapshotData['data_envio'] as DateTime?;
    _contato = snapshotData['contato'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('proposta_estudante');

  static Stream<PropostaEstudanteRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PropostaEstudanteRecord.fromSnapshot(s));

  static Future<PropostaEstudanteRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => PropostaEstudanteRecord.fromSnapshot(s));

  static PropostaEstudanteRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PropostaEstudanteRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PropostaEstudanteRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PropostaEstudanteRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PropostaEstudanteRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PropostaEstudanteRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPropostaEstudanteRecordData({
  DocumentReference? demandaId,
  DocumentReference? estudanteId,
  String? observacao,
  String? status,
  DateTime? dataEnvio,
  String? contato,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'demanda_id': demandaId,
      'estudante_id': estudanteId,
      'observacao': observacao,
      'status': status,
      'data_envio': dataEnvio,
      'contato': contato,
    }.withoutNulls,
  );

  return firestoreData;
}

class PropostaEstudanteRecordDocumentEquality
    implements Equality<PropostaEstudanteRecord> {
  const PropostaEstudanteRecordDocumentEquality();

  @override
  bool equals(PropostaEstudanteRecord? e1, PropostaEstudanteRecord? e2) {
    return e1?.demandaId == e2?.demandaId &&
        e1?.estudanteId == e2?.estudanteId &&
        e1?.observacao == e2?.observacao &&
        e1?.status == e2?.status &&
        e1?.dataEnvio == e2?.dataEnvio &&
        e1?.contato == e2?.contato;
  }

  @override
  int hash(PropostaEstudanteRecord? e) => const ListEquality().hash([
        e?.demandaId,
        e?.estudanteId,
        e?.observacao,
        e?.status,
        e?.dataEnvio,
        e?.contato
      ]);

  @override
  bool isValidKey(Object? o) => o is PropostaEstudanteRecord;
}
