import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../providers/ai_tool_provider.dart';
import 'add_edit_ai_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('AI Hub', style: GoogleFonts.oswald()),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => const AddEditAIScreen(),
                ),
              );
            },
          ),
        ],
      ),
      body: Consumer<AIToolProvider>(
        builder: (context, provider, child) {
          if (provider.aiTools.isEmpty) {
            return const Center(child: Text('No AI tools added yet.'));
          }
          return ListView.builder(
            itemCount: provider.aiTools.length,
            itemBuilder: (context, index) {
              final aiTool = provider.aiTools[index];
              return ListTile(
                title: Text(aiTool.name),
                subtitle: Text(aiTool.url),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(
                        aiTool.quotaReached ? Icons.check_box : Icons.check_box_outline_blank,
                      ),
                      onPressed: () {
                        provider.toggleQuota(index);
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit),
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => AddEditAIScreen(
                              aiTool: aiTool,
                              index: index,
                            ),
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete),
                      onPressed: () {
                        provider.deleteAITool(index);
                      },
                    ),
                  ],
                ),
                onTap: () async {
                  final String url = aiTool.url.startsWith('http') ? aiTool.url : 'https://${aiTool.url}';
                  final Uri uri = Uri.parse(url);
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri, mode: LaunchMode.inAppWebView);
                  } else {
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Could not launch $url')),
                      );
                    }
                  }
                },
              );
            },
          );
        },
      ),
    );
  }
}

