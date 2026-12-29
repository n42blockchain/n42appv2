part of 'home_draw_page.dart';

/// Whether the drawer should show its bottom login/logout button.
///
/// In a chat-only session the top account card already has a Chat badge, so a
/// second Chat button at the bottom is redundant.
bool shouldShowDrawerAuthButton({
  required bool isWalletLoggedIn,
  required bool isChatLoggedIn,
}) {
  return isWalletLoggedIn || !isChatLoggedIn;
}

// ── Drawer widget components ─────────────────────────────────────────────────

extension on _HomeDrawPageState {
  void _closeDrawer() {
    final scaffold = Scaffold.maybeOf(context);
    if (scaffold != null && scaffold.hasDrawer) {
      scaffold.closeDrawer();
    }
  }

  /// The "Chat" badge opens the message home.
  void _openChat() {
    _closeDrawer();
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => N42Chat.chatWidget()),
    );
  }

  /// Avatar, name and Matrix ID open the chat "Me" tab.
  ///
  /// Entering through [ChatMeEntry] (chat shell + auto-select Me tab) keeps the
  /// bottom navigation and the visible back-to-host arrow, unlike pushing
  /// N42Chat.profileWidget() directly.
  void _openChatProfile() {
    _closeDrawer();
    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (_) => const ChatMeEntry()),
    );
  }

  /// "My QR Code" enters the chat shell and opens its native MyQRCodePage,
  /// so the QR payload/style stays identical to the chat Me tab entry.
  void _openChatInvite() {
    _closeDrawer();
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (_) => const ChatMeEntry(openMyQrCode: true),
      ),
    );
  }

  Widget buildUserAccount(dynamic currentUser) {
    final chatUser = _chatUser ?? N42Chat.currentUser;
    final userInfo = AppGlobals.userInfo;
    final isChatLoggedIn = N42Chat.isLoggedIn;
    final isWalletLoggedIn = currentUser != null || userInfo != null;
    final isChatOnlySession = isChatLoggedIn && !isWalletLoggedIn;

    final displayName =
        chatUser?.displayName ?? currentUser?.name ?? userInfo?.name;
    final displayAvatar =
        chatUser?.avatarUrl ?? currentUser?.image ?? userInfo?.image ?? '';
    final displayEmail =
        chatUser?.userId ?? currentUser?.email ?? userInfo?.email ?? '';
    final isLoggedIn = isChatLoggedIn || isWalletLoggedIn;
    final tokens = AppColorTokens.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppSpacing.space6),
      padding: EdgeInsets.all(AppSpacing.space4),
      decoration: BoxDecoration(
        color: tokens.brandSubtle,
        borderRadius: AppRadius.brXl,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Material(
                color: Colors.transparent,
                shape: const CircleBorder(),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  key: const ValueKey<String>('drawer_chat_avatar'),
                  onTap: _openChatProfile,
                  // Same action as the labelled name area next to it.
                  excludeFromSemantics: true,
                  child: Container(
                    width: AppTouch.target,
                    height: AppTouch.target,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppSpacing.space8),
                      boxShadow: [
                        BoxShadow(
                          color: AppColorTokens.of(context).brand
                              .withValues(alpha: 0.2),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.hardEdge,
                    child: ImageNetWork(
                      imageUrl: displayAvatar,
                      placeholder: "assets/img/person_def_1.png",
                    ),
                  ),
                ),
              ),
              SizedBox(width: AppSpacing.space4),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Material(
                            type: MaterialType.transparency,
                            child: InkWell(
                              key: const ValueKey<String>('drawer_chat_name'),
                              onTap: _openChatProfile,
                              borderRadius: AppRadius.brMd,
                              child: Container(
                                constraints: const BoxConstraints(
                                  minHeight: 28,
                                ),
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  isLoggedIn
                                      ? (displayName ?? '-')
                                      : S.of(context).g_key_login,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.headline.copyWith(
                                    color: tokens.textPrimary,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (isChatOnlySession) ...[
                          SizedBox(width: AppSpacing.space2),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              key: const ValueKey<String>('drawer_chat_badge'),
                              onTap: _openChat,
                              borderRadius: AppRadius.brPill,
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSpacing.space2,
                                  vertical: AppSpacing.space2,
                                ),
                                decoration: BoxDecoration(
                                  color: tokens.brand.withValues(alpha: 0.12),
                                  borderRadius: AppRadius.brPill,
                                ),
                                child: Text(
                                  S.of(context).g_key_squad,
                                  style: AppTypography.captionSm.copyWith(
                                    color: tokens.brandOnTint,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    if (isLoggedIn) ...[
                      SizedBox(height: AppSpacing.space2),
                      Material(
                        type: MaterialType.transparency,
                        child: InkWell(
                          onTap: _openChatProfile,
                          excludeFromSemantics: true,
                          borderRadius: AppRadius.brMd,
                          child: Text(
                            displayEmail,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTypography.caption.copyWith(
                              color: tokens.textSubtitle,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.space4),
          AppButton(
            key: const ValueKey<String>('drawer_chat_invite'),
            label: chat_l10n.S.of(context)?.commonMyQrCode ?? 'My QR Code',
            icon: Icons.qr_code_2,
            onPressed: _openChatInvite,
          ),
        ],
      ),
    );
  }

  /// 登录/退出按钮 - 使用 Chat 插件登录状态
  Widget buildLoginLogoutButton(dynamic currentUser) {
    final isChatLoggedIn = N42Chat.isLoggedIn;
    final isWalletLoggedIn = currentUser != null || AppGlobals.userInfo != null;
    if (!shouldShowDrawerAuthButton(
      isWalletLoggedIn: isWalletLoggedIn,
      isChatLoggedIn: isChatLoggedIn,
    )) {
      return const SizedBox.shrink();
    }
    final showWalletLogout = isWalletLoggedIn;
    // Red label / icon on the 10% red tint: shifted to reach 4.5:1.
    final dangerOnTint = AppContrast.textOnTint(
      AppColorTokens.of(context).danger,
      [AppColorTokens.of(context).bgBase],
      dark: Theme.of(context).brightness == Brightness.dark,
      alpha: 0.1,
    );

    return Container(
      margin: EdgeInsets.symmetric(horizontal: AppSpacing.space6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          key: const ValueKey<String>('drawer_auth_button'),
          onTap: () async {
            if (showWalletLogout) {
              final res = await tipsDialog2(
                context,
                S.of(context).g_key_logout_sure,
              );
              if (!mounted) return;
              if (res != null && res) {
                try {
                  await AppGlobals.logout();
                  if (!mounted) return;
                  Scaffold.of(context).closeDrawer();
                } catch (err) {
                  AppLogger.w('HomeDraw', 'logout err: $err');
                }
              }
            } else {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => N42Chat.chatWidget()),
              );
              Scaffold.of(context).closeDrawer();
            }
          },
          borderRadius: AppRadius.brMd,
          child: Container(
            constraints: BoxConstraints(minHeight: AppTouch.target),
            padding: EdgeInsets.symmetric(horizontal: AppSpacing.space4),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: showWalletLogout
                  ? AppColorTokens.of(context).danger.withValues(alpha: 0.1)
                  : AppColorTokens.of(context).brand.withValues(alpha: 0.1),
              borderRadius: AppRadius.brXl,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  showWalletLogout ? Icons.logout_rounded : Icons.chat_rounded,
                  size: AppSpacing.space6,
                  color: showWalletLogout
                      ? dangerOnTint
                      : AppColorTokens.of(context).brand,
                ),
                SizedBox(width: AppSpacing.space4),
                Flexible(
                  child: Text(
                    showWalletLogout
                        ? S.of(context).g_key_logout
                        : S.of(context).g_key_login,
                    style: AppTypography.bodyStrong.copyWith(
                      color: showWalletLogout
                          ? dangerOnTint
                          : AppColorTokens.of(context).brandOnTint,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
