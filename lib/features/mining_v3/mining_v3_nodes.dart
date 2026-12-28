// The verification nodes a phone can mine against. Any node works for any
// device; the UI shows only node names, never addresses.

/// One verification node of the fleet.
class MiningV3Node {
  const MiningV3Node(this.id, this.name, this.url);

  /// Stable key stored in preferences.
  final String id;

  /// Name shown to users.
  final String name;

  /// The node's mobileverify base URL. Never shown in the UI.
  final String url;
}

const _v0Url = 'http://5.161.199.154:21012';
const _v6Url = 'http://188.245.191.239:21018';

const miningV3Nodes = <MiningV3Node>[
  MiningV3Node('us-1', 'US 1', _v0Url),
  MiningV3Node('fsn-1', 'Falkenstein 1', 'http://138.199.148.145:21013'),
  MiningV3Node('fsn-2', 'Falkenstein 2', 'http://138.199.148.145:21014'),
  MiningV3Node('fsn-3', 'Falkenstein 3', 'http://138.199.148.145:21015'),
  MiningV3Node('nbg-1', 'Nuremberg 1', 'http://188.245.191.239:21016'),
  MiningV3Node('nbg-2', 'Nuremberg 2', 'http://188.245.191.239:21017'),
  MiningV3Node('nbg-3', 'Nuremberg 3', _v6Url),
];

/// MobileVerify endpoints only. Never assign the new addresses automatically.
/// V0 and V6 share URLs with the original fleet but keep distinct selections.
const miningV3TestnetNodes = <MiningV3Node>[
  MiningV3Node('test-v0', 'V0 · Go', _v0Url),
  MiningV3Node('test-v1', 'V1 · Go', 'http://5.161.213.191:21013'),
  MiningV3Node('test-v2', 'V2 · n42-rs', 'http://5.161.199.154:21014'),
  MiningV3Node('test-v3', 'V3 · n42-rs', 'http://5.161.251.64:21015'),
  MiningV3Node('test-v4', 'V4 · n42-rs', 'http://5.161.249.184:21016'),
  MiningV3Node('test-v5', 'V5 · n42-26', 'http://138.199.148.145:21017'),
  MiningV3Node('test-v6', 'V6 · n42-26', _v6Url),
];

const _allNodes = [...miningV3Nodes, ...miningV3TestnetNodes];

/// Stored selection meaning "use this device's assigned node".
const miningV3AutoNodeId = 'auto';

MiningV3Node? miningV3NodeById(String? id) {
  for (final node in _allNodes) {
    if (node.id == id) return node;
  }
  return null;
}

MiningV3Node? miningV3NodeByUrl(String? url, {String? selectedId}) {
  final selected = miningV3NodeById(selectedId);
  if (selected != null && selected.url == url) return selected;
  for (final node in _allNodes) {
    if (node.url == url) return node;
  }
  return null;
}

/// Replaces node addresses in [text] (e.g. a native error) with node names.
String miningV3HideNodeAddresses(String text) {
  var result = text;
  for (final node in _allNodes) {
    final uri = Uri.parse(node.url);
    result = result
        .replaceAll(node.url, node.name)
        .replaceAll('${uri.host}:${uri.port}', node.name);
  }
  return result;
}
