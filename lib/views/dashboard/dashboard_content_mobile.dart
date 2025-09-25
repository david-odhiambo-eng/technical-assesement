import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tectnical_assessment/services/pixabay_service.dart';
import 'package:tectnical_assessment/widgets/image_card.dart';

class DashboardContentMobile extends StatelessWidget {
  const DashboardContentMobile({super.key});

  @override
  Widget build(BuildContext context) {
    final pixabayService = Provider.of<PixabayService>(context);

    return RefreshIndicator(
      onRefresh: () => pixabayService.fetchTrendingImages(),
      child: _buildContent(pixabayService),
    );
  }

  Widget _buildContent(PixabayService pixabayService) {
    if (pixabayService.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (pixabayService.error.isNotEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
              const SizedBox(height: 16),
              Text(
                'Error: ${pixabayService.error}',
                style: TextStyle(color: Colors.red[700], fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () => pixabayService.fetchTrendingImages(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      itemCount: pixabayService.images.length,
      itemBuilder: (context, index) {
        final image = pixabayService.images[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: ImageCard(image: image),
        );
      },
    );
  }
}