import 'package:n42_wallet/features/browser/api/browser_api.dart';
import 'package:n42_wallet/features/browser/widgets/browser_collection_form_field.dart';
import 'package:n42_wallet/features/browser/models/browser_collection_model.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';

class BrowserCollectionInfo extends StatefulWidget {
  final BrowserCollectionModel collectionModel;
  const BrowserCollectionInfo(this.collectionModel, {super.key});

  @override
  State<BrowserCollectionInfo> createState() => _BrowserCollectionInfoState();
}

class _BrowserCollectionInfoState extends State<BrowserCollectionInfo> {
  late final BrowserApi browserApi = BrowserApi();
  final TextEditingController titleEditingController = TextEditingController();
  final FocusNode titleNode = FocusNode();
  final TextEditingController urlEditingController = TextEditingController();
  final FocusNode urlNode = FocusNode();
  final TextEditingController descEditingController = TextEditingController();
  final FocusNode descNode = FocusNode();

  String titleErrorMessage = "";
  String urlErrorMessage = "";
  String descErrorMessage = "";
  bool _saving = false;
  bool _deleting = false;

  @override
  void initState() {
    super.initState();
    titleEditingController.text = widget.collectionModel.name ?? "";
    urlEditingController.text = widget.collectionModel.url ?? "";
    descEditingController.text = widget.collectionModel.desc ?? "";
  }

  @override
  void dispose() {
    titleEditingController.dispose();
    urlEditingController.dispose();
    descEditingController.dispose();
    titleNode.dispose();
    urlNode.dispose();
    descNode.dispose();
    super.dispose();
  }

  Future<void> deleteCollection() async {
    if (_deleting) return;
    final confirmed = await AppDialog.confirm(
      context,
      title: S.of(context).g_key_113,
      message: S.of(context).g_ui3_delete_bookmark_confirm,
      confirmText: S.of(context).g_key_113,
      danger: true,
    );
    if (!confirmed || !mounted) return;
    setState(() => _deleting = true);
    bool completedWithExit = false;
    try {
      await browserApi.deleteBrowserCollection(widget.collectionModel.id!);
      if (!mounted) return;
      ToastUtils.show(S.of(context).g_key_address_5);
      completedWithExit = true;
      Navigator.pop(context, "delete");
    } finally {
      if (mounted && !completedWithExit) {
        setState(() => _deleting = false);
      }
    }
  }

  Future<void> _saveUrl() async {
    if (_saving) return;
    widget.collectionModel.name = titleEditingController.text.trim();
    if (widget.collectionModel.name == "") {
      setState(() => titleErrorMessage = S.of(context).g_browser_key4);
      return;
    }
    widget.collectionModel.url = urlEditingController.text.trim();
    if (widget.collectionModel.url == "") {
      setState(() => urlErrorMessage = S.of(context).g_browser_key4);
      return;
    }
    widget.collectionModel.desc = descEditingController.text;
    setState(() {
      _saving = true;
      titleErrorMessage = "";
      urlErrorMessage = "";
    });
    bool completedWithExit = false;
    try {
      await browserApi.updateBrowsercollection(widget.collectionModel);
      if (!mounted) return;
      ToastUtils.show(S.of(context).g_key_185);
      completedWithExit = true;
      Navigator.pop(context, "save");
    } finally {
      if (mounted && !completedWithExit) {
        setState(() => _saving = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).g_browser_key5,
        actions: [
          AppTapArea(
            onTap: _deleting ? null : deleteCollection,
            tooltip: S.of(context).g_key_113,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: AppSpacing.space8),
              height: 20.0,
              child: _deleting
                  ? SizedBox(
                      height: AppSpacing.space6,
                      width: AppSpacing.space6,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColorTokens.of(context).brand,
                      ),
                    )
                  : Icon(Icons.delete, color: AppColorTokens.of(context).brand),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    titleWidget(),
                    urlWidget(),
                    descWidget(),
                    SizedBox(height: 60.0),
                  ],
                ),
              ),
            ),
            Positioned(bottom: 0, left: 0, right: 0, child: saveWidget()),
          ],
        ),
      ),
    );
  }

  /// Shared form field builder to eliminate repetition across title/url/desc.
  Widget _buildFormField({
    required String label,
    required String hintText,
    required TextEditingController controller,
    required FocusNode focusNode,
    required FocusNode nextFocusNode,
    required String errorMessage,
    int maxLines = 1,
  }) {
    return BrowserCollectionFormField(
      label: label,
      hintText: hintText,
      controller: controller,
      focusNode: focusNode,
      nextFocusNode: nextFocusNode,
      errorMessage: errorMessage,
      maxLines: maxLines,
    );
  }

  Widget titleWidget() => _buildFormField(
    label: S.of(context).g_browser_key6,
    hintText: S.of(context).g_browser_key7,
    controller: titleEditingController,
    focusNode: titleNode,
    nextFocusNode: urlNode,
    errorMessage: titleErrorMessage,
  );

  Widget urlWidget() => _buildFormField(
    label: S.of(context).g_browser_key8,
    hintText: S.of(context).g_browser_key1,
    controller: urlEditingController,
    focusNode: urlNode,
    nextFocusNode: descNode,
    errorMessage: urlErrorMessage,
  );

  Widget descWidget() => _buildFormField(
    label: S.of(context).g_browser_key9,
    hintText: S.of(context).g_browser_key10,
    controller: descEditingController,
    focusNode: descNode,
    nextFocusNode: titleNode,
    errorMessage: descErrorMessage,
    maxLines: 5,
  );
  Widget saveWidget() {
    return Container(
      // minHeight, not height: a fixed 74px box squeezed the 44pt button
      // to 42pt@375 / 31pt@320.
      constraints: BoxConstraints(minHeight: 74.0),
      width: double.infinity,
      color: AppColorTokens.of(context).bgBase,
      padding: EdgeInsets.all(AppSpacing.space8),
      child: AppButton(label: S.of(context).g_key_115, onPressed: _saveUrl),
    );
  }
}
