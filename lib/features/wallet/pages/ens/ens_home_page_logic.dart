part of 'ens_home_page.dart';

/// Business logic mixin for [_EnsHomePageState].
///
/// Declares all shared state fields and contains data loading
/// and navigation methods.
mixin _EnsHomeLogicMixin on State<EnsHomePage> {
  final EnsRegistrationService ensService =
      EnsRegistrationServiceProvider.instance;

  List<OwnedEns> ownedNames = [];
  bool isLoading = true;
  String? errorMessage;
  int _loadVersion = 0;

  bool get _hasWalletAddress =>
      FeatureAddressUtils.isValidEvmAddress(widget.walletAddress);

  void _showUnsupportedSnack() {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(S.of(context).g_key_bridge_chain_not_supported)),
    );
  }

  Future<void> loadOwnedNames() async {
    if (!mounted) return;
    final loadVersion = ++_loadVersion;
    if (!_hasWalletAddress) {
      setState(() {
        isLoading = false;
        errorMessage = null;
        ownedNames = const [];
      });
      return;
    }

    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    final result = await ensService.getOwnedNames(widget.walletAddress);

    if (mounted && loadVersion == _loadVersion) {
      setState(() {
        isLoading = false;
        if (!result.error && result.data != null) {
          ownedNames = List<OwnedEns>.from(result.data! as List<OwnedEns>);
        } else {
          errorMessage = S.of(context).g_key_5;
        }
      });
    }
  }

  void navigateToSearch() {
    if (!_hasWalletAddress) {
      _showUnsupportedSnack();
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) =>
            EnsSearchPage(walletAddress: widget.walletAddress),
      ),
    ).then((_) {
      if (!mounted) return;
      loadOwnedNames();
    });
  }

  Future<void> openDashboard() => _openManager('dashboard');

  Future<void> navigateToManagement(OwnedEns ens) => _openManager(ens.name);

  Future<void> _openManager(String page) async {
    final uri = Uri(
      scheme: 'https',
      host: 'app.ens.domains',
      pathSegments: [page],
    );
    await InAppBrowser.open(context, uri.toString());
    if (mounted) await loadOwnedNames();
  }
}
