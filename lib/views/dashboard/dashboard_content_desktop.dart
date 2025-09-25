import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:tectnical_assessment/services/pixabay_service.dart';
import 'package:tectnical_assessment/widgets/image_card.dart';

class DashboardContentDesktop extends StatelessWidget {
  const DashboardContentDesktop({super.key});

  @override
  Widget build(BuildContext context) {
    final pixabayService = Provider.of<PixabayService>(context);

    return RefreshIndicator(
      onRefresh: () => pixabayService.fetchTrendingImages(),
      child: _buildContent(pixabayService, context),
    );
  }

  Widget _buildContent(PixabayService pixabayService, BuildContext context) {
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

    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: getValueForScreenType<int>(
          context: context,
          mobile: 1,
          tablet: 2,
          desktop: 3,
        ),
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: getValueForScreenType<double>(
          context: context,
          mobile: 0.7,
          tablet: 0.8,
          desktop: 0.8,
        ),
      ),
      itemCount: pixabayService.images.length,
      itemBuilder: (context, index) {
        final image = pixabayService.images[index];
        return ImageCard(image: image);
      },
    );
  }
}