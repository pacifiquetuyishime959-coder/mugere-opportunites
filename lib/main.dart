import 'package:flutter/material.dart';
import 'data/mugere_data.dart';

void main() {
  runApp(const MugereApp());
}

class MugereApp extends StatefulWidget {
  const MugereApp({super.key});

  @override
  State<MugereApp> createState() => _MugereAppState();
}

class _MugereAppState extends State<MugereApp> {
  bool _isKirundi = false;
  bool _entered = false;
  String _userName = 'Jeune de Mugere';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MUGERE OPPORTUNITÉS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF2E7D32),
          primary: const Color(0xFF2E7D32),
          secondary: const Color(0xFFEF6C00),
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF4F8F4),
      ),
      home: !_entered
          ? MugereWelcomeScreen(
              isKirundi: _isKirundi,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onEnter: (name) {
                setState(() {
                  _userName = name.trim().isEmpty ? 'Jeune' : name.trim();
                  _entered = true;
                });
              },
            )
          : MugereMainShell(
              isKirundi: _isKirundi,
              userName: _userName,
              onLanguageChanged: (v) => setState(() => _isKirundi = v),
              onLogout: () => setState(() => _entered = false),
            ),
    );
  }
}

class MugereWelcomeScreen extends StatefulWidget {
  final bool isKirundi;
  final ValueChanged<bool> onLanguageChanged;
  final ValueChanged<String> onEnter;

  const MugereWelcomeScreen({
    super.key,
    required this.isKirundi,
    required this.onLanguageChanged,
    required this.onEnter,
  });

  @override
  State<MugereWelcomeScreen> createState() => _MugereWelcomeScreenState();
}

class _MugereWelcomeScreenState extends State<MugereWelcomeScreen> {
  final _nameCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF388E3C)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Icon(Icons.trending_up, color: Colors.white, size: 34),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'MUGERE OPPORTUNITÉS',
                          style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    rn
                        ? '« Ubuhinga bwawe bukwiye akazi. Duhindure ubumenyi mu mahera. »'
                        : '« Ton talent mérite une opportunité. Transformons nos compétences en revenus. »',
                    style: const TextStyle(color: Colors.amberAccent, fontSize: 14.5, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    rn
                        ? 'Akazi, ibikorwa vy’ubuhinga, imigambi n’inyigisho i Mugere.'
                        : 'Emploi local, services, métiers et entrepreneuriat à Mugere.',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '1. Hitamwo ururimi' : '1. Choisir la langue',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(value: false, label: Text('Français'), icon: Icon(Icons.language)),
                ButtonSegment(value: true, label: Text('Kirundi'), icon: Icon(Icons.translate)),
              ],
              selected: {rn},
              onSelectionChanged: (s) => widget.onLanguageChanged(s.first),
            ),
            const SizedBox(height: 20),
            Text(
              rn ? '2. Izina ryawe' : '2. Nom et prénom',
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _nameCtrl,
              decoration: InputDecoration(
                hintText: rn ? 'Akarorero: Juste N.' : 'Ex: Juste N.',
                border: const OutlineInputBorder(),
                filled: true,
                fillColor: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2E7D32),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                icon: const Icon(Icons.arrow_forward),
                label: Text(
                  rn ? 'Tangura' : 'Entrer dans l’application',
                  style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold),
                ),
                onPressed: () => widget.onEnter(_nameCtrl.text),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => widget.onEnter('Visiteur'),
              child: Text(rn ? 'Bandanya nk’umushitsi' : 'Continuer comme visiteur'),
            ),
          ],
        ),
      ),
    );
  }
}

class MugereMainShell extends StatefulWidget {
  final bool isKirundi;
  final String userName;
  final ValueChanged<bool> onLanguageChanged;
  final VoidCallback onLogout;

  const MugereMainShell({
    super.key,
    required this.isKirundi,
    required this.userName,
    required this.onLanguageChanged,
    required this.onLogout,
  });

  @override
  State<MugereMainShell> createState() => _MugereMainShellState();
}

class _MugereMainShellState extends State<MugereMainShell> {
  int _tab = 0;

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    final pages = [
      JobsScreen(isKirundi: rn),
      ServicesScreen(isKirundi: rn, userName: widget.userName),
      TradesScreen(isKirundi: rn),
      BusinessIdeasScreen(isKirundi: rn),
      IncomeTrackerScreen(isKirundi: rn),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2E7D32),
        foregroundColor: Colors.white,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('MUGERE OPPORTUNITÉS', style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            Text(
              '${rn ? "Murakaza neza" : "Bonjour"}, ${widget.userName}',
              style: const TextStyle(fontSize: 11, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: widget.onLogout,
          ),
          TextButton(
            onPressed: () => widget.onLanguageChanged(!rn),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
              child: Text(
                rn ? 'FR' : 'RN',
                style: const TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.bold, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
      body: pages[_tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.work_outline),
            selectedIcon: const Icon(Icons.work),
            label: rn ? 'Akazi' : 'Travail',
          ),
          NavigationDestination(
            icon: const Icon(Icons.handyman_outlined),
            selectedIcon: const Icon(Icons.handyman),
            label: rn ? 'Serivisi' : 'Services',
          ),
          NavigationDestination(
            icon: const Icon(Icons.school_outlined),
            selectedIcon: const Icon(Icons.school),
            label: rn ? 'Imyuga' : 'Métiers',
          ),
          NavigationDestination(
            icon: const Icon(Icons.lightbulb_outline),
            selectedIcon: const Icon(Icons.lightbulb),
            label: rn ? 'Imigambi' : 'Activité',
          ),
          NavigationDestination(
            icon: const Icon(Icons.account_balance_wallet_outlined),
            selectedIcon: const Icon(Icons.account_balance_wallet),
            label: rn ? 'Amahera' : 'Revenus',
          ),
        ],
      ),
    );
  }
}

class JobsScreen extends StatefulWidget {
  final bool isKirundi;
  const JobsScreen({super.key, required this.isKirundi});

  @override
  State<JobsScreen> createState() => _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  final Set<String> _applied = {};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: initialLocalJobs.length,
      itemBuilder: (context, i) {
        final j = initialLocalJobs[i];
        final isApplied = _applied.contains(j.id);
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  rn ? j.categoryRn : j.categoryFr,
                  style: const TextStyle(fontSize: 11, color: Color(0xFFEF6C00), fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(rn ? j.titleRn : j.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 4),
                Text('📍 ${j.location} · ⏱ ${rn ? j.durationRn : j.durationFr}', style: const TextStyle(fontSize: 12.5, color: Colors.black54)),
                Text('💰 ${rn ? j.payRn : j.payFr}', style: const TextStyle(fontSize: 12.5, color: Color(0xFF2E7D32), fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Text(rn ? j.descriptionRn : j.descriptionFr, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isApplied ? Colors.grey : const Color(0xFF2E7D32),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        if (isApplied) {
                          _applied.remove(j.id);
                        } else {
                          _applied.add(j.id);
                        }
                      });
                    },
                    child: Text(isApplied ? (rn ? 'Wasavye ✓' : 'Candidature envoyée ✓') : (rn ? 'Saba akazi' : 'Postuler')),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ServicesScreen extends StatefulWidget {
  final bool isKirundi;
  final String userName;
  const ServicesScreen({super.key, required this.isKirundi, required this.userName});

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  final List<YouthService> _services = List.from(initialYouthServices);
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          rn ? 'Tanga igikorwa cawe (Proposer un service)' : 'Proposer mon service à Mugere',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF1B5E20)),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _titleCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Izina ry’igikorwa' : 'Nom du service (ex: Plomberie, Jardinage)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _descCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Ibisobanuro' : 'Description courte & disponibilité',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E7D32), foregroundColor: Colors.white),
          icon: const Icon(Icons.add),
          label: Text(rn ? 'Tangaza serivisi yanje' : 'Publier mon service'),
          onPressed: () {
            if (_titleCtrl.text.trim().isEmpty) return;
            setState(() {
              _services.insert(
                0,
                YouthService(
                  id: 'S${_services.length + 1}',
                  titleFr: _titleCtrl.text.trim(),
                  titleRn: _titleCtrl.text.trim(),
                  provider: widget.userName,
                  location: 'Mugere',
                  rateFr: 'Tarif à convenir',
                  rateRn: 'Igiciro cumvikanywe',
                  descriptionFr: _descCtrl.text.trim(),
                  descriptionRn: _descCtrl.text.trim(),
                ),
              );
              _titleCtrl.clear();
              _descCtrl.clear();
            });
          },
        ),
        const SizedBox(height: 16),
        Text(
          rn ? 'Abatanga serivisi i Mugere' : 'Prestataires disponibles',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        const SizedBox(height: 8),
        ..._services.map((s) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Color(0xFFE8F5E9),
                  child: Icon(Icons.handyman, color: Color(0xFF2E7D32)),
                ),
                title: Text(rn ? s.titleRn : s.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                subtitle: Text('${s.provider} · 📍 ${s.location}\n${rn ? s.descriptionRn : s.descriptionFr}\n• ${rn ? s.rateRn : s.rateFr}'),
                isThreeLine: true,
              ),
            )),
      ],
    );
  }
}

class TradesScreen extends StatefulWidget {
  final bool isKirundi;
  const TradesScreen({super.key, required this.isKirundi});

  @override
  State<TradesScreen> createState() => _TradesScreenState();
}

class _TradesScreenState extends State<TradesScreen> {
  final Set<int> _done = {1};

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: tradeCoursesList.length,
      itemBuilder: (context, i) {
        final c = tradeCoursesList[i];
        final isDone = _done.contains(c.number);
        final steps = rn ? c.stepsRn : c.stepsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: ExpansionTile(
            leading: CircleAvatar(
              backgroundColor: isDone ? const Color(0xFF2E7D32) : Colors.grey.shade300,
              child: isDone
                  ? const Icon(Icons.check, color: Colors.white, size: 18)
                  : Text('${c.number}', style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.bold)),
            ),
            title: Text(rn ? c.titleRn : c.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14.5)),
            subtitle: Text('${rn ? c.domainRn : c.domainFr} · ⏱ ${c.duration}', style: const TextStyle(fontSize: 12)),
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...steps.map((s) => Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text('• $s', style: const TextStyle(fontSize: 13.5)),
                        )),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: isDone ? Colors.grey : const Color(0xFF2E7D32),
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        setState(() {
                          if (isDone) {
                            _done.remove(c.number);
                          } else {
                            _done.add(c.number);
                          }
                        });
                      },
                      child: Text(isDone ? (rn ? 'Vyarangiye ✓' : 'Terminé ✓') : (rn ? 'Heza iki cigwa' : 'Marquer comme lu')),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class BusinessIdeasScreen extends StatelessWidget {
  final bool isKirundi;
  const BusinessIdeasScreen({super.key, required this.isKirundi});

  @override
  Widget build(BuildContext context) {
    final rn = isKirundi;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: businessIdeasList.length,
      itemBuilder: (context, i) {
        final b = businessIdeasList[i];
        final needs = rn ? b.needsRn : b.needsFr;
        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? b.sectorRn : b.sectorFr, style: const TextStyle(fontSize: 11, color: Color(0xFFEF6C00), fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(rn ? b.titleRn : b.titleFr, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 6),
                Text(rn ? b.summaryRn : b.summaryFr, style: const TextStyle(fontSize: 13)),
                const SizedBox(height: 8),
                Text(rn ? 'Ibikenewe :' : 'Besoins de démarrage :', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                ...needs.map((n) => Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text('• $n', style: const TextStyle(fontSize: 13)),
                    )),
              ],
            ),
          ),
        );
      },
    );
  }
}

class IncomeEntry {
  final String label;
  final int amount;
  final bool isExpense;
  const IncomeEntry({required this.label, required this.amount, required this.isExpense});
}

class IncomeTrackerScreen extends StatefulWidget {
  final bool isKirundi;
  const IncomeTrackerScreen({super.key, required this.isKirundi});

  @override
  State<IncomeTrackerScreen> createState() => _IncomeTrackerScreenState();
}

class _IncomeTrackerScreenState extends State<IncomeTrackerScreen> {
  final List<IncomeEntry> _entries = [
    const IncomeEntry(label: 'Mission agricole (2 jours)', amount: 25000, isExpense: false),
    const IncomeEntry(label: 'Transport & outils', amount: 5000, isExpense: true),
  ];
  final _labelCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  bool _isExpense = false;

  @override
  void dispose() {
    _labelCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rn = widget.isKirundi;
    int totalIn = 0;
    int totalOut = 0;
    for (final e in _entries) {
      if (e.isExpense) {
        totalOut += e.amount;
      } else {
        totalIn += e.amount;
      }
    }
    final balance = totalIn - totalOut;

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFFE8F5E9),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(rn ? 'Uburyo bwanje (Carnet privé)' : 'Mon activité économique (privé)', style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
                const SizedBox(height: 6),
                Text('${rn ? "Ivyinjiye" : "Revenus"} : $totalIn FBU'),
                Text('${rn ? "Ibisohotse" : "Dépenses"} : $totalOut FBU'),
                const SizedBox(height: 4),
                Text('${rn ? "Inyungu" : "Solde estimé"} : $balance FBU', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF2E7D32))),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _labelCtrl,
          decoration: InputDecoration(
            labelText: rn ? 'Igikorwa canke ico waguzwe' : 'Libellé (ex: Vente légumes, Outils)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _amountCtrl,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: rn ? 'Amahera (FBU)' : 'Montant (FBU)',
            border: const OutlineInputBorder(),
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        SwitchListTile(
          title: Text(rn ? 'Ni ayasohotse (Dépense)' : 'C’est une dépense'),
          value: _isExpense,
          onChanged: (v) => setState(() => _isExpense = v),
        ),
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF2E7D32), foregroundColor: Colors.white),
          icon: const Icon(Icons.add),
          label: Text(rn ? 'Andika' : 'Enregistrer'),
          onPressed: () {
            final amt = int.tryParse(_amountCtrl.text.trim()) ?? 0;
            if (_labelCtrl.text.trim().isEmpty || amt <= 0) return;
            setState(() {
              _entries.insert(0, IncomeEntry(label: _labelCtrl.text.trim(), amount: amt, isExpense: _isExpense));
              _labelCtrl.clear();
              _amountCtrl.clear();
            });
          },
        ),
        const SizedBox(height: 12),
        ..._entries.map((e) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: Icon(e.isExpense ? Icons.remove_circle_outline : Icons.add_circle_outline, color: e.isExpense ? Colors.red : Colors.green),
                title: Text(e.label),
                trailing: Text('${e.isExpense ? "-" : "+"}${e.amount} FBU', style: TextStyle(fontWeight: FontWeight.bold, color: e.isExpense ? Colors.red : Colors.green)),
              ),
            )),
      ],
    );
  }
}
