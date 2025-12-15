import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/photo_controller.dart';
import '../providers/photo_provider.dart';
import '../widgets/photo_item.dart';

class PhotoView extends StatelessWidget {
  const PhotoView({super.key});

  @override
  Widget build(BuildContext context) {
    //provider
    final provider = Provider.of<PhotoProvider>(context);
    final controller = PhotoController(provider: provider);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Galería de Fotos',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        elevation: 0,
        backgroundColor: Colors.green.shade700,
      ),
      body: provider.photos.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.photo_library_outlined,
                    size: 80,
                    color: Colors.grey.shade400,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No hay fotos aún',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Presiona el botón para tomar tu primera foto',
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade500),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemCount: provider.photos.length,
              itemBuilder: (_, index) {
                return PhotoItem(photo: provider.photos[index]);
              },
            ),
      //camera
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => controller.takePhoto(context),
        icon: const Icon(Icons.camera_alt_rounded, color: Colors.white),
        label: const Text('Capturar', style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.green.shade700,
        elevation: 4,
      ),
    );
  }
}
