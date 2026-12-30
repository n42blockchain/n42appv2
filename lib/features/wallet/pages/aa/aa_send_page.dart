// Copyright 2021-2026 N42 Inc. All rights reserved.
// Use of this source code is governed by a dual license:
// Apache License 2.0 and MIT License.
// See LICENSE file in the project root for full license information.

import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/wallet/aa/aa.dart' hide PaymasterType;
import 'package:n42_wallet/features/wallet/api/sender/aa_transfer_handler.dart';
import 'package:n42_wallet/features/wallet/api/chain_data_api.dart';
import 'package:n42_wallet/features/component/enums/coin_type.dart';
import 'package:n42_wallet/features/wallet/pages/aa/paymaster_select_page.dart';
import 'package:n42_wallet/features/wallet/pages/address_book/address_book_list.dart';
import 'package:n42_wallet/features/wallet/pages/send/send_utils.dart';
import 'package:n42_wallet/features/wallet/pages/send/wallet_security_verification.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/aa_transaction_preview.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/aa_gas_estimate_card.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/paymaster_option_card.dart';
import 'package:n42_wallet/features/wallet/widgets/aa/smart_account_card.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/features/widgets/section_parts.dart';

part 'aa_send_page_logic.dart';
part 'aa_send_page_widgets.dart';

/// AA 转账页面
class AASendPage extends StatefulWidget {
  final SmartAccount account;
  final String walletAddress;

  const AASendPage({
    super.key,
    required this.account,
    required this.walletAddress,
  });

  @override
  State<AASendPage> createState() => _AASendPageState();
}

class _AASendPageState extends State<AASendPage>
    with _AASendLogicMixin, _AASendWidgetsMixin {
  @override
  void initState() {
    super.initState();
    loadBalance();
  }

  @override
  void dispose() {
    disposeLogic();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(text: S.of(context).g_key_48),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.all(AppSpacing.space8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      spacing: AppSpacing.space12,
                      children: [
                        buildFromSection(),
                        buildToSection(),
                        buildAmountSection(),
                        buildPaymasterSection(),
                        buildGasSection(),
                      ],
                    ),
                  ),
                ),
                PageActionBar(child: buildSendButton()),
              ],
            ),
            if (isSending)
              Container(
                color: AppColorTokens.overlay,
                child: const Center(child: CircularProgressIndicator()),
              ),
          ],
        ),
      ),
    );
  }
}
