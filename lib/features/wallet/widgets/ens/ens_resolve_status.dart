/// ENS 解析状态。
enum EnsResolveStatus {
  /// 空闲状态
  idle,

  /// 正在解析
  resolving,

  /// 解析成功
  resolved,

  /// 解析失败
  failed,
}
