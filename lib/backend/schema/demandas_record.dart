import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Esta é a coleção para os projetos/vagas que os Clientes (Gisele) irão
/// postar.
class DemandasRecord extends FirestoreRecord {
  DemandasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "titulo" field.
  String? _titulo;
  String get titulo => _titulo ?? '';
  bool hasTitulo() => _titulo != null;

  // "descricao" field.
  String? _descricao;
  String get descricao => _descricao ?? '';
  bool hasDescricao() => _descricao != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "tipo_projeto" field.
  String? _tipoProjeto;
  String get tipoProjeto => _tipoProjeto ?? '';
  bool hasTipoProjeto() => _tipoProjeto != null;

  // "tecnologias_desejadas" field.
  String? _tecnologiasDesejadas;
  String get tecnologiasDesejadas => _tecnologiasDesejadas ?? '';
  bool hasTecnologiasDesejadas() => _tecnologiasDesejadas != null;

  // "cliente_id" field.
  DocumentReference? _clienteId;
  DocumentReference? get clienteId => _clienteId;
  bool hasClienteId() => _clienteId != null;

  // "anexos" field.
  List<String>? _anexos;
  List<String> get anexos => _anexos ?? const [];
  bool hasAnexos() => _anexos != null;

  // "anexo_url" field.
  String? _anexoUrl;
  String get anexoUrl => _anexoUrl ?? '';
  bool hasAnexoUrl() => _anexoUrl != null;

  // "contato" field.
  String? _contato;
  String get contato => _contato ?? '';
  bool hasContato() => _contato != null;

  // "data_criacao" field.
  DateTime? _dataCriacao;
  DateTime? get dataCriacao => _dataCriacao;
  bool hasDataCriacao() => _dataCriacao != null;

  // "prazo" field.
  String? _prazo;
  String get prazo => _prazo ?? '';
  bool hasPrazo() => _prazo != null;

  // "criador_UID" field.
  String? _criadorUID;
  String get criadorUID => _criadorUID ?? '';
  bool hasCriadorUID() => _criadorUID != null;

  // "criador_tipo" field.
  String? _criadorTipo;
  String get criadorTipo => _criadorTipo ?? '';
  bool hasCriadorTipo() => _criadorTipo != null;

  // "recusados_por" field.
  List<String>? _recusadosPor;
  List<String> get recusadosPor => _recusadosPor ?? const [];
  bool hasRecusadosPor() => _recusadosPor != null;

  // "tem_demandas" field.
  bool? _temDemandas;
  bool get temDemandas => _temDemandas ?? false;
  bool hasTemDemandas() => _temDemandas != null;

  void _initializeFields() {
    _titulo = snapshotData['titulo'] as String?;
    _descricao = snapshotData['descricao'] as String?;
    _status = snapshotData['status'] as String?;
    _tipoProjeto = snapshotData['tipo_projeto'] as String?;
    _tecnologiasDesejadas = snapshotData['tecnologias_desejadas'] as String?;
    _clienteId = snapshotData['cliente_id'] as DocumentReference?;
    _anexos = getDataList(snapshotData['anexos']);
    _anexoUrl = snapshotData['anexo_url'] as String?;
    _contato = snapshotData['contato'] as String?;
    _dataCriacao = snapshotData['data_criacao'] as DateTime?;
    _prazo = snapshotData['prazo'] as String?;
    _criadorUID = snapshotData['criador_UID'] as String?;
    _criadorTipo = snapshotData['criador_tipo'] as String?;
    _recusadosPor = getDataList(snapshotData['recusados_por']);
    _temDemandas = snapshotData['tem_demandas'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('demandas');

  static Stream<DemandasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DemandasRecord.fromSnapshot(s));

  static Future<DemandasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DemandasRecord.fromSnapshot(s));

  static DemandasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DemandasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DemandasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DemandasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DemandasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DemandasRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDemandasRecordData({
  String? titulo,
  String? descricao,
  String? status,
  String? tipoProjeto,
  String? tecnologiasDesejadas,
  DocumentReference? clienteId,
  String? anexoUrl,
  String? contato,
  DateTime? dataCriacao,
  String? prazo,
  String? criadorUID,
  String? criadorTipo,
  bool? temDemandas,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'titulo': titulo,
      'descricao': descricao,
      'status': status,
      'tipo_projeto': tipoProjeto,
      'tecnologias_desejadas': tecnologiasDesejadas,
      'cliente_id': clienteId,
      'anexo_url': anexoUrl,
      'contato': contato,
      'data_criacao': dataCriacao,
      'prazo': prazo,
      'criador_UID': criadorUID,
      'criador_tipo': criadorTipo,
      'tem_demandas': temDemandas,
    }.withoutNulls,
  );

  return firestoreData;
}

class DemandasRecordDocumentEquality implements Equality<DemandasRecord> {
  const DemandasRecordDocumentEquality();

  @override
  bool equals(DemandasRecord? e1, DemandasRecord? e2) {
    const listEquality = ListEquality();
    return e1?.titulo == e2?.titulo &&
        e1?.descricao == e2?.descricao &&
        e1?.status == e2?.status &&
        e1?.tipoProjeto == e2?.tipoProjeto &&
        e1?.tecnologiasDesejadas == e2?.tecnologiasDesejadas &&
        e1?.clienteId == e2?.clienteId &&
        listEquality.equals(e1?.anexos, e2?.anexos) &&
        e1?.anexoUrl == e2?.anexoUrl &&
        e1?.contato == e2?.contato &&
        e1?.dataCriacao == e2?.dataCriacao &&
        e1?.prazo == e2?.prazo &&
        e1?.criadorUID == e2?.criadorUID &&
        e1?.criadorTipo == e2?.criadorTipo &&
        listEquality.equals(e1?.recusadosPor, e2?.recusadosPor) &&
        e1?.temDemandas == e2?.temDemandas;
  }

  @override
  int hash(DemandasRecord? e) => const ListEquality().hash([
        e?.titulo,
        e?.descricao,
        e?.status,
        e?.tipoProjeto,
        e?.tecnologiasDesejadas,
        e?.clienteId,
        e?.anexos,
        e?.anexoUrl,
        e?.contato,
        e?.dataCriacao,
        e?.prazo,
        e?.criadorUID,
        e?.criadorTipo,
        e?.recusadosPor,
        e?.temDemandas
      ]);

  @override
  bool isValidKey(Object? o) => o is DemandasRecord;
}
