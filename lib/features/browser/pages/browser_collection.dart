import 'package:n42_wallet/features/browser/pages/browser_collection_list.dart';
import 'package:n42_wallet/features/browser/widgets/browser_collection_form_field.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
import 'package:n42_wallet/core/design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:n42_wallet/generated/l10n.dart';
import 'package:n42_wallet/features/browser/api/browser_api.dart';

class BrowserCollection extends StatefulWidget {
  final String title;
  final String url;

  const BrowserCollection(this.title, this.url, {super.key});

  @override
  BrowserCollectionState createState() => BrowserCollectionState();
}

class BrowserCollectionState extends State<BrowserCollection> {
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

  @override
  void initState() {
    super.initState();
    titleEditingController.text = widget.title;
    urlEditingController.text = widget.url;
  }

  Future<void> _saveUrl() async {
    if (_saving) return;
    final title = titleEditingController.text.trim();
    if (title == "") {
      setState(() => titleErrorMessage = S.of(context).g_browser_key4);
      return;
    }
    final url = urlEditingController.text.trim();
    if (url == "") {
      setState(() => urlErrorMessage = S.of(context).g_browser_key4);
      return;
    }
    final desc = descEditingController.text;
    setState(() {
      _saving = true;
      titleErrorMessage = "";
      urlErrorMessage = "";
    });
    bool completedWithExit = false;
    try {
      await BrowserApi().insertBrowserCollection(title, url, desc: desc);
      if (!mounted) return;
      ToastUtils.show(S.of(context).g_key_185);
      completedWithExit = true;
      Navigator.pop(context);
    } finally {
      if (mounted && !completedWithExit) {
        setState(() => _saving = false);
      }
    }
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text(
          S.of(context).g_browser_key5,
          style: AppTypography.title.copyWith(
            color: AppColorTokens.of(context).textPrimary,
          ),
        ),
        actions: [
          Tooltip(
            message: S.of(context).g_browser_key3,
            child: InkWell(
              onTap: () async {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => BrowserCollectionList(type: 1),
                  ),
                );
              },
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 15.0),
                alignment: Alignment.center,
                child: SizedBox(
                  width: 20,
                  height: 20,
                  child: Icon(
                    Icons.list_alt,
                    color: AppColorTokens.of(context).brand,
                  ),
                ),
              ),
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
