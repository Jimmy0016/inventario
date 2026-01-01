import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagenPerfil extends StatefulWidget {
  final String? imageUrl;
  final Function(String?) onImageSelected;

  const ImagenPerfil({
    Key? key,
    this.imageUrl,
    required this.onImageSelected,
  }) : super(key: key);

  @override
  State<ImagenPerfil> createState() => _ImagenPerfilState();
}

class _ImagenPerfilState extends State<ImagenPerfil> {
  String? _currentImageUrl;

  @override
  void initState() {
    super.initState();
    _currentImageUrl = widget.imageUrl;
  }

  Future<void> _seleccionarImagen() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        _currentImageUrl = pickedFile.path;
      });
      widget.onImageSelected(pickedFile.path);
    }
  }

  Future<void> _ingresarUrlManual() async {
    final controller = TextEditingController();
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Ingrese URL de la imagen'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: 'https://...'),
        ),
        actions: [
          TextButton(
            child: const Text('Cancelar'),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: const Text('Aceptar'),
            onPressed: () {
              setState(() {
                _currentImageUrl = controller.text.trim();
              });
              widget.onImageSelected(controller.text.trim());
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isNetworkImage = _currentImageUrl != null && _currentImageUrl!.startsWith('http');

    return Column(
      children: [
        GestureDetector(
          onTap: () => _mostrarOpciones(context),
          child: CircleAvatar(
            radius: 50,
            backgroundColor: Colors.grey[300],
            backgroundImage: _currentImageUrl != null
                ? isNetworkImage
                    ? NetworkImage(_currentImageUrl!)
                    : FileImage(File(_currentImageUrl!)) as ImageProvider
                : null,
            child: _currentImageUrl == null
                ? const Icon(Icons.person, size: 50, color: Colors.grey)
                : null,
          ),
        ),
        const SizedBox(height: 8),
        TextButton(
          onPressed: () => _mostrarOpciones(context),
          child: const Text('Cambiar imagen'),
        ),
      ],
    );
  }

  void _mostrarOpciones(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Seleccionar desde galería'),
              onTap: () {
                Navigator.pop(context);
                _seleccionarImagen();
              },
            ),
            ListTile(
              leading: const Icon(Icons.link),
              title: const Text('Ingresar URL de imagen'),
              onTap: () {
                Navigator.pop(context);
                _ingresarUrlManual();
              },
            ),
          ],
        ),
      ),
    );
  }
}
