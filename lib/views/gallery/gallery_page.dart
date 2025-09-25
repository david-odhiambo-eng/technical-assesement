import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:tectnical_assessment/services/pixabay_service.dart';
import 'package:tectnical_assessment/widgets/image_card.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  final TextEditingController _searchController = TextEditingController();
  String _currentQuery = '';

  @override
  void initState() {
    super.initState();
    // Load some default images when the page opens
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final service = Provider.of<PixabayService>(context, listen: false);
      service.searchImages('nature'); // Default search
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch(String query) {
    if (query.trim().isEmpty) return;
    
    setState(() {
      _currentQuery = query.trim();
    });
    
    final service = Provider.of<PixabayService>(context, listen: false);
    service.searchImages(query.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Padding(
        padding: EdgeInsets.all(getValueForScreenType<double>(
          context: context,
          mobile: 8,
          tablet: 16,
          desktop: 16,
        )),
        child: Column(
          children: [
            // Search Header
            _buildSearchHeader(context),
            SizedBox(height: getValueForScreenType<double>(
              context: context,
              mobile: 12,
              tablet: 16,
              desktop: 16,
            )),
            
            // Content
            Expanded(
              child: _buildContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchHeader(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Container(
        padding: EdgeInsets.all(getValueForScreenType<double>(
          context: context,
          mobile: 12,
          tablet: 16,
          desktop: 16,
        )),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFE0F7FA), Color(0xFFE1BEE7)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Text(
              'Search Images',
              style: TextStyle(
                fontSize: getValueForScreenType<double>(
                  context: context,
                  mobile: 18,
                  tablet: 22,
                  desktop: 24,
                ),
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            SizedBox(height: getValueForScreenType<double>(
              context: context,
              mobile: 12,
              tablet: 16,
              desktop: 16,
            )),
            
            // Search Bar - Responsive layout
            getValueForScreenType<Widget>(
              context: context,
              mobile: _buildMobileSearchBar(),
              tablet: _buildDesktopSearchBar(),
              desktop: _buildDesktopSearchBar(),
            ),
            
            // Popular searches
            SizedBox(height: getValueForScreenType<double>(
              context: context,
              mobile: 8,
              tablet: 12,
              desktop: 12,
            )),
            _buildPopularSearches(),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileSearchBar() {
    return Column(
      children: [
        TextField(
          controller: _searchController,
          decoration: InputDecoration(
            hintText: 'Search images...',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide.none,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
          onSubmitted: _performSearch,
        ),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => _performSearch(_searchController.text),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.black87,
              padding: const EdgeInsets.symmetric(vertical: 12),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.search, color: Colors.white),
                SizedBox(width: 8),
                Text('Search', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDesktopSearchBar() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search for images (e.g., cats, cars, nature)',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
                borderSide: BorderSide.none,
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              suffixIcon: IconButton(
                icon: const Icon(Icons.clear),
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _currentQuery = '';
                  });
                },
              ),
            ),
            onSubmitted: _performSearch,
          ),
        ),
        const SizedBox(width: 8),
        Container(
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(8),
          ),
          child: IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () => _performSearch(_searchController.text),
          ),
        ),
      ],
    );
  }

  Widget _buildPopularSearches() {
    final popularSearches = ['cats', 'cars', 'nature', 'flowers', 'technology'];
    
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: popularSearches
          .map((tag) => ActionChip(
                label: Text(tag, style: const TextStyle(fontSize: 12)),
                onPressed: () => _performSearch(tag),
                backgroundColor: Colors.white.withOpacity(0.8),
              ))
          .toList(),
    );
  }

  Widget _buildContent() {
    return Consumer<PixabayService>(
      builder: (context, pixabayService, child) {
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
                    onPressed: () => _performSearch(_currentQuery.isNotEmpty ? _currentQuery : 'nature'),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          );
        }

        if (pixabayService.images.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    _currentQuery.isEmpty 
                      ? 'Enter a search term to find images'
                      : 'No images found for "$_currentQuery"',
                    style: TextStyle(color: Colors.grey[600], fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () => pixabayService.searchImages(_currentQuery),
          child: ScreenTypeLayout(
            mobile: _buildMobileLayout(pixabayService),
            tablet: _buildTabletLayout(pixabayService),
            desktop: _buildDesktopLayout(pixabayService),
          ),
        );
      },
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