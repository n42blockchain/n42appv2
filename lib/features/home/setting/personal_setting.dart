import 'package:flutter/services.dart';
import 'package:n42_wallet/core/app/app_globals.dart';
import 'package:n42_wallet/features/component/pages/setting_share.dart';
import 'package:n42_wallet/features/home/widgets/setting_group.dart';
import 'package:n42_wallet/features/wallet/services/ens_service.dart';

import 'package:n42_wallet/shared/domain/entities/user_info.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/image_network.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

part 'personal_setting_fields.dart';

class PersonalSetting extends StatefulWidget {
  const PersonalSetting({super.key});

  @override
  State<PersonalSetting> createState() => _PersonalSettingState();
}

class _PersonalSettingState extends State<PersonalSetting> {
  UserInfo? userInfo;
  String? _ensName;
  bool _ensLoading = false;

  @override
  void initState() {
    super.initState();
    userInfo = AppGlobals.userInfo;
    _resolveEnsName();
  }

  Future<void> _resolveEnsName() async {
    final addr = userInfo?.walletAddr ?? '';
    if (addr.isEmpty) return;
    setState(() => _ensLoading = true);
    try {
      final name = await EnsServiceProvider.instance.resolveAddress(addr);
      if (mounted && name != null && name.isNotEmpty) {
        setState(() => _ensName = name);
      }
    } catch (_) {
    } finally {
      if (mounted) setState(() => _ensLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final hasInvite = (userInfo?.inviteCode ?? '').isNotEmpty;
    final hasAddress = (userInfo?.walletAddr ?? '').isNotEmpty;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBarWidget(text: S.of(context).personalInformation),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
          child: Column(
            children: [
              buildAvatar(),
              SettingGroup(
                dividerIndent: AppSpacing.space8,
                children: [
                  _buildField(S.of(context).login_email, userInfo?.email),
                  if (hasInvite) buildInviteCodeRow(),
                  _buildField(S.of(context).g_key_uuid, userInfo?.uuid),
                  if (hasAddress) buildEnsRow(),
                ],
              ),
              SizedBox(height: AppSpacing.space12),
            ],
          ),
        ),
      ),
    );
  }
}
