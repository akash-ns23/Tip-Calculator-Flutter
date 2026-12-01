import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const TipCalculatorApp());
}

class TipCalculatorApp extends StatelessWidget {
  const TipCalculatorApp({super.key});

  @override
  Widget build(BuildContext context) {
    const ink = Color(0xFF172033);
    const accent = Color(0xFF356AE6);
    return MaterialApp(
      title: 'Tip Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: accent),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF5F7FB),
          foregroundColor: ink,
          elevation: 0,
          centerTitle: false,
        ),
        fontFamily: 'Roboto',
      ),
      home: const TipPage(),
    );
  }
}

class TipPage extends StatefulWidget {
  const TipPage({super.key});

  @override
  State<TipPage> createState() => _TipPageState();
}

class _TipPageState extends State<TipPage> {
  final TextEditingController _billController = TextEditingController();
  double _bill = 0;
  double _tipPercent = 10;
  int _people = 1;

  double get _tip => _bill * _tipPercent / 100;
  double get _total => _bill + _tip;
  double get _tipPerPerson => _tip / _people;
  double get _totalPerPerson => _total / _people;

  String _money(double value) => value.toStringAsFixed(2);

  void _updateBill(String value) {
    final parsed = double.tryParse(value.trim());
    setState(() {
      _bill = (parsed == null || !parsed.isFinite || parsed < 0) ? 0 : parsed;
    });
  }

  void _changePeople(int delta) {
    setState(() {
      _people = (_people + delta).clamp(1, 99);
    });
  }

  void _reset() {
    setState(() {
      _billController.clear();
      _bill = 0;
      _tipPercent = 10;
      _people = 1;
    });
  }

  @override
  void dispose() {
    _billController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const navy = Color(0xFF172033);
    const blue = Color(0xFF356AE6);
    const muted = Color(0xFF7C879A);
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('TIP CALCULATOR',
                style: TextStyle(fontSize: 12, letterSpacing: 2.0, fontWeight: FontWeight.w800)),
            SizedBox(height: 3),
            Text('Split with confidence',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700, letterSpacing: -0.5)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Reset calculator',
            onPressed: _reset,
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 8),
        ],
        toolbarHeight: 76,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 700;
            final content = SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 920),
                  child: wide
                      ? Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(child: _inputPanel(blue, navy, muted)),
                            const SizedBox(width: 20),
                            Expanded(child: _resultPanel(blue, navy, muted)),
                          ],
                        )
                      : Column(
                          children: [
                            _inputPanel(blue, navy, muted),
                            const SizedBox(height: 18),
                            _resultPanel(blue, navy, muted),
                          ],
                        ),
                ),
              ),
            );
            return content;
          },
        ),
      ),
    );
  }

  Widget _inputPanel(Color blue, Color navy, Color muted) {
    return _surface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeading('01', 'Bill details', muted),
          const SizedBox(height: 22),
          const Text('Bill amount', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          TextField(
            controller: _billController,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
            ],
            onChanged: _updateBill,
            decoration: InputDecoration(
              prefixText: '₹ ',
              hintText: '0.00',
              filled: true,
              fillColor: const Color(0xFFF6F8FC),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide(color: blue, width: 1.5),
              ),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
            ),
          ),
          const SizedBox(height: 26),
          Row(
            children: [
              const Text('Tip percentage', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(color: const Color(0xFFEAF0FF), borderRadius: BorderRadius.circular(12)),
                child: Text('${_tipPercent.round()}%',
                    style: TextStyle(color: blue, fontWeight: FontWeight.w800)),
              ),
            ],
          ),
          Slider(
            value: _tipPercent,
            min: 0,
            max: 30,
            divisions: 30,
            activeColor: blue,
            onChanged: (value) => setState(() => _tipPercent = value),
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('0%', style: TextStyle(color: Color(0xFF7C879A), fontSize: 12)),
              Text('30%', style: TextStyle(color: Color(0xFF7C879A), fontSize: 12)),
            ],
          ),
          const SizedBox(height: 24),
          const Text('Sharing with', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(color: const Color(0xFFF6F8FC), borderRadius: BorderRadius.circular(16)),
            child: Row(
              children: [
                const Icon(Icons.people_alt_outlined, color: Color(0xFF7C879A)),
                const SizedBox(width: 10),
                const Text('People', style: TextStyle(fontWeight: FontWeight.w600)),
                const Spacer(),
                _counterButton(Icons.remove_rounded, () => _changePeople(-1), _people == 1),
                SizedBox(
                  width: 38,
                  child: Text('$_people', textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                ),
                _counterButton(Icons.add_rounded, () => _changePeople(1), _people == 99),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text('Everyone pays an equal share of the final total.',
              style: TextStyle(color: muted, fontSize: 12, height: 1.5)),
        ],
      ),
    );
  }

  Widget _resultPanel(Color blue, Color navy, Color muted) {
    return _surface(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionHeading('02', 'Your breakdown', muted),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1C2B4A), Color(0xFF284A86)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('TOTAL PER PERSON',
                    style: TextStyle(color: Color(0xFFCFDAF0), fontSize: 11, letterSpacing: 1.5, fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                Text('₹${_money(_totalPerPerson)}',
                    style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800, letterSpacing: -1)),
                const SizedBox(height: 6),
                Text('Including ${_tipPercent.round()}% tip · $_people ${_people == 1 ? 'person' : 'people'}',
                    style: const TextStyle(color: Color(0xFFCFDAF0), fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 22),
          _amountRow('Bill subtotal', '₹${_money(_bill)}', navy),
          const SizedBox(height: 15),
          _amountRow('Tip (${_tipPercent.round()}%)', '₹${_money(_tip)}', navy),
          const SizedBox(height: 15),
          _amountRow('Tip per person', '₹${_money(_tipPerPerson)}', muted),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 18),
            child: Divider(height: 1, color: Color(0xFFE8ECF3)),
          ),
          _amountRow('Total bill', '₹${_money(_total)}', navy, bold: true),
          const SizedBox(height: 10),
          _amountRow('Each person pays', '₹${_money(_totalPerPerson)}', blue, bold: true),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(color: const Color(0xFFF3F6FC), borderRadius: BorderRadius.circular(14)),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.lightbulb_outline_rounded, color: blue, size: 19),
                const SizedBox(width: 10),
                Expanded(
                  child: Text('A clear split, a seamless checkout. Adjust any value to update your share instantly.',
                      style: TextStyle(color: muted, fontSize: 12, height: 1.5)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _surface({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(26),
        boxShadow: const [
          BoxShadow(color: Color(0x0B1A2B45), blurRadius: 28, offset: Offset(0, 10)),
        ],
      ),
      child: child,
    );
  }

  Widget _sectionHeading(String number, String title, Color muted) {
    return Row(
      children: [
        Text(number, style: const TextStyle(color: Color(0xFF356AE6), fontSize: 12, fontWeight: FontWeight.w800)),
        const SizedBox(width: 10),
        Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, letterSpacing: -0.4)),
      ],
    );
  }

  Widget _counterButton(IconData icon, VoidCallback onPressed, bool disabled) {
    return Material(
      color: disabled ? const Color(0xFFE9EDF4) : const Color(0xFFEAF0FF),
      borderRadius: BorderRadius.circular(11),
      child: InkWell(
        borderRadius: BorderRadius.circular(11),
        onTap: disabled ? null : onPressed,
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(icon, size: 19, color: disabled ? const Color(0xFFAEB7C5) : const Color(0xFF356AE6)),
        ),
      ),
    );
  }

  Widget _amountRow(String label, String amount, Color color, {bool bold = false}) {
    return Row(
      children: [
        Expanded(child: Text(label, style: TextStyle(color: color, fontSize: 13, fontWeight: bold ? FontWeight.w700 : FontWeight.w500))),
        Text(amount, style: TextStyle(color: color, fontSize: 14, fontWeight: bold ? FontWeight.w800 : FontWeight.w600)),
      ],
    );
  }
}
