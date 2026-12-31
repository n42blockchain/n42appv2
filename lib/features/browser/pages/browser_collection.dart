import 'package:n42_wallet/features/browser/pages/browser_collection_form.dart';
import 'package:n42_wallet/features/browser/pages/browser_collection_list.dart';
import 'package:n42_wallet/features/widgets/app_bar_widget.dart';
import 'package:n42_wallet/core/utils/toast_utils.dart';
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
  final TextEditingController urlEditingController = TextEditingController();
  final TextEditingController descEditingController = TextEditingController();

  String titleErrorMessage = "";
  String urlErrorMessage = "";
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
      setState(() => titleErrorMessage = S.of(context).g_browser_key7);
      return;
    }
    final url = urlEditingController.text.trim();
    if (url == "") {
      setState(() => urlErrorMessage = S.of(context).g_browser_key1);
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
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarWidget(
        text: S.of(context).g_browser_key5,
        actions: [
          IconButton(
            tooltip: S.of(context).g_browser_key3,
            icon: const Icon(Icons.list_alt),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => BrowserCollectionList(type: 1),
              ),
            ),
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
