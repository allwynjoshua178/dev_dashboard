import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ==========================================
// 1. Snippet Data Model
// ==========================================
class Snippet {
  final String id;
  final String title;
  final String language;
  final String code;
  final DateTime createdAt;

  Snippet({
    required this.id,
    required this.title,
    required this.language,
    required this.code,
    required this.createdAt,
  });

  static List<Snippet> get initialSnippets => [
    Snippet(
      id: '1',
      title: 'Flutter AnimatedBuilder Rotation',
      language: 'Dart',
      code: '''AnimatedBuilder(
  animation: _controller,
  builder: (context, child) {
    return Transform.rotate(
      angle: _controller.value * 2.0 * math.pi,
      child: child,
    );
  },
  child: const Icon(Icons.refresh, size: 48),
)''',
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    Snippet(
      id: '2',
      title: 'Flutter Riverpod StateProvider',
      language: 'Dart',
      code: '''final counterProvider = StateProvider<int>((ref) => 0);

class CounterWidget extends ConsumerWidget {
  const CounterWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider);
    return Text('Count: \$count');
  }
}''',
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    Snippet(
      id: '3',
      title: 'Python Fast Async Web Fetcher',
      language: 'Python',
      code: '''import asyncio
import aiohttp

async def fetch(url):
    async with aiohttp.ClientSession() as session:
        async with session.get(url) as response:
            return await response.json()

# Run concurrent fetch
results = asyncio.run(fetch("https://api.github.com"))
print(results)''',
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    Snippet(
      id: '4',
      title: 'JavaScript Debounce Utility',
      language: 'JavaScript',
      code: '''function debounce(func, wait = 300) {
  let timeout;
  return function (...args) {
    clearTimeout(timeout);
    timeout = setTimeout(() => func.apply(this, args), wait);
  };
}

const onSearch = debounce((query) => searchApi(query), 500);''',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Snippet(
      id: '5',
      title: 'TypeScript Generic Result Type',
      language: 'TypeScript',
      code: '''type Result<T, E = Error> = 
  | { success: true; data: T }
  | { success: false; error: E };

function handle<T>(promise: Promise<T>): Promise<Result<T>> {
  return promise
    .then(data => ({ success: true as const, data }))
    .catch(error => ({ success: false as const, error }));
}''',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Snippet(
      id: '6',
      title: 'SQL Window Function Ranking',
      language: 'SQL',
      code: '''SELECT 
    employee_id,
    department_id,
    salary,
    DENSE_RANK() OVER (
        PARTITION BY department_id 
        ORDER BY salary DESC
    ) as salary_rank
FROM employees;''',
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
    Snippet(
      id: '7',
      title: 'Rust Safe Mutex Pattern',
      language: 'Rust',
      code: '''use std::sync::{Arc, Mutex};
use std::thread;

let counter = Arc::new(Mutex::new(0));
let mut handles = vec![];

for _ in 0..10 {
    let counter_clone = Arc::clone(&counter);
    let handle = thread::spawn(move || {
        let mut num = counter_clone.lock().unwrap();
        *num += 1;
    });
    handles.push(handle);
}''',
      createdAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
  ];
}

// ==========================================
// 2. Language Vault Definition
// ==========================================
class LanguageVault {
  final String name;
  final IconData icon;
  final Color color;

  const LanguageVault({
    required this.name,
    required this.icon,
    required this.color,
  });

  static List<LanguageVault> get defaultVaults => [
    const LanguageVault(
      name: 'All',
      icon: Icons.all_inclusive_rounded,
      color: Colors.deepPurpleAccent,
    ),
    const LanguageVault(
      name: 'Dart',
      icon: Icons.flutter_dash_rounded,
      color: Color(0xFF40C4FF),
    ),
    const LanguageVault(
      name: 'Python',
      icon: Icons.terminal_rounded,
      color: Color(0xFFFFD54F),
    ),
    const LanguageVault(
      name: 'JavaScript',
      icon: Icons.javascript_rounded,
      color: Color(0xFFFFB74D),
    ),
    const LanguageVault(
      name: 'TypeScript',
      icon: Icons.code_rounded,
      color: Color(0xFF4FC3F7),
    ),
    const LanguageVault(
      name: 'SQL',
      icon: Icons.storage_rounded,
      color: Color(0xFF81C784),
    ),
    const LanguageVault(
      name: 'Rust',
      icon: Icons.memory_rounded,
      color: Color(0xFFFF8A65),
    ),
    const LanguageVault(
      name: 'Go',
      icon: Icons.bolt_rounded,
      color: Color(0xFF00E5FF),
    ),
    const LanguageVault(
      name: 'C++',
      icon: Icons.developer_mode_rounded,
      color: Color(0xFFBA68C8),
    ),
  ];
}

// ==========================================
// 3. Vaults Screen (Multi-Language Vaults)
// ==========================================
class VaultsScreen extends StatefulWidget {
  final String? initialVault;

  const VaultsScreen({super.key, this.initialVault});

  @override
  State<VaultsScreen> createState() => _VaultsScreenState();
}

class _VaultsScreenState extends State<VaultsScreen> {
  late String _selectedVault;
  final List<Snippet> _snippets = List.from(Snippet.initialSnippets);
  final List<LanguageVault> _vaults = List.from(LanguageVault.defaultVaults);

  @override
  void initState() {
    super.initState();
    _selectedVault = widget.initialVault ?? 'All';
  }

  List<String> get _availableLanguages =>
      _vaults.where((v) => v.name != 'All').map((v) => v.name).toList();

  List<Snippet> get _filteredSnippets {
    if (_selectedVault == 'All') {
      return _snippets;
    }
    return _snippets
        .where((s) => s.language.toLowerCase() == _selectedVault.toLowerCase())
        .toList();
  }

  int _countForVault(String vaultName) {
    if (vaultName == 'All') return _snippets.length;
    return _snippets
        .where((s) => s.language.toLowerCase() == vaultName.toLowerCase())
        .length;
  }

  void _addLanguageVault(String name, IconData icon, Color color) {
    // Prevent duplicate language names
    final exists = _vaults.any(
      (v) => v.name.toLowerCase() == name.toLowerCase(),
    );
    if (exists) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('"$name Vault" already exists!'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final newVault = LanguageVault(name: name, icon: icon, color: color);
    setState(() {
      _vaults.add(newVault);
      _selectedVault = newVault.name;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Icon(newVault.icon, color: newVault.color, size: 20),
            const SizedBox(width: 10),
            Text('Created "${newVault.name}" Vault!'),
          ],
        ),
        backgroundColor: const Color(0xFF1E1E2E),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _addSnippet(Snippet snippet) {
    setState(() {
      _snippets.insert(0, snippet);
      // Ensure the language exists in vaults
      final exists = _vaults.any(
        (v) => v.name.toLowerCase() == snippet.language.toLowerCase(),
      );
      if (!exists) {
        _vaults.add(
          LanguageVault(
            name: snippet.language,
            icon: Icons.code_rounded,
            color: Colors.tealAccent,
          ),
        );
      }
      if (_selectedVault != 'All' &&
          _selectedVault.toLowerCase() != snippet.language.toLowerCase()) {
        _selectedVault = snippet.language;
      }
    });
  }

  void _deleteSnippet(String id) {
    setState(() {
      _snippets.removeWhere((item) => item.id == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Snippet removed from vault'),
        behavior: SnackBarBehavior.floating,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _copyToClipboard(String code) {
    Clipboard.setData(ClipboardData(text: code));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Row(
          children: [
            Icon(
              Icons.check_circle_outline,
              color: Colors.greenAccent,
              size: 20,
            ),
            SizedBox(width: 10),
            Text('Snippet copied to clipboard!'),
          ],
        ),
        backgroundColor: const Color(0xFF1E1E2E),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showAddLanguageDialog() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF181824),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return _AddLanguageVaultForm(
          onAddVault: (name, icon, color) {
            _addLanguageVault(name, icon, color);
          },
        );
      },
    );
  }

  void _showAddSnippetBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF181824),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return _AddSnippetForm(
          availableLanguages: _availableLanguages,
          preselectedLanguage: _selectedVault == 'All'
              ? (_availableLanguages.isNotEmpty
                    ? _availableLanguages.first
                    : 'Dart')
              : _selectedVault,
          onAddSnippet: (newSnippet) {
            _addSnippet(newSnippet);
          },
        );
      },
    );
  }

  Color _getLanguageColor(String language) {
    final vault = _vaults.firstWhere(
      (v) => v.name.toLowerCase() == language.toLowerCase(),
      orElse: () => const LanguageVault(
        name: 'Other',
        icon: Icons.code,
        color: Colors.deepPurpleAccent,
      ),
    );
    return vault.color;
  }

  @override
  Widget build(BuildContext context) {
    final activeVault = _vaults.firstWhere(
      (v) => v.name.toLowerCase() == _selectedVault.toLowerCase(),
      orElse: () => _vaults.first,
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0F0F16),
      appBar: AppBar(
        backgroundColor: const Color(0xFF161622),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new,
            color: Colors.white,
            size: 20,
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: activeVault.color.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(activeVault.icon, color: activeVault.color, size: 20),
            ),
            const SizedBox(width: 10),
            Text(
              _selectedVault == 'All'
                  ? 'Dev Snippet Vaults'
                  : '$_selectedVault Vault',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 19,
                color: Colors.white,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Add Language Vault',
            icon: const Icon(
              Icons.create_new_folder_outlined,
              color: Colors.deepPurpleAccent,
            ),
            onPressed: _showAddLanguageDialog,
          ),
          IconButton(
            tooltip: 'Add Snippet',
            icon: const Icon(
              Icons.add_circle_outline,
              color: Colors.deepPurpleAccent,
            ),
            onPressed: _showAddSnippetBottomSheet,
          ),
        ],
      ),
      body: Column(
        children: [
          // 1. Language Vaults Horizontal Selector with '+' Button after C++
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFF14141F),
              border: Border(
                bottom: BorderSide(color: Colors.white.withValues(alpha: 0.05)),
              ),
            ),
            child: SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount:
                    _vaults.length +
                    1, // +1 for the '+' add language button at the end
                separatorBuilder: (context, index) => const SizedBox(width: 10),
                itemBuilder: (context, index) {
                  // The '+' Add Language button after all language vaults
                  if (index == _vaults.length) {
                    return InkWell(
                      borderRadius: BorderRadius.circular(22),
                      onTap: _showAddLanguageDialog,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.deepPurpleAccent.withValues(
                            alpha: 0.15,
                          ),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: Colors.deepPurpleAccent.withValues(
                              alpha: 0.5,
                            ),
                            style: BorderStyle.solid,
                          ),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.add_rounded,
                              size: 18,
                              color: Colors.deepPurpleAccent,
                            ),
                            SizedBox(width: 6),
                            Text(
                              'Add Language',
                              style: TextStyle(
                                color: Colors.deepPurpleAccent,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  // Language Vault Chip
                  final vault = _vaults[index];
                  final isSelected =
                      _selectedVault.toLowerCase() == vault.name.toLowerCase();
                  final count = _countForVault(vault.name);

                  return InkWell(
                    borderRadius: BorderRadius.circular(22),
                    onTap: () {
                      setState(() {
                        _selectedVault = vault.name;
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? vault.color.withValues(alpha: 0.2)
                            : const Color(0xFF20202F),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: isSelected
                              ? vault.color
                              : Colors.white.withValues(alpha: 0.08),
                          width: isSelected ? 1.5 : 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            vault.icon,
                            size: 16,
                            color: isSelected
                                ? vault.color
                                : Colors.grey.shade400,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            vault.name,
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.white
                                  : Colors.grey.shade300,
                              fontWeight: isSelected
                                  ? FontWeight.bold
                                  : FontWeight.w500,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? vault.color.withValues(alpha: 0.4)
                                  : Colors.black26,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '$count',
                              style: TextStyle(
                                color: isSelected
                                    ? Colors.white
                                    : Colors.grey.shade400,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // 2. Vault Header / Stats
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Text(
                      _selectedVault == 'All'
                          ? 'All Stored Snippets'
                          : '$_selectedVault Vault Snippets',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: activeVault.color.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: activeVault.color.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        '${_filteredSnippets.length} items',
                        style: TextStyle(
                          color: activeVault.color,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  'Tap code to copy',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                ),
              ],
            ),
          ),

          // 3. Snippet List
          Expanded(
            child: _filteredSnippets.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          activeVault.icon,
                          size: 70,
                          color: activeVault.color.withValues(alpha: 0.4),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No snippets in $_selectedVault Vault yet',
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Add your first $_selectedVault code snippet below!',
                          style: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: _showAddSnippetBottomSheet,
                          icon: const Icon(Icons.add_rounded),
                          label: Text('Add to $_selectedVault Vault'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: activeVault.color,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 20,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                    itemCount: _filteredSnippets.length,
                    itemBuilder: (context, index) {
                      final snippet = _filteredSnippets[index];
                      final badgeColor = _getLanguageColor(snippet.language);

                      return Card(
                        margin: const EdgeInsets.only(bottom: 18),
                        color: const Color(0xFF181826),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                          side: BorderSide(
                            color: Colors.white.withValues(alpha: 0.08),
                          ),
                        ),
                        elevation: 3,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Snippet Header: Title & Language Badge
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          snippet.title,
                                          style: const TextStyle(
                                            fontSize: 17,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 10,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            color: badgeColor.withValues(
                                              alpha: 0.15,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                            border: Border.all(
                                              color: badgeColor.withValues(
                                                alpha: 0.4,
                                              ),
                                            ),
                                          ),
                                          child: Text(
                                            snippet.language,
                                            style: TextStyle(
                                              color: badgeColor,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  IconButton(
                                    tooltip: 'Copy Code',
                                    icon: const Icon(
                                      Icons.copy_rounded,
                                      color: Colors.deepPurpleAccent,
                                      size: 20,
                                    ),
                                    onPressed: () =>
                                        _copyToClipboard(snippet.code),
                                  ),
                                  IconButton(
                                    tooltip: 'Delete Snippet',
                                    icon: Icon(
                                      Icons.delete_outline_rounded,
                                      color: Colors.red.shade400,
                                      size: 20,
                                    ),
                                    onPressed: () => _deleteSnippet(snippet.id),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 14),

                              // Monospace Code Container
                              Container(
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF0D0D15),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.05),
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Window header bar
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withValues(
                                          alpha: 0.03,
                                        ),
                                        borderRadius:
                                            const BorderRadius.vertical(
                                              top: Radius.circular(12),
                                            ),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 8,
                                            height: 8,
                                            decoration: const BoxDecoration(
                                              color: Color(0xFFFF5F56),
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Container(
                                            width: 8,
                                            height: 8,
                                            decoration: const BoxDecoration(
                                              color: Color(0xFFFFBD2E),
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Container(
                                            width: 8,
                                            height: 8,
                                            decoration: const BoxDecoration(
                                              color: Color(0xFF27C93F),
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          const Spacer(),
                                          Text(
                                            snippet.language.toLowerCase(),
                                            style: TextStyle(
                                              color: Colors.grey.shade500,
                                              fontSize: 11,
                                              fontFamily: 'monospace',
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Code snippet body
                                    Padding(
                                      padding: const EdgeInsets.all(14.0),
                                      child: SelectableText(
                                        snippet.code,
                                        style: const TextStyle(
                                          fontFamily: 'monospace',
                                          fontSize: 13,
                                          color: Color(0xFFE0E0FF),
                                          height: 1.45,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      // Persistent Bottom Action Bar
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF161622),
          border: Border(
            top: BorderSide(color: Colors.white.withValues(alpha: 0.08)),
          ),
        ),
        child: SafeArea(
          child: SizedBox(
            height: 52,
            child: ElevatedButton.icon(
              onPressed: _showAddSnippetBottomSheet,
              icon: const Icon(Icons.add_rounded, size: 22),
              label: Text(
                _selectedVault == 'All'
                    ? 'Add Snippet'
                    : 'Add Snippet to $_selectedVault Vault',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: activeVault.color == Colors.deepPurpleAccent
                    ? Colors.deepPurpleAccent
                    : activeVault.color,
                foregroundColor: activeVault.color == Colors.deepPurpleAccent
                    ? Colors.white
                    : Colors.black87,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                elevation: 4,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 4. Add Language Vault Modal Form
// ==========================================
class _AddLanguageVaultForm extends StatefulWidget {
  final Function(String name, IconData icon, Color color) onAddVault;

  const _AddLanguageVaultForm({required this.onAddVault});

  @override
  State<_AddLanguageVaultForm> createState() => _AddLanguageVaultFormState();
}

class _AddLanguageVaultFormState extends State<_AddLanguageVaultForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();

  final List<Color> _presetColors = const [
    Color(0xFF40C4FF), // Blue
    Color(0xFFFFD54F), // Amber
    Color(0xFFFFB74D), // Orange
    Color(0xFF4FC3F7), // Light Blue
    Color(0xFF81C784), // Green
    Color(0xFFFF8A65), // Coral
    Color(0xFF00E5FF), // Cyan
    Color(0xFFBA68C8), // Purple
    Color(0xFFFF4081), // Pink
    Color(0xFF69F0AE), // Mint
  ];

  final List<IconData> _presetIcons = const [
    Icons.code_rounded,
    Icons.terminal_rounded,
    Icons.developer_mode_rounded,
    Icons.memory_rounded,
    Icons.bolt_rounded,
    Icons.storage_rounded,
    Icons.language_rounded,
    Icons.integration_instructions_rounded,
    Icons.data_object_rounded,
    Icons.web_rounded,
  ];

  late Color _selectedColor;
  late IconData _selectedIcon;

  @override
  void initState() {
    super.initState();
    _selectedColor = _presetColors.first;
    _selectedIcon = _presetIcons.first;
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      widget.onAddVault(
        _nameController.text.trim(),
        _selectedIcon,
        _selectedColor,
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 24,
        bottom: bottomInset + 20,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: _selectedColor.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(
                          _selectedIcon,
                          color: _selectedColor,
                          size: 22,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'New Language Vault',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Language Name Input
              const Text(
                'Language Name',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _nameController,
                autofocus: true,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'e.g. Kotlin, Swift, Java, PHP, Ruby...',
                  hintStyle: TextStyle(color: Colors.grey.shade600),
                  filled: true,
                  fillColor: const Color(0xFF222233),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: const Icon(
                    Icons.label_outline_rounded,
                    color: Colors.deepPurpleAccent,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a language name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 18),

              // Color Palette Picker
              const Text(
                'Theme Color',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _presetColors.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final color = _presetColors[index];
                    final isSelected = _selectedColor == color;
                    return InkWell(
                      borderRadius: BorderRadius.circular(22),
                      onTap: () => setState(() => _selectedColor = color),
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: color,
                          shape: BoxShape.circle,
                          border: isSelected
                              ? Border.all(color: Colors.white, width: 3)
                              : null,
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: color.withValues(alpha: 0.6),
                                    blurRadius: 10,
                                    spreadRadius: 2,
                                  ),
                                ]
                              : null,
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                size: 20,
                                color: Colors.black,
                              )
                            : null,
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 18),

              // Icon Picker
              const Text(
                'Vault Icon',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 44,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: _presetIcons.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final icon = _presetIcons[index];
                    final isSelected = _selectedIcon == icon;
                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () => setState(() => _selectedIcon = icon),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? _selectedColor.withValues(alpha: 0.25)
                              : const Color(0xFF222233),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? _selectedColor
                                : Colors.transparent,
                            width: 2,
                          ),
                        ),
                        child: Icon(
                          icon,
                          color: isSelected
                              ? _selectedColor
                              : Colors.grey.shade400,
                          size: 22,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 26),

              // Submit Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.add_rounded, size: 22),
                  label: const Text(
                    'Create Language Vault',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _selectedColor == Colors.deepPurpleAccent
                        ? Colors.deepPurpleAccent
                        : _selectedColor,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// 5. Add Snippet Modal Bottom Sheet Form
// ==========================================
class _AddSnippetForm extends StatefulWidget {
  final List<String> availableLanguages;
  final String preselectedLanguage;
  final ValueChanged<Snippet> onAddSnippet;

  const _AddSnippetForm({
    required this.availableLanguages,
    required this.preselectedLanguage,
    required this.onAddSnippet,
  });

  @override
  State<_AddSnippetForm> createState() => _AddSnippetFormState();
}

class _AddSnippetFormState extends State<_AddSnippetForm> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _codeController = TextEditingController();
  late String _selectedLanguage;

  @override
  void initState() {
    super.initState();
    if (widget.availableLanguages.contains(widget.preselectedLanguage)) {
      _selectedLanguage = widget.preselectedLanguage;
    } else if (widget.availableLanguages.isNotEmpty) {
      _selectedLanguage = widget.availableLanguages.first;
    } else {
      _selectedLanguage = 'Dart';
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final newSnippet = Snippet(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        language: _selectedLanguage,
        code: _codeController.text.trim(),
        createdAt: DateTime.now(),
      );

      widget.onAddSnippet(newSnippet);
      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Added "${newSnippet.title}" to $_selectedLanguage Vault!',
          ),
          backgroundColor: Colors.deepPurpleAccent,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 24,
        bottom: bottomInset + 20,
      ),
      child: Form(
        key: _formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Modal Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.add_box_rounded,
                        color: Colors.deepPurpleAccent,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Add to $_selectedLanguage Vault',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Title Field
              const Text(
                'Snippet Title',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _titleController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: 'e.g. Binary Search Tree traversal',
                  hintStyle: TextStyle(color: Colors.grey.shade600),
                  filled: true,
                  fillColor: const Color(0xFF222233),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: const Icon(
                    Icons.title_rounded,
                    color: Colors.deepPurpleAccent,
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please provide a title';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              // Language Selector
              const Text(
                'Target Language Vault',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF222233),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _selectedLanguage,
                    dropdownColor: const Color(0xFF222233),
                    isExpanded: true,
                    icon: const Icon(
                      Icons.keyboard_arrow_down,
                      color: Colors.deepPurpleAccent,
                    ),
                    items: widget.availableLanguages.map((lang) {
                      return DropdownMenuItem<String>(
                        value: lang,
                        child: Text(
                          '$lang Vault',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (val) {
                      if (val != null) {
                        setState(() {
                          _selectedLanguage = val;
                        });
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Code Editor
              const Text(
                'Code',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 8),
              TextFormField(
                controller: _codeController,
                style: const TextStyle(
                  color: Color(0xFFE0E0FF),
                  fontFamily: 'monospace',
                  fontSize: 13,
                ),
                minLines: 6,
                maxLines: 12,
                decoration: InputDecoration(
                  hintText: '// Paste or write your code snippet here...',
                  hintStyle: TextStyle(
                    color: Colors.grey.shade600,
                    fontFamily: 'monospace',
                  ),
                  filled: true,
                  fillColor: const Color(0xFF0D0D15),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(
                      color: Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: Colors.deepPurpleAccent,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter code snippet';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),

              // Save CTA Button
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurpleAccent,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: Text(
                    'Save to $_selectedLanguage Vault',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
