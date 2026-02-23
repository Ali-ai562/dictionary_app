import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/theme_controller.dart';

// class PracPage extends StatefulWidget {
//   const PracPage({super.key});

//   @override
//   State<PracPage> createState() => _PracPageState();
// }

// class _PracPageState extends State<PracPage> {
//   bool isClicked = false;

//   void toggleClicked() {
//     setState(() {
//       isClicked = !isClicked;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             AnimatedContainer(
//               duration: const Duration(milliseconds: 300),
//               curve: Curves.easeInOut,
//               width: isClicked ? 200 : 0,
//               height: 60,
//               padding: const EdgeInsets.symmetric(horizontal: 12),
//               decoration: BoxDecoration(
//                 color: Colors.blue,
//                 borderRadius: BorderRadius.circular(13),
//               ),
//               child: isClicked
//                   ? const TextField(
//                       decoration: InputDecoration(
//                         hintText: 'Search',
//                         border: InputBorder.none,
//                       ),
//                     )
//                   : null,
//             ),
//             IconButton(
//               icon: const Icon(Icons.search, size: 40),
//               onPressed: toggleClicked,
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

class PracPage extends StatefulWidget {
  const PracPage({super.key});

  @override
  State<PracPage> createState() => _PracPageState();
}

class _PracPageState extends State<PracPage> {
  bool isOpen = false;

  void toggle() {
    setState(() {
      isOpen = !isOpen;
    });
  }

  final themeCtrl1 = Get.find<ThemeController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: themeCtrl1.isLight.value ? Colors.black : Colors.white,
            borderRadius: BorderRadius.circular(40),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 350),
                curve: Curves.easeOutCubic,
                width: isOpen ? 220 : 0,
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: isOpen ? 1 : 0,
                  child: TextField(
                    autofocus: isOpen,
                    style: TextStyle(
                      color: themeCtrl1.isLight.value
                          ? Colors.white
                          : Colors.black,
                    ),
                    cursorColor: themeCtrl1.isLight.value
                        ? Colors.green
                        : Colors.black,
                    decoration: InputDecoration(
                      hintText: 'Search...',
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: toggle,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: isOpen ? Colors.redAccent : Colors.blue,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isOpen ? Icons.close : Icons.search,
                    color: Colors.white,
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
// GestureDetector(
                    //   onTap: () => Get.to(PracPage()),
                    //   child: Icon(
                    //     Icons.arrow_forward,
                    //     color: themeCtrl.isLight.value
                    //         ? Colors.black
                    //         : Colors.white,
                    //   ),
                    // ),


                    // Builder(
                                  //   builder: (context) {
                                  //     final audioUrl = apiCtrl.getAudioUrl(
                                  //       data,
                                  //     );
                                  //     return audioUrl != null
                                  //         ? IconButton(
                                  //             icon: Icon(
                                  //               Icons.volume_up,
                                  //               color: themeCtrl.isLight.value
                                  //                   ? Colors.black
                                  //                   : Colors.white,
                                  //               size: 28,
                                  //             ),
                                  //             onPressed: () async {
                                  //               await _audioPlayer.stop();
                                  //               await _audioPlayer.play(
                                  //                 UrlSource(audioUrl),
                                  //               );
                                  //             },
                                  //           )
                                  //         : MyText(
                                  //             text: 'No audio available',
                                  //             color: themeCtrl.isLight.value
                                  //                 ? Colors.black54
                                  //                 : Colors.white70,
                                  //             size: 14,
                                  //           );
                                  //   },
                                  // ),


                                  // Expanded(
                //   child: Obx(() {
                //     final data = apiCtrl.wordData.value;

                //     if (apiCtrl.isLoading.value) {
                //       return const Center(child: CircularProgressIndicator());
                //     }

                //     if (apiCtrl.error.value.isNotEmpty) {
                //       return Center(
                //         child: Text(
                //           apiCtrl.error.value,
                //           style: const TextStyle(color: Colors.red),
                //         ),
                //       );
                //     }

                //     if (data == null) {
                //       return const Center(child: Text('Search for a word'));
                //     }

                //     // Scrollable list of meanings
                //     return ListView.builder(
                //       padding: const EdgeInsets.all(10),
                //       itemCount: data.meanings.length,
                //       itemBuilder: (context, index) {
                //         final meaning = data.meanings[index];

                //         return Card(
                //           margin: const EdgeInsets.symmetric(vertical: 8),
                //           color: themeCtrl.isLight.value
                //               ? Colors.grey.shade100
                //               : Colors.grey.shade900,
                //           child: Padding(
                //             padding: const EdgeInsets.all(12.0),
                //             child: Column(
                //               crossAxisAlignment: CrossAxisAlignment.start,
                //               children: [
                //                 // Part of speech
                //                 Text(
                //                   meaning.partOfSpeech,
                //                   style: TextStyle(
                //                     fontSize: 18,
                //                     fontStyle: FontStyle.italic,
                //                     color: themeCtrl.isLight.value
                //                         ? Colors.black54
                //                         : Colors.white70,
                //                   ),
                //                 ),
                //                 const SizedBox(height: 8),

                //                 // Definitions
                //                 ...meaning.definitions.map((def) {
                //                   return Padding(
                //                     padding: const EdgeInsets.only(
                //                       bottom: 12.0,
                //                     ),
                //                     child: Column(
                //                       crossAxisAlignment:
                //                           CrossAxisAlignment.start,
                //                       children: [
                //                         Text(
                //                           "Definition: ${def.definition}",
                //                           style: TextStyle(
                //                             fontSize: 16,
                //                             fontWeight: FontWeight.bold,
                //                             color: themeCtrl.isLight.value
                //                                 ? Colors.black
                //                                 : Colors.white,
                //                           ),
                //                         ),
                //                         if (def.example != null)
                //                           Padding(
                //                             padding: const EdgeInsets.only(
                //                               top: 4.0,
                //                             ),
                //                             child: Text(
                //                               "Example: ${def.example}",
                //                               style: TextStyle(
                //                                 fontSize: 15,
                //                                 fontStyle: FontStyle.italic,
                //                                 color: themeCtrl.isLight.value
                //                                     ? Colors.black87
                //                                     : Colors.white70,
                //                               ),
                //                             ),
                //                           ),
                //                       ],
                //                     ),
                //                   );
                //                 }).toList(),

                //                 // Synonyms
                //                 Text(
                //                   meaning.synonyms.isNotEmpty
                //                       ? "Synonyms:"
                //                       : "No Synonyms",
                //                   style: TextStyle(
                //                     fontSize: 16,
                //                     fontWeight: FontWeight.bold,
                //                     color: themeCtrl.isLight.value
                //                         ? Colors.black87
                //                         : Colors.white70,
                //                   ),
                //                 ),
                //                 if (meaning.synonyms.isNotEmpty)
                //                   Wrap(
                //                     spacing: 6,
                //                     runSpacing: 4,
                //                     children: meaning.synonyms.map((syn) {
                //                       return Chip(
                //                         label: Text(
                //                           syn,
                //                           style: TextStyle(
                //                             color: themeCtrl.isLight.value
                //                                 ? Colors.black
                //                                 : Colors.white,
                //                           ),
                //                         ),
                //                         backgroundColor: themeCtrl.isLight.value
                //                             ? Colors.grey.shade300
                //                             : Colors.grey.shade800,
                //                       );
                //                     }).toList(),
                //                   ),
                //                 const SizedBox(height: 8),

                //                 // Antonyms
                //                 Text(
                //                   meaning.antonyms.isNotEmpty
                //                       ? "Antonyms:"
                //                       : "No Antonyms",
                //                   style: TextStyle(
                //                     fontSize: 16,
                //                     fontWeight: FontWeight.bold,
                //                     color: themeCtrl.isLight.value
                //                         ? Colors.black87
                //                         : Colors.white70,
                //                   ),
                //                 ),
                //                 if (meaning.antonyms.isNotEmpty)
                //                   Wrap(
                //                     spacing: 6,
                //                     runSpacing: 4,
                //                     children: meaning.antonyms.map((ant) {
                //                       return Chip(
                //                         label: Text(
                //                           ant,
                //                           style: TextStyle(
                //                             color: themeCtrl.isLight.value
                //                                 ? Colors.black
                //                                 : Colors.white,
                //                           ),
                //                         ),
                //                         backgroundColor: themeCtrl.isLight.value
                //                             ? Colors.grey.shade300
                //                             : Colors.grey.shade800,
                //                       );
                //                     }).toList(),
                //                   ),
                //               ],
                //             ),
                //           ),
                //         );
                //       },
                //     );
                //   }),
                // ),