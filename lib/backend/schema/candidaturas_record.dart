import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Esta é a coleção para o "demonstrar interesse" em projetos e atividades.
class CandidaturasRecord extends FirestoreRecord {
  CandidaturasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "demanda_id" field.
  DocumentReference? _demandaId;
  DocumentReference? get demandaId => _demandaId;
  bool hasDemandaId() => _demandaId != null;

  // "desenvolvedor_id" field.
  DocumentReference? _desenvolvedorId;
  DocumentReference? get desenvolvedorId => _desenvolvedorId;
  bool hasDesenvolvedorId() => _desenvolvedorId != null;

  // "cliente_id" field.
  DocumentReference? _clienteId;
  DocumentReference? get clienteId => _clienteId;
  bool hasClienteId() => _clienteId != null;

  // "data_candidatura" field.
  DateTime? _dataCandidatura;
  DateTime? get dataCandidatura => _dataCandidatura;
  bool hasDataCandidatura() => _dataCandidatura != null;

  // "lida_pelo_cliente" field.
  bool? _lidaPeloCliente;
  bool get lidaPeloCliente => _lidaPeloCliente ?? false;
  bool hasLidaPeloCliente() => _lidaPeloCliente != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "lida_pelo_dev" field.
  bool? _lidaPeloDev;
  bool get lidaPeloDev => _lidaPeloDev ?? false;
  bool hasLidaPeloDev() => _lidaPeloDev != null;

  // "link_portifolio_enviado" field.
  String? _linkPortifolioEnviado;
  String get linkPortifolioEnviado => _linkPortifolioEnviado ?? '';
  bool hasLinkPortifolioEnviado() => _linkPortifolioEnviado != null;

  // "mensagem_apresentacao" field.
  String? _mensagemApresentacao;
  String get mensagemApresentacao => _mensagemApresentacao ?? '';
  bool hasMensagemApresentacao() => _mensagemApresentacao != null;

  void _initializeFields() {
    _demandaId = snapshotData['demanda_id'] as DocumentReference?;
    _desenvolvedorId = snapshotData['desenvolvedor_id'] as DocumentReference?;
    _clienteId = snapshotData['cliente_id'] as DocumentReference?;
    _dataCandidatura = snapshotData['data_candidatura'] as DateTime?;
    _lidaPeloCliente = snapshotData['lida_pelo_cliente'] as bool?;
    _status = snapshotData['status'] as String?;
    _lidaPeloDev = snapshotData['lida_pelo_dev'] as bool?;
    _linkPortifolioEnviado = snapshotData['link_portifolio_enviado'] as String?;
    _mensagemApresentacao = snapshotData['mensagem_apresentacao'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('candidaturas');

  static Stream<CandidaturasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CandidaturasRecord.fromSnapshot(s));

  static Future<CandidaturasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CandidaturasRecord.fromSnapshot(s));

  static CandidaturasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CandidaturasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CandidaturasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CandidaturasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CandidaturasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CandidaturasRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCandidaturasRecordData({
  DocumentReference? demandaId,
  DocumentReference? desenvolvedorId,
  DocumentReference? clienteId,
  DateTime? dataCandidatura,
  bool? lidaPeloCliente,
  String? status,
  bool? lidaPeloDev,
  String? linkPortifolioEnviado,
  String? mensagemApresentacao,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'demanda_id': demandaId,
      'desenvolvedor_id': desenvolvedorId,
      'cliente_id': clienteId,
      'data_candidatura': dataCandidatura,
      'lida_pelo_cliente': lidaPeloCliente,
      'status': status,
      'lida_pelo_dev': lidaPeloDev,
      'link_portifolio_enviado': linkPortifolioEnviado,
      'mensagem_apresentacao': mensagemApresentacao,
    }.withoutNulls,
  );

  return firestoreData;
}

class CandidaturasRecordDocumentEquality
    implements Equality<CandidaturasRecord> {
  const CandidaturasRecordDocumentEquality();

  @override
  bool equals(CandidaturasRecord? e1, CandidaturasRecord? e2) {
    return e1?.demandaId == e2?.demandaId &&
        e1?.desenvolvedorId == e2?.desenvolvedorId &&
        e1?.clienteId == e2?.clienteId &&
        e1?.dataCandidatura == e2?.dataCandidatura &&
        e1?.lidaPeloCliente == e2?.lidaPeloCliente &&
        e1?.status == e2?.status &&
        e1?.lidaPeloDev == e2?.lidaPeloDev &&
        e1?.linkPortifolioEnviado == e2?.linkPortifolioEnviado &&
        e1?.mensagemApresentacao == e2?.mensagemApresentacao;
  }

  @override
  int hash(CandidaturasRecord? e) => const ListEquality().hash([
        e?.demandaId,
        e?.desenvolvedorId,
        e?.clienteId,
        e?.dataCandidatura,
        e?.lidaPeloCliente,
        e?.status,
        e?.lidaPeloDev,
        e?.linkPortifolioEnviado,
        e?.mensagemApresentacao
      ]);

  @override
  bool isValidKey(Object? o) => o is CandidaturasRecord;
}
