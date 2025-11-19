import 'dart:math' as math;
import 'package:flutter/material.dart';

class Chat extends StatefulWidget {
  const Chat({super.key});

  @override
  State<Chat> createState() => _ChatState();
}

class _ChatState extends State<Chat> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<_Message> _messages = [
    _Message(text: 'Deseas información reciente?', isUser: false),
    _Message(text: 'Por favor', isUser: true),
    _Message(text: 'Dame las zonas de contagio', isUser: true),
    _Message(
      text: 'Por supuesto Usuario!\nHay mayor riesgo en:\n La universidad de ibague.',
      isUser: false,
    ),
  ];

  @override
  void dispose() {
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _sendMessage() {
    final text = _inputController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_Message(text: text, isUser: true));
    });
    _inputController.clear();
    _scrollToBottom();

    _botReply(text);
  }

  Future<void> _botReply(String userText) async {
    await Future.delayed(const Duration(milliseconds: 500));

    String reply;

    final lower = userText.toLowerCase();

    if (lower.contains('zona') || lower.contains('contagio')) {
      reply =
          'Actualmente las zonas con mayor riesgo de contagio reportadas son:\n'
          '• La Gaviota\n• La Pola\n\nEvita permanecer mucho tiempo allí y usa elementos de protección.';
    } else if (lower.contains('hola') || lower.contains('buenas')) {
      reply =
          '¡Hola! Soy tu asistente médico de ACS Health.\n¿En qué puedo ayudarte hoy?';
    } else if (lower.contains('sintoma') || lower.contains('síntoma')) {
      reply =
          'Si presentas síntomas como fiebre, tos persistente o dificultad para respirar, '
          'te recomiendo acudir al centro médico más cercano y evitar el contacto con otras personas.';
    } else {
      reply =
          'He registrado tu mensaje:\n"$userText"\n\nDe momento solo tengo respuestas básicas, '
          'pero pronto podré darte información más avanzada 😊.';
    }

    setState(() {
      _messages.add(_Message(text: reply, isUser: false));
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final double vh = MediaQuery.of(context).size.height;
    final double containerH = math.max(vh, 844);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            // para pantallas pequeñas
            child: SizedBox(
              width: 390,
              child: Container(
                width: 390,
                height: containerH,
                clipBehavior: Clip.antiAlias,
                decoration: ShapeDecoration(
                  gradient: SweepGradient(
                    center: const Alignment(0, -0.37),
                    startAngle: -4.62,
                    endAngle: 1.66,
                    colors: const [Color(0xFF32E0C4), Color(0xFF0D7377)],
                    stops: const [0.14, 0.91],
                    transform: GradientRotation(-4.62),
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                child: Container(
                  width: 390,
                  height: 844,
                  clipBehavior: Clip.antiAlias,
                  decoration: ShapeDecoration(
                    gradient: SweepGradient(
                      center: const Alignment(0, -0.37),
                      startAngle: -4.62,
                      endAngle: 1.66,
                      colors: const [Color(0xFF32E0C4), Color(0xFF0D7377)],
                      stops: const [0.14, 0.91],
                      transform: GradientRotation(-4.62),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(50),
                    ),
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 16),
                      // Título
                      const Text(
                        'Chat',
                        style: TextStyle(
                          color: Color(0xFF212121),
                          fontSize: 30,
                          fontFamily: 'Comfortaa',
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 16),

                      // CONTENEDOR BLANCO DEL CHAT
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 0,
                          ),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(30),
                            ),
                          ),
                          child: Column(
                            children: [
                              // Lista de mensajes
                              Expanded(
                                child: ListView.builder(
                                  controller: _scrollController,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 12,
                                  ),
                                  itemCount: _messages.length,
                                  itemBuilder: (context, index) {
                                    final msg = _messages[index];
                                    return _MessageBubble(message: msg);
                                  },
                                ),
                              ),

                              // Separador
                              Container(
                                width: double.infinity,
                                height: 1.2,
                                color: const Color(0xFFEBEBEB),
                              ),

                              // Caja de texto + botón enviar
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 10,
                                ),
                                color: const Color(0xFFFAFAFA),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: TextField(
                                        controller: _inputController,
                                        minLines: 1,
                                        maxLines: 3,
                                        decoration: const InputDecoration(
                                          hintText: 'Escribe un mensaje...',
                                          border: InputBorder.none,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    GestureDetector(
                                      onTap: _sendMessage,
                                      child: Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            begin: Alignment(0.50, -0.37),
                                            end: Alignment(0.50, 1.00),
                                            colors: [
                                              Color(0xFF32E0C4),
                                              Color(0xFF0D7377),
                                            ],
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(999),
                                        ),
                                        child: const Icon(
                                          Icons.send,
                                          size: 20,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 8),
                      const Text(
                        'Sistema Médico - Equipo 3',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 14.48,
                          fontFamily: 'Outfit',
                          fontWeight: FontWeight.w300,
                        ),
                      ),
                      const SizedBox(height: 8),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Modelo sencillo de mensaje
class _Message {
  final String text;
  final bool isUser;
  _Message({required this.text, required this.isUser});
}

/// Burbuja de mensaje (usuario / bot)
class _MessageBubble extends StatelessWidget {
  final _Message message;

  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final isUser = message.isUser;

    final bubbleColor = isUser
        ? const LinearGradient(
            begin: Alignment(0.50, -0.37),
            end: Alignment(0.50, 1.00),
            colors: [Color(0xFF32E0C4), Color(0xFF0D7377)],
          )
        : null;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment:
            isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!isUser) ...[
            const CircleAvatar(
              radius: 14,
              backgroundColor: Color(0xFFFFF3D0),
              child: Icon(
                Icons.bolt,
                size: 16,
                color: Color(0xFFFFC421),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isUser ? null : const Color(0xFFF1F1F1),
                gradient: bubbleColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                message.text,
                style: TextStyle(
                  color: isUser ? Colors.white : Colors.black,
                  fontSize: 15,
                  height: 1.4,
                ),
              ),
            ),
          ),
          if (isUser) const SizedBox(width: 8),
          if (isUser)
            const CircleAvatar(
              radius: 14,
              backgroundColor: Color(0xFF32E0C4),
              child: Icon(
                Icons.person,
                size: 16,
                color: Colors.white,
              ),
            ),
        ],
      ),
    );
  }
}
