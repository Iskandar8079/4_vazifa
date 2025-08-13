import 'package:di_lesson/features/random_fox/presentation/provider/fox_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RandomFoxScreen extends StatefulWidget {
  const RandomFoxScreen({super.key});

  @override
  State<RandomFoxScreen> createState() => _RandomFoxScreenState();
}

class _RandomFoxScreenState extends State<RandomFoxScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        Provider.of<FoxProvider>(context, listen: false).getRandomFox());
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FoxProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            const Text(
              "Random Fox",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: Center(
                child: provider.isLoading
                    ? const CircularProgressIndicator()
                    : provider.errorMassage != null
                        ? Text(
                            provider.errorMassage!,
                            style: const TextStyle(color: Colors.red),
                          )
                        : provider.fox == null
                            ? const Text("No fox loaded")
                            : _FoxCard(
                                foxImage: provider.fox!.image,
                              ),
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.only(bottom: 20),
              child: ElevatedButton.icon(
                onPressed:
                    provider.isLoading ? null : provider.getRandomFox,
                icon: const Icon(Icons.face), // odam bashara o‘rnida
                label: const Text("Reload"),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FoxCard extends StatelessWidget {
  final String? foxImage;

  const _FoxCard({required this.foxImage});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(16),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (foxImage != null)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.network(
                foxImage!,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const SizedBox(
                    height: 250,
                    child: Center(child: CircularProgressIndicator()),
                  );
                },
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.broken_image, size: 100),
              ),
            ),
        ],
      ),
    );
  }
}
