import 'package:flutter/material.dart';

/// First-run profile flow. Persistence and Google identity are intentionally
/// left to the authentication/data-layer integration.
class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  String? _level;
  String? _side;
  String? _matchMood;
  String? _celebration;
  String? _courtRole;

  static const _levels = ['Bronze', 'Silver', 'Silver-Gold', 'Gold', 'Gold+'];
  static const _sides = {
    'right': 'Destro',
    'left': 'Sinistro',
    'lefty': 'Mancino',
    'indifferent': 'Indifferente',
  };

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _complete() {
    if (!_formKey.currentState!.validate() ||
        _matchMood == null ||
        _celebration == null ||
        _courtRole == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Completa anche le tre domande lampo.')),
      );
      return;
    }

    // Preview only: connect the profile repository before enabling persistence.
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Profilo pronto!'),
        content: Text(
          'Benvenuto ${_nameController.text.trim()}!\n\n'
          'Livello: $_level\n'
          'Posizione: ${_sides[_side]}\n\n'
          'Le risposte divertenti sono pronte per personalizzare la tua '
          'esperienza. Il salvataggio online sarà collegato al prossimo step.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              Navigator.of(context).pop();
            },
            child: const Text('Continua'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entra nella community')),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
              const Text(
                'Prima conosciamoci.',
                style: TextStyle(
                  fontSize: 30,
                  height: 1.12,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.7,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Pochi dettagli per trovare partite e compagni adatti al tuo gioco.',
                style: TextStyle(color: Color(0xFF68756F), height: 1.45),
              ),
              const SizedBox(height: 26),
              const _StepLabel(number: '01', title: 'Il tuo profilo di gioco'),
              const SizedBox(height: 14),
              TextFormField(
                controller: _nameController,
                textCapitalization: TextCapitalization.words,
                decoration: const InputDecoration(
                  labelText: 'Come ti chiami?',
                  hintText: 'Nome e cognome',
                  border: OutlineInputBorder(),
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Inserisci il tuo nome'
                    : null,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: _level,
                decoration: const InputDecoration(
                  labelText: 'Livello di gioco',
                  border: OutlineInputBorder(),
                ),
                items: _levels
                    .map((level) => DropdownMenuItem(
                          value: level,
                          child: Text(level),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => _level = value),
                validator: (value) =>
                    value == null ? 'Seleziona il tuo livello' : null,
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                value: _side,
                decoration: const InputDecoration(
                  labelText: 'Dove giochi di solito?',
                  border: OutlineInputBorder(),
                ),
                items: _sides.entries
                    .map((entry) => DropdownMenuItem(
                          value: entry.key,
                          child: Text(entry.value),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => _side = value),
                validator: (value) =>
                    value == null ? 'Seleziona la tua posizione' : null,
              ),
              const SizedBox(height: 28),
              const _StepLabel(number: '02', title: 'Tre domande, zero pressione'),
              const SizedBox(height: 6),
              const Text(
                'Non cambiano il tuo livello: servono solo a dare un po’ di personalità al profilo.',
                style: TextStyle(color: Color(0xFF68756F), height: 1.4),
              ),
              const SizedBox(height: 18),
              _QuestionCard(
                question: 'La partita perfetta per te è…',
                options: const ['Battaglia fino all’ultimo punto', 'Sport e risate'],
                value: _matchMood,
                onChanged: (value) => setState(() => _matchMood = value),
              ),
              _QuestionCard(
                question: 'Quando fai un punto spettacolare…',
                options: const ['Pugno al cielo', 'Sorrido e torno in posizione'],
                value: _celebration,
                onChanged: (value) => setState(() => _celebration = value),
              ),
              _QuestionCard(
                question: 'In campo sei più…',
                options: const ['Stratega', 'Improvvisatore'],
                value: _courtRole,
                onChanged: (value) => setState(() => _courtRole = value),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: _complete,
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(54),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text('Completa il profilo'),
              ),
              const SizedBox(height: 10),
              const Text(
                'Anteprima iniziale: i dati non vengono ancora salvati online.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Color(0xFF7A8580)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepLabel extends StatelessWidget {
  const _StepLabel({required this.number, required this.title});

  final String number;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: const Color(0xFFEAF3EF),
          foregroundColor: const Color(0xFF146C5A),
          child: Text(number, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        ),
      ],
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({
    required this.question,
    required this.options,
    required this.value,
    required this.onChanged,
  });

  final String question;
  final List<String> options;
  final String? value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(question, style: const TextStyle(fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: options.map((option) {
                return ChoiceChip(
                  label: Text(option),
                  selected: value == option,
                  onSelected: (_) => onChanged(option),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
