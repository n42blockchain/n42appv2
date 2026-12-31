part of 'aa_account_create_page.dart';

/// Helper functions mixin for [_AAAccountCreatePageState].
///
/// Provides the localised description of each account type.
/// Applied before [_AAAccountCreateFormMixin] in the with-clause so that
/// form widgets can access it directly.
mixin _AAAccountCreateHelpersMixin on State<AAAccountCreatePage> {
  String _getTypeDescription(SmartAccountType type) {
    switch (type) {
      case SmartAccountType.simpleAccount:
        return S.of(context).g_key_aa_simple_desc;
      case SmartAccountType.simple7702Account:
        return S.of(context).g_key_aa_eip7702_desc;
      case SmartAccountType.safe:
        return S.of(context).g_key_aa_safe_desc;
      case SmartAccountType.kernel:
        return S.of(context).g_key_aa_kernel_desc;
      // Bug 5 fix: was returning '' for biconomy, now returns proper description
      case SmartAccountType.biconomy:
        return S.of(context).g_key_aa_biconomy_desc;
      case SmartAccountType.custom:
        return '';
    }
  }
}
