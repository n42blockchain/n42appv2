import 'package:n42_wallet/features/browser/api/browser_api.dart';
import 'package:n42_wallet/features/browser/models/browser_collection_model.dart';
import 'package:n42_wallet/features/browser/pages/browser_collection_form.dart';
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
  final TextEditingController urlEditingController = TextEditingController();
  final TextEditingController descEditingController = TextEditingController();

  String titleErrorMessage = "";
  String urlErrorMessage = "";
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
    final title = titleEditingController.text.trim();
    if (title == "") {
      setState(() => titleErrorMessage = S.of(context).g_browser_key7);
      return;
    }
    final url = urlEditingController.text.trim();
    if (url == "") {
      setState(() => urlErrorMessage = S.of(context).g_browser_key1);
      return;
    }
    // The list shows this very object: change it only once the input is valid.
    widget.collectionModel
      ..name = title
      ..url = url
      ..desc = descEditingController.text;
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
          IconButton(
            tooltip: S.of(context).g_key_113,
            onPressed: _deleting ? null : deleteCollection,
            icon: _deleting
                ? const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.delete),
          ),
        ],
      ),
      body: BrowserCollectionForm(
        title: titleEditingController,
        url: urlEditingController,
        desc: descEditingController,
        titleError: titleErrorMessage,
        urlError: urlErrorMessage,
        saving: _saving,
        onSave: _saveUrl,
      ),
    );
  }
}
