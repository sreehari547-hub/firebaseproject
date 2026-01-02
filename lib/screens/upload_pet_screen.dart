import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'home_screen.dart';
import 'dart:math';

class UploadPetScreen extends StatefulWidget {
  const UploadPetScreen({super.key});

  @override
  State<UploadPetScreen> createState() => _UploadPetScreenState();
}

class _UploadPetScreenState extends State<UploadPetScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _ageController = TextEditingController();
  final _breedController = TextEditingController();
  final _locationController = TextEditingController();
  bool _isLoading = false;
  // Map of pet type -> sample image URLs (we do not upload images to Firebase Storage)
  final Map<String, List<String>> _petImageMap = {
    'Dog': [
      'https://headsupfortails.com/cdn/shop/articles/Poodle_1_96ca9344-a71f-4711-b766-387d59df98e3_x630.jpg?v=1759476821',
      'https://images.unsplash.com/photo-1558788353-f76d92427f16?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8ZG9nJTIwYnJlZWRzfGVufDB8fDB8fHww',
      'https://modernvetga.com/wp-content/uploads/2024/11/photo876651-1080x658.jpg',
      'https://cdn.shopify.com/s/files/1/0086/0795/7054/files/Indie.jpg?v=1645179817',
      'https://hips.hearstapps.com/hmg-prod/images/large-dog-breeds-lead-1550810849.jpg?crop=1.00xw:0.758xh;0,0.156xh&resize=640:*',
      'https://headsupfortails.com/cdn/shop/articles/Large-Dog-Breed.jpg?v=1753788018',
      'https://www.thesprucepets.com/thmb/yH_dVf9ehigKYxqsvP5IHKviUKQ=/724x0/filters:no_upscale():strip_icc()/GettyImages-1313232209-e412c4dc9411489f8197c9c0067c94ed.jpg',
      'https://www.dailypaws.com/thmb/24ukTOrqTbG6q4nBm0F_SHAr4m4=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Catahoula-Leopard-Dog-lying-down-627457592-2000-dbf0c992831a402888340a564344afab.jpg',


    ],
    'Cat': [
      'https://cdn.shopify.com/s/files/1/0086/0795/7054/files/Bengal_Cat.jpg?v=1722406738',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTdULz3xsXe5dnOIpRvVFG9qbUK3XcPkyRe7g&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbLoEcbNhP9MTqQ8k6GDKmrlb-LCOfujGwAg&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT_aFEPbgdreShtwAJKzMpZxj8-uA8yh9-Aow&s',
      'https://www.pd.com.au/wp-content/uploads/2020/12/British-Short-Haired-cat.jpg.webp',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTDMpFB2uREuJx5qrbKDE0DfdtpnScQFhrIlA&s',
      'https://i0.wp.com/katzenworld.co.uk/wp-content/uploads/2019/07/Sphynx-Cat.jpg',
      'https://publish.purewow.net/wp-content/uploads/sites/2/2022/01/rarest-cat-breeds.jpg?resize=720%2C780',


    ],
    'Bird': [
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTTNfggYAxtv7sIF2mhlh9nbFZVoW0kORrs8w&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzr59XuSRDc1aKdxlD4z-NnZQZ5gGwrNz2aA&s',
      'https://images.happypet.care/public_assets/bird-module/conure.webp',
      'https://blog.petloverscentre.com/wp-content/uploads/2022/05/Types-of-parrots.png',
      'https://pet-health-content-media.chewy.com/wp-content/uploads/2025/04/16152628/202503best-pet-birds-finch-tucko019.jpg',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ_7UKWUNj45Sp-D1JXEZXTnHwERjJNTUyzeQ&s',
      'https://www.agriculture.com/thmb/Kr3O4rcjfnZP2NloXDMc8-cgK4k=/1500x0/filters:no_upscale():max_bytes(150000):strip_icc()/Neuharth.004-1-2000-65d5a2e1778040fe87351be35bf34dce.jpg',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTHgtS3av_rHLWX2-T0ngMqVyloMlyOtQbK2A&s',

    ],
    'Rabbit': [
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSBObmY3rCCs70VzJq_WXIr5PwzdX0_QkyQ0A&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQma8Q8LD1ZTenEpiDpgv8u62JpkYzA7RAZ2g&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJVcg6XyhAdHpf7L2F3T1Srj4Rby3DM6qNIA&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAuIjSgqMlo8dq8if6O4_EBKHKiP0xieoBiQ&s',
      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ24zC8mCPgFeQCZ3cq94Tww-I5FXzB4OwJYA&s',
      'https://images.saymedia-content.com/.image/t_share/MTc0OTY5NzMyNzY3NDkyMDY0/best-pet-rabbit-breeds.png',

    ],
    'Other': [
      'https://media.istockphoto.com/id/1296353202/photo/group-of-pets-posing-around-a-border-collie-dog-cat-ferret-rabbit-bird-fish-rodent.jpg?s=612x612&w=0&k=20&c=l4UJze9hXcNABS_3QJcaOU07R1pcuV3L7w_IJTu9o2c=',
      'https://www.shutterstock.com/image-photo/group-pets-together-raw-above-600nw-2308557537.jpg'
    ],
  };

  String _selectedType = 'Dog';
  String _selectedImageUrl = '';
  int _currentImageIndex = 0;

  @override
  void dispose() {
    _nameController.dispose();
    _ageController.dispose();
    _breedController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _pickImageForType(_selectedType, index: 0);
  }

  void _pickImageForType(String type, {int? index, bool random = false}) {
    final list = _petImageMap[type] ?? _petImageMap['Other']!;
    if (random || index == null) {
      final r = Random();
      _currentImageIndex = r.nextInt(list.length);
    } else {
      _currentImageIndex = index % list.length;
    }
    _selectedImageUrl = list[_currentImageIndex];
    if (mounted) setState(() {});
  }

  void _prevImage() {
    final list = _petImageMap[_selectedType] ?? _petImageMap['Other']!;
    _currentImageIndex = (_currentImageIndex - 1 + list.length) % list.length;
    _selectedImageUrl = list[_currentImageIndex];
    if (mounted) setState(() {});
  }

  void _nextImage() {
    final list = _petImageMap[_selectedType] ?? _petImageMap['Other']!;
    _currentImageIndex = (_currentImageIndex + 1) % list.length;
    _selectedImageUrl = list[_currentImageIndex];
    if (mounted) setState(() {});
  }

  Future<void> _uploadPet() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      final User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        throw Exception('User not logged in');
      }

      // Save pet details to Firestore with selected image URL (no Storage upload)
      await FirebaseFirestore.instance.collection('pets').add({
        'name': _nameController.text.trim(),
        'age': int.parse(_ageController.text.trim()),
        'breed': _breedController.text.trim(),
        'location': _locationController.text.trim(),
        'imageUrl': _selectedImageUrl, // Store selected image URL only
        'ownerId': user.uid,
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Pet uploaded successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const HomeScreen()),
        );
      }
    } on FirebaseException catch (e) {
      String errorMessage = 'Upload failed';
      if (e.code == 'permission-denied') {
        errorMessage = 'Permission denied. Please check Firestore security rules.';
      } else if (e.code == 'unauthenticated') {
        errorMessage = 'User not authenticated. Please log in again.';
      } else if (e.code == 'unavailable') {
        errorMessage = 'Firestore is unavailable. Please check your internet connection.';
      } else {
        errorMessage = 'Upload failed: ${e.code} - ${e.message ?? "Unknown error"}';
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(errorMessage),
            duration: const Duration(seconds: 5),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            duration: const Duration(seconds: 5),
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload Pet'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              // Pet Type selector
              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                decoration: const InputDecoration(
                  labelText: 'Pet Type',
                  border: OutlineInputBorder(),
                ),
                items: _petImageMap.keys
                    .map((k) => DropdownMenuItem(value: k, child: Text(k)))
                    .toList(),
                onChanged: (val) {
                  if (val == null) return;
                  _selectedType = val;
                  _pickImageForType(val);
                },
              ),
              const SizedBox(height: 12),
              // Preview of selected/sample image for the chosen type
              Container(
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: _selectedImageUrl.isNotEmpty
                      ? Image.network(
                          _selectedImageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: Colors.grey[300],
                              child: const Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.pets, size: 50),
                                  SizedBox(height: 8),
                                  Text('Image not available'),
                                ],
                              ),
                            );
                          },
                        )
                      : Container(
                          color: Colors.grey[300],
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.pets, size: 50),
                              SizedBox(height: 8),
                              Text('No image selected'),
                            ],
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: _selectedImageUrl.isEmpty ? null : _prevImage,
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const Icon(Icons.arrow_forward),
                    onPressed: _selectedImageUrl.isEmpty ? null : _nextImage,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Pet Name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.pets),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter pet name';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _ageController,
                decoration: const InputDecoration(
                  labelText: 'Age',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.cake),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter age';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Please enter a valid number';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _breedController,
                decoration: const InputDecoration(
                  labelText: 'Breed',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.category),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter breed';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(
                  labelText: 'Location',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.location_on),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter location';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _isLoading ? null : _uploadPet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Upload Pet'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

