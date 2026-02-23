import 'package:audioplayers/audioplayers.dart';
import 'package:dictionary_app/controllers/api_controller.dart';
import 'package:dictionary_app/controllers/theme_controller.dart';
import 'package:dictionary_app/widgets/my_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final themeCtrl = Get.find<ThemeController>();
  final apiCtrl = Get.find<ApiController>();
  final wordsCtrl = TextEditingController();
  final AudioPlayer _audioPlayer = AudioPlayer();
  bool isPlaying = false;
  bool isLodingAudio = false;

  @override
  void initState() {
    super.initState();

    _audioPlayer.onPlayerComplete.listen((_) {
      if (!mounted) return;
      setState(() {
        isPlaying = false;
        isLodingAudio = false;
      });
    });

    _audioPlayer.onPlayerStateChanged.listen((state) {
      if (!mounted) return;

      setState(() {
        isPlaying = state == PlayerState.playing;

        if (state != PlayerState.playing) {
          isLodingAudio = false;
        }
      });
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    wordsCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15.0),
          child: Obx(() {
            return Column(
              children: [
                // Top bar
                Row(
                  children: [
                    Obx(() {
                      return IconButton(
                        onPressed: themeCtrl.toggleTheme,
                        icon: Icon(
                          themeCtrl.isLight.value
                              ? Icons.light_mode_outlined
                              : Icons.dark_mode_outlined,
                        ),
                        color: themeCtrl.isLight.value
                            ? Colors.black
                            : Colors.white,
                      );
                    }),
                    const Spacer(),

                    Obx(() {
                      return IconButton(
                        onPressed: () {
                          wordsCtrl.clear();
                          apiCtrl.wordData.value = null;
                          apiCtrl.error.value = '';
                        },
                        icon: Icon(
                          Icons.refresh_rounded,
                          color: themeCtrl.isLight.value
                              ? Colors.black
                              : Colors.white,
                        ),
                      );
                    }),
                  ],
                ),

                const SizedBox(height: 20),

                // Search bar
                TextField(
                  cursorColor: themeCtrl.isLight.value
                      ? Colors.black
                      : Colors.greenAccent,
                  controller: wordsCtrl,
                  onSubmitted: apiCtrl.fetchData,
                  style: TextStyle(
                    color: themeCtrl.isLight.value
                        ? Colors.black
                        : Colors.white,
                    fontSize: 20,
                  ),
                  decoration: InputDecoration(
                    hintText: 'Search a word',
                    hintStyle: TextStyle(
                      color: themeCtrl.isLight.value
                          ? Colors.blueGrey
                          : Colors.white54,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: themeCtrl.isLight.value
                        ? Colors.grey.shade200
                        : Colors.grey.shade800,
                  ),
                ),

                const SizedBox(height: 20),

                //  Results
                Expanded(
                  child: Obx(() {
                    if (apiCtrl.isLoading.value) {
                      return const Center(
                        child: SpinKitFadingCircle(
                          size: 45,
                          color: Colors.blueAccent,
                        ),
                      );
                    }

                    if (apiCtrl.error.value.isNotEmpty) {
                      return Center(
                        child: Text(
                          apiCtrl.error.value,
                          style: const TextStyle(color: Colors.red),
                        ),
                      );
                    }

                    final data = apiCtrl.wordData.value;
                    if (data == null) {
                      return const Center(child: Text('Search for a word'));
                    }

                    return ListView(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                data.word,
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.bold,
                                  color: themeCtrl.isLight.value
                                      ? Colors.black
                                      : Colors.white,
                                ),
                              ),

                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  if (data.meanings.isNotEmpty)
                                    Text(
                                      data.meanings.first.partOfSpeech,
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontStyle: FontStyle.italic,
                                        color: themeCtrl.isLight.value
                                            ? Colors.black54
                                            : Colors.white70,
                                      ),
                                    ),
                                  const SizedBox(width: 30),
                                  if (data.phonetics.isNotEmpty)
                                    Text(
                                      data.phonetics.first.text ?? '',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontStyle: FontStyle.italic,
                                        color: themeCtrl.isLight.value
                                            ? Colors.black54
                                            : Colors.white70,
                                      ),
                                    ),
                                  const SizedBox(width: 30),
                                  Builder(
                                    builder: (context) {
                                      final audioUrl = apiCtrl.getAudioUrl(
                                        data,
                                      );

                                      if (audioUrl == null) {
                                        return MyText(
                                          text: 'No audio available',
                                          color: themeCtrl.isLight.value
                                              ? Colors.black54
                                              : Colors.white70,
                                          size: 14,
                                        );
                                      }

                                      if (isLodingAudio) {
                                        SpinKitCircle(
                                          color: themeCtrl.isLight.value
                                              ? Colors.black
                                              : Colors.white,
                                          size: 28,
                                        );
                                      } else if (isPlaying) {
                                        const Icon(Icons.pause);
                                      } else {
                                        const Icon(Icons.volume_up);
                                      }

                                      return IconButton(
                                        icon: isLodingAudio
                                            ? SpinKitCircle(
                                                color: themeCtrl.isLight.value
                                                    ? Colors.black
                                                    : Colors.white,
                                                size: 28,
                                              )
                                            : Icon(
                                                isPlaying
                                                    ? Icons.stop
                                                    : Icons.volume_up,
                                                color: themeCtrl.isLight.value
                                                    ? Colors.black
                                                    : Colors.white,
                                                size: 28,
                                              ),
                                        onPressed: () async {
                                          if (isPlaying) {
                                            await _audioPlayer.stop();
                                            return;
                                          }

                                          setState(() {
                                            isLodingAudio = true;
                                          });

                                          await _audioPlayer.stop();
                                          await _audioPlayer.play(
                                            UrlSource(audioUrl),
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ],
                              ),

                              const SizedBox(height: 20),
                              // definations
                              ...data.meanings
                                  .expand((meaning) => meaning.definitions)
                                  .map((def) {
                                    return Padding(
                                      padding: const EdgeInsets.only(
                                        top: 10,
                                        bottom: 10,
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          MyText(
                                            text: 'defination:',
                                            color: themeCtrl.isLight.value
                                                ? Colors.black
                                                : Colors.white70,
                                            size: 16,
                                            weight: FontWeight.w500,
                                            style: FontStyle.italic,
                                          ),
                                          // const SizedBox(height: 5),
                                          MyText(
                                            text: def.definition,
                                            color: themeCtrl.isLight.value
                                                ? Colors.black
                                                : Colors.white,
                                            size: 18,
                                            weight: FontWeight.w900,
                                            height: 1.5,
                                          ),
                                          const SizedBox(height: 5),
                                          if (def.example != null &&
                                              def.example!.isNotEmpty)
                                            Padding(
                                              padding: const EdgeInsets.only(
                                                bottom: 8.0,
                                              ),
                                              child: Text(
                                                "Example: ${def.example}",
                                                style: TextStyle(
                                                  fontSize: 15,
                                                  fontStyle: FontStyle.italic,
                                                  color: themeCtrl.isLight.value
                                                      ? Colors.black87
                                                      : Colors.white70,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    );
                                  }),
                              SizedBox(height: 20),
                              Builder(
                                builder: (context) {
                                  final synonyms = data.meanings
                                      .expand(
                                        (m) => [
                                          ...m.synonyms,
                                          ...m.definitions.expand(
                                            (d) => d.synonyms,
                                          ),
                                        ],
                                      )
                                      .map((s) => s.trim().toLowerCase())
                                      .toSet()
                                      .toList();

                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      MyText(
                                        text: synonyms.isNotEmpty
                                            ? "Synonyms:"
                                            : "No Synonyms",
                                        color: themeCtrl.isLight.value
                                            ? Colors.black
                                            : Colors.white70,
                                        size: 16,
                                        weight: FontWeight.w500,
                                        style: FontStyle.italic,
                                      ),
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 4,
                                        children: synonyms.map((syn) {
                                          return Chip(
                                            label: MyText(
                                              text: syn,
                                              color: themeCtrl.isLight.value
                                                  ? Colors.black
                                                  : Colors.white,
                                              size: 18,
                                              weight: FontWeight.w900,
                                            ),
                                            backgroundColor:
                                                themeCtrl.isLight.value
                                                ? Colors.grey.shade300
                                                : Colors.grey.shade800,
                                          );
                                        }).toList(),
                                      ),
                                    ],
                                  );
                                },
                              ),

                              SizedBox(height: 20),
                              // Antonyms
                              Builder(
                                builder: (context) {
                                  final allAntonyms = data.meanings
                                      .expand(
                                        (m) => [
                                          ...m.antonyms,
                                          ...m.definitions.expand(
                                            (d) => d.antonyms,
                                          ),
                                        ],
                                      )
                                      .map((a) => a.trim().toLowerCase())
                                      .toSet()
                                      .toList();
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      MyText(
                                        text: allAntonyms.isNotEmpty
                                            ? "Antonyms:"
                                            : "No Antonyms",
                                        color: themeCtrl.isLight.value
                                            ? Colors.black
                                            : Colors.white70,
                                        size: 16,
                                        weight: FontWeight.w500,
                                        style: FontStyle.italic,
                                      ),
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 4,
                                        children: allAntonyms
                                            .map(
                                              (ant) => Chip(
                                                label: MyText(
                                                  text: ant,
                                                  color: themeCtrl.isLight.value
                                                      ? Colors.black
                                                      : Colors.white,
                                                  size: 18,
                                                  weight: FontWeight.w900,
                                                ),
                                                backgroundColor:
                                                    themeCtrl.isLight.value
                                                    ? Colors.grey.shade300
                                                    : Colors.grey.shade800,
                                              ),
                                            )
                                            .toList(),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  }),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }
}
