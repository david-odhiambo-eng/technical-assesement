import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:tectnical_assessment/services/pixabay_service.dart';
import 'package:tectnical_assessment/widgets/image_card.dart';

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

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

    return ScreenTypeLayout(
      mobile: _buildMobileLayout(pixabayService),
      tablet: _buildTabletLayout(pixabayService),
      desktop: _buildDesktopLayout(pixabayService),
    );
  }

  Widget _buildMobileLayout(PixabayService pixabayService) {
    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: pixabayService.images.length,
      itemBuilder: (context, index) {
        final image = pixabayService.images[index];
        return Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ImageCard(image: image),
        );
      },
    );
  }

  Widget _buildTabletLayout(PixabayService pixabayService) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, // 2 columns for tablet
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: pixabayService.images.length,
      itemBuilder: (context, index) {
        final image = pixabayService.images[index];
        return ImageCard(image: image);
      },
    );
  }

  Widget _buildDesktopLayout(PixabayService pixabayService) {
    return GridView.builder(
      padding: const EdgeInsets.all(8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3, // 3 columns for desktop
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.8,
      ),
      itemCount: pixabayService.images.length,
      itemBuilder: (context, index) {
        final image = pixabayService.images[index];
        return ImageCard(image: image);
      },
    );
  }
}