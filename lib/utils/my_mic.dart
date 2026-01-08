
import 'package:avatar_glow/avatar_glow.dart';
import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

class MyMic extends StatefulWidget {
  final Function(String) onResult;
  final Color color;
  final Color bgColor;
  final double size;
  final Color glowColor;

  const MyMic({
    Key? key,
    required this.onResult,
    required this.color,
    required this.size,
    required this.glowColor,
    required this.bgColor,
  }) : super(key: key);

  @override
  State<MyMic> createState() => _MyMicState();
}

class _MyMicState extends State<MyMic> {
  late stt.SpeechToText _speech;
  bool _isListening = false;
  bool _isAvailable = false;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
    _initializeSpeech();
  }

  Future<void> _initializeSpeech() async {
    _isAvailable = await _speech.initialize(
      onStatus: _onSpeechStatus,
      onError: _onSpeechError,
    );
    setState(() {});
  }

  void _toggleListening() async {
    if (_isListening) {
      _stopListening();
    } else {
      if (_isAvailable) {
        _startListening();
      }
    }
  }

  void _startListening() async {
    setState(() {
      _isListening = true;
    });
    await _speech.listen(
      onResult: (val) {
        if (val.finalResult) {
          _stopListening();
        }
        widget.onResult(val.recognizedWords);
      },
      listenFor: Duration(seconds: 60),
      pauseFor: Duration(seconds: 10),
      onSoundLevelChange: (level) => print("Sound level: $level"),
    );
  }

  void _stopListening() {
    _speech.stop();
    setState(() {
      _isListening = false;
    });
  }

  void _onSpeechStatus(String status) {
    if (status == 'notListening' || status == 'done') {
      _stopListening();
    }
  }

  void _onSpeechError(dynamic error) {
    print(error.errorMsg);
    _stopListening();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _toggleListening,
      child: AvatarGlow(
        glowColor: _isListening ? widget.glowColor : widget.bgColor,
        animate: _isListening,
        duration: const Duration(milliseconds: 2000),
        // child: Material(
        //   // shape: CircleBorder(),
        //   // elevation: 8.0,
        //   child: CircleAvatar(
        //     backgroundColor: widget.bgColor,
        //     radius: widget.size,
        //     child: Icon(
        //       _isListening ? Icons.mic : Icons.mic_none,
        //       size: widget.size,
        //       color: widget.color,
        //     ),
        //   ),
        // ),
        child: Icon(
          _isListening ? Icons.mic : Icons.mic_none,
          size: widget.size,
          color: widget.color,
        ),
      ),
    );
  }
}
