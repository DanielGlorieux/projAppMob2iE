import 'dart:io';

import 'package:app2ie/RecognizerScreen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late ImagePicker imagePicker;
  File? selectedImage;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    imagePicker = ImagePicker();
  }

  // Fonction pour prendre une photo avec la caméra
  Future<void> _takePhoto() async {
    try {
      setState(() {
        isLoading = true;
      });

      XFile? xfile = await imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: 85, // Optimise la qualité
      );

      if (xfile != null) {
        File image = File(xfile.path);
        setState(() {
          selectedImage = image;
        });
        _navigateToRecognizer(image);
      }
    } catch (e) {
      _showErrorDialog("Erreur caméra", "Impossible d'accéder à la caméra: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  // Fonction pour sélectionner une image depuis la galerie
  Future<void> _pickFromGallery() async {
    try {
      setState(() {
        isLoading = true;
      });

      XFile? xfile = await imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (xfile != null) {
        File image = File(xfile.path);
        setState(() {
          selectedImage = image;
        });
        _navigateToRecognizer(image);
      }
    } catch (e) {
      _showErrorDialog("Erreur galerie", "Impossible d'accéder à la galerie: $e");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  // Navigation vers l'écran de reconnaissance
  void _navigateToRecognizer(File image) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (ctx) => RecognizerScreen(image),
      ),
    );
  }

  // Fonction scan rapide (caméra directe)
  void _quickScan() {
    _takePhoto();
  }

  // Fonction reconnaissance (depuis galerie)
  void _recognize() {
    _pickFromGallery();
  }

  // Fonction d'amélioration d'image (placeholder pour futures fonctionnalités)
  void _enhance() {
    if (selectedImage != null) {
      _showInfoDialog("Amélioration", "Fonctionnalité d'amélioration d'image à venir !");
    } else {
      _showInfoDialog("Aucune image", "Sélectionnez d'abord une image à améliorer.");
    }
  }

  // Fonction de rotation d'image
  void _rotateImage() {
    if (selectedImage != null) {
      _showInfoDialog("Rotation", "Fonctionnalité de rotation à venir !");
      // Ici tu peux implémenter la rotation avec un package comme image
    } else {
      _showInfoDialog("Aucune image", "Sélectionnez d'abord une image à faire tourner.");
    }
  }

  // Affichage des erreurs
  void _showErrorDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // Affichage des infos
  void _showInfoDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(message),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text('OK'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        padding: EdgeInsets.only(top: 60, bottom: 10, left: 5, right: 5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Menu principal avec les 3 actions
            Card(
              color: Colors.cyan,
              elevation: 8,
              child: Container(
                height: 80,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                      onTap: _quickScan,
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.scanner,
                            size: 38,
                            color: Colors.white,
                          ),
                          Text(
                            "Scan",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: _recognize,
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.document_scanner,
                            size: 38,
                            color: Colors.white,
                          ),
                          Text(
                            "Recognize",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                    ),
                    InkWell(
                      onTap: _enhance,
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.assignment_sharp,
                            size: 38,
                            color: Colors.white,
                          ),
                          Text(
                            "Enhance",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Zone d'aperçu centrale
            Card(
              color: Colors.grey[100],
              elevation: 4,
              child: Container(
                height: MediaQuery.of(context).size.height - 280,
                width: double.infinity,
                child: selectedImage != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    selectedImage!,
                    fit: BoxFit.contain,
                  ),
                )
                    : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.camera_alt_outlined,
                      size: 80,
                      color: Colors.grey[400],
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Aucune image sélectionnée",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      "Utilisez les boutons ci-dessous\npour scanner ou choisir une image",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Barre d'outils du bas
            Card(
              color: Colors.cyan,
              elevation: 8,
              child: Container(
                height: 80,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                      onTap: _rotateImage,
                      child: Container(
                        padding: EdgeInsets.all(10),
                        child: const Icon(
                          Icons.rotate_left_outlined,
                          size: 38,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: isLoading ? null : _takePhoto,
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: isLoading
                            ? const SizedBox(
                          width: 34,
                          height: 34,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 3,
                          ),
                        )
                            : const Icon(
                          Icons.camera,
                          size: 50,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: isLoading ? null : _pickFromGallery,
                      child: Container(
                        padding: EdgeInsets.all(10),
                        child: const Icon(
                          Icons.image_outlined,
                          size: 38,
                          color: Colors.white,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}