# Lavithe Labs TTS

Text-to-speech that runs on your own PC. Type your text, pick a voice, and listen or download the audio.

![Lavithe Labs TTS](assets/screenshot.png)

## Features

- 26 ready-made voices
- Audio starts playing while it is still being generated
- Download the result as a WAV file
- Playback speed control
- Works on an ordinary CPU, no graphics card needed for speech
- Animated sunset interface

## Run

Double click `Start-Lavithe-TTS.bat`. The page opens at http://localhost:8000.

The launcher expects two folders that are not stored in this repository because of their size:
`python` (portable Python with the packages) and `cache` (voice model). Copy them from an existing
installation, or copy the whole application folder to the new PC. Windows 10 or 11, 64-bit.

## License

MIT, see [LICENSE](LICENSE).