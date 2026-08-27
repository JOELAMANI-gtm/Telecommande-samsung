import 'package:flutter/material.dart';

void main() {
  runApp(const SamsungRemoteApp());
}

class SamsungRemoteApp extends StatelessWidget {
  const SamsungRemoteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Samsung Remote',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0F0F0F),
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          brightness: Brightness.dark,
        ),
      ),
      home: const RemotePage(),
    );
  }
}

class RemotePage extends StatefulWidget {
  const RemotePage({super.key});

  @override
  State<RemotePage> createState() => _RemotePageState();
}

class _RemotePageState extends State<RemotePage> {
  bool _showNumPad = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SAMSUNG SMART REMOTE',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            child: Container(
              width: 320,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1A1A1A),
                borderRadius: BorderRadius.circular(40),
                border: Border.all(color: Colors.white12, width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.6),
                    blurRadius: 25,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  // 1. BOUTONS SUPÉRIEURS (Power, Source, Paramètres)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _iconBtn(
                        icon: Icons.power_settings_new,
                        color: Colors.redAccent,
                        onPressed: () => print('POWER'),
                      ),
                      _iconBtn(
                        icon: Icons.input,
                        onPressed: () => print('SOURCE'),
                      ),
                      _iconBtn(
                        icon: Icons.settings,
                        onPressed: () => print('SETTINGS'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // 2. CONTRÔLE PAVÉ NUMÉRIQUE & OPTION
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _textBtn(
                        label: '1 2 3',
                        isSelected: _showNumPad,
                        onPressed: () => setState(() => _showNumPad = !_showNumPad),
                      ),
                      _iconBtn(
                        icon: Icons.info_outline,
                        onPressed: () => print('INFO'),
                      ),
                      _iconBtn(
                        icon: Icons.subtitles_outlined,
                        onPressed: () => print('SUBTITLES'),
                      ),
                    ],
                  ),

                  // PAVÉ NUMÉRIQUE (Affiché / Masqué)
                  if (_showNumPad) ...[
                    const SizedBox(height: 15),
                    _buildNumPad(),
                  ],

                  const SizedBox(height: 20),

                  // 3. BOUTONS DE COULEUR (A, B, C, D)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _colorBtn(Colors.redAccent, () => print('ROUGE (A)')),
                      _colorBtn(Colors.greenAccent, () => print('VERT (B)')),
                      _colorBtn(Colors.amberAccent, () => print('JAUNE (C)')),
                      _colorBtn(Colors.lightBlueAccent, () => print('BLEU (D)')),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // 4. PAVÉ DIRECTIONNEL (D-PAD)
                  Container(
                    width: 210,
                    height: 210,
                    decoration: const BoxDecoration(
                      color: Color(0xFF252525),
                      shape: BoxShape.circle,
                    ),
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.topCenter,
                          child: IconButton(
                            iconSize: 32,
                            icon: const Icon(Icons.keyboard_arrow_up),
                            onPressed: () => print('UP'),
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: IconButton(
                            iconSize: 32,
                            icon: const Icon(Icons.keyboard_arrow_down),
                            onPressed: () => print('DOWN'),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: IconButton(
                            iconSize: 32,
                            icon: const Icon(Icons.keyboard_arrow_left),
                            onPressed: () => print('LEFT'),
                          ),
                        ),
                        Align(
                          alignment: Alignment.centerRight,
                          child: IconButton(
                            iconSize: 32,
                            icon: const Icon(Icons.keyboard_arrow_right),
                            onPressed: () => print('RIGHT'),
                          ),
                        ),
                        Center(
                          child: InkWell(
                            onTap: () => print('OK / SELECT'),
                            borderRadius: BorderRadius.circular(40),
                            child: Container(
                              width: 75,
                              height: 75,
                              decoration: const BoxDecoration(
                                color: Color(0xFF333333),
                                shape: BoxShape.circle,
                              ),
                              child: const Center(
                                child: Text(
                                  'OK',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 25),

                  // 5. NAVIGATION : RETOUR, HOME, LECTURE
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _iconBtn(
                        icon: Icons.arrow_back,
                        onPressed: () => print('BACK'),
                      ),
                      _iconBtn(
                        icon: Icons.home,
                        size: 55,
                        color: Colors.white,
                        onPressed: () => print('HOME'),
                      ),
                      _iconBtn(
                        icon: Icons.play_arrow,
                        onPressed: () => print('PLAY/PAUSE'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // 6. COMMANDES VOLUME, MUTE ET CHAÎNES
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _rockerControl(
                        title: 'VOL',
                        onUp: () => print('VOL +'),
                        onDown: () => print('VOL -'),
                      ),
                      _iconBtn(
                        icon: Icons.volume_off,
                        onPressed: () => print('MUTE'),
                      ),
                      _rockerControl(
                        title: 'CH',
                        onUp: () => print('CH +'),
                        onDown: () => print('CH -'),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  // 7. RACCOURCIS APPLICATIONS (Netflix, Prime, Disney+, TV Plus)
                  Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _appShortcutBtn(
                            label: 'NETFLIX',
                            textColor: const Color(0xFFE50914),
                            onPressed: () => print('NETFLIX'),
                          ),
                          _appShortcutBtn(
                            label: 'prime video',
                            textColor: const Color(0xFF00A8E1),
                            isItalic: true,
                            onPressed: () => print('PRIME VIDEO'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _appShortcutBtn(
                            label: 'Disney+',
                            textColor: const Color(0xFF113CCF),
                            onPressed: () => print('DISNEY+'),
                          ),
                          _appShortcutBtn(
                            label: 'SAMSUNG TV',
                            textColor: Colors.white,
                            onPressed: () => print('SAMSUNG TV PLUS'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // --- Composants Réutilisables ---

  Widget _buildNumPad() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF111111),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        children: [
          for (var i = 0; i < 3; i++) ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                for (var j = 1; j <= 3; j++)
                  _numBtn('${i * 3 + j}'),
              ],
            ),
            const SizedBox(height: 8),
          ],
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _numBtn('TTX'),
              _numBtn('0'),
              _numBtn('PRE-CH'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _numBtn(String text) {
    return InkWell(
      onTap: () => print('NUMERO: $text'),
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 65,
        height: 38,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: const Color(0xFF282828),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _iconBtn({
    required IconData icon,
    required VoidCallback onPressed,
    Color? color,
    double size = 48,
  }) {
    return SizedBox(
      width: size,
      height: size,
      child: Material(
        color: const Color(0xFF2B2B2B),
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: Icon(
            icon,
            size: size * 0.48,
            color: color ?? Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _textBtn({
    required String label,
    required bool isSelected,
    required VoidCallback onPressed,
  }) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blueAccent : const Color(0xFF2B2B2B),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _colorBtn(Color color, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(15),
      child: Container(
        width: 45,
        height: 10,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15),
        ),
      ),
    );
  }

  Widget _rockerControl({
    required String title,
    required VoidCallback onUp,
    required VoidCallback onDown,
  }) {
    return Container(
      width: 55,
      height: 110,
      decoration: BoxDecoration(
        color: const Color(0xFF2B2B2B),
        borderRadius: BorderRadius.circular(30),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.add, size: 20),
            onPressed: onUp,
          ),
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.remove, size: 20),
            onPressed: onDown,
          ),
        ],
      ),
    );
  }

  Widget _appShortcutBtn({
    required String label,
    required Color textColor,
    required VoidCallback onPressed,
    bool isItalic = false,
  }) {
    return Container(
      width: 115,
      height: 42,
      decoration: BoxDecoration(
        color: const Color(0xFF252525),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight.bold,
              fontStyle: isItalic ? FontStyle.italic : FontStyle.normal,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }
}