import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:ar_capstone2/models/vegetable_model.dart';

class ARActivity3DPage extends StatefulWidget {
  const ARActivity3DPage({super.key});

  @override
  State<ARActivity3DPage> createState() => _ARActivity3DPageState();
}

class _ARActivity3DPageState extends State<ARActivity3DPage> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isCameraInitialized = false;
  Vegetable? _selectedVegetable;
  List<PlacedVegetable> _placedVegetables = [];
  PlacedVegetable? _draggedVegetable;
  Offset? _dragPosition;

  final List<Vegetable> _vegetables = [
    Vegetable(
      id: 1,
      name: 'Sitaw',
      imagePath: 'assets/images/sitaw.png',
      modelPath: '',
      color: Colors.green,
      description: 'String beans - Rich in fiber and vitamins',
    ),
    Vegetable(
      id: 2,
      name: 'Talong',
      imagePath: 'assets/images/talong.png',
      modelPath: '',
      color: Colors.purple,
      description: 'Eggplant - High in antioxidants and fiber',
    ),
    Vegetable(
      id: 3,
      name: 'Sibuyas',
      imagePath: 'assets/images/onion.png',
      modelPath: '',
      color: Colors.brown,
      description: 'Contains antioxidants and anti-inflammatory compounds',
    ),
    Vegetable(
      id: 4,
      name: 'Carrot',
      imagePath: 'assets/images/carrot.png',
      modelPath: '',
      color: Colors.orange,
      description: 'Rich in Vitamin A and antioxidants',
    ),
    Vegetable(
      id: 5,
      name: 'Tomato',
      imagePath: 'assets/images/tomato.png',
      modelPath: '',
      color: Colors.red,
      description: 'Source of lycopene and Vitamin C',
    ),
    Vegetable(
      id: 6,
      name: 'Repolyo',
      imagePath: 'assets/images/cabbage.png',
      modelPath: '',
      color: Colors.green,
      description: 'Rich in Vitamin K and Vitamin C',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    super.dispose();
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras != null && _cameras!.isNotEmpty) {
        _cameraController = CameraController(
          _cameras![0],
          ResolutionPreset.medium,
          enableAudio: false,
        );

        await _cameraController!.initialize();

        if (mounted) {
          setState(() {
            _isCameraInitialized = true;
          });
        }
      }
    } catch (e) {
      debugPrint('Error initializing camera: $e');
      if (mounted) {
        _showErrorDialog('Camera Error', 'Failed to initialize camera: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AR Vegetable Garden'),
        backgroundColor: Colors.green[700],
        foregroundColor: Colors.white,
        actions: [
          if (_placedVegetables.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: _clearAllVegetables,
              tooltip: 'Clear All',
            ),
          IconButton(
            icon: const Icon(Icons.help_outline),
            onPressed: _showInstructions,
          ),
        ],
      ),
      body: _buildBody(),
      floatingActionButton: _selectedVegetable != null
          ? FloatingActionButton.extended(
              onPressed: _placeVegetable,
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: Text('Place ${_selectedVegetable!.name}'),
            )
          : null,
    );
  }

  Widget _buildBody() {
    if (!_isCameraInitialized) {
      return _buildLoadingScreen();
    }

    return Stack(
      children: [
        // Camera Preview
        SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: CameraPreview(_cameraController!),
        ),

        // Drag Target for dropping vegetables
        _buildDragTarget(),

        // Placed vegetables
        ..._buildVegetableOverlays(),

        // Dragging vegetable
        if (_draggedVegetable != null && _dragPosition != null)
          Positioned(
            left: _dragPosition!.dx - 40,
            top: _dragPosition!.dy - 40,
            child: _buildDraggingVegetable(_draggedVegetable!),
          ),

        // Vegetable Selection Panel
        Align(
          alignment: Alignment.bottomCenter,
          child: _buildVegetableSelectionPanel(),
        ),

        // Selected Vegetable Info
        if (_selectedVegetable != null)
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: _buildSelectedVegetableInfo(),
          ),

        // Instruction Overlay
        if (_selectedVegetable == null && _placedVegetables.isEmpty)
          Positioned(
            top: 16,
            left: 16,
            right: 16,
            child: _buildInstructionOverlay(),
          ),
      ],
    );
  }

  Widget _buildLoadingScreen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 20),
          Text(
            'Initializing Camera...',
            style: TextStyle(
              fontSize: 18,
              color: Colors.green[700],
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDragTarget() {
    return Positioned.fill(
      child: DragTarget<PlacedVegetable>(
        onWillAccept: (data) => true,
        onAccept: (vegetable) {
          if (_dragPosition != null) {
            _updateVegetablePosition(vegetable.id, _dragPosition!);
          }
          setState(() {
            _draggedVegetable = null;
            _dragPosition = null;
          });
        },
        builder: (context, candidateData, rejectedData) {
          return Container(color: Colors.transparent);
        },
      ),
    );
  }

  Widget _buildDraggingVegetable(PlacedVegetable vegetable) {
    return IgnorePointer(
      child: Opacity(
        opacity: 0.8,
        child: _buildVegetableImage(vegetable.vegetable, size: 80),
      ),
    );
  }

  List<Widget> _buildVegetableOverlays() {
    return _placedVegetables.map((placedVeg) {
      if (_draggedVegetable?.id == placedVeg.id) return const SizedBox.shrink();

      return Positioned(
        left: placedVeg.position.dx - 40,
        top: placedVeg.position.dy - 40,
        child: Draggable<PlacedVegetable>(
          data: placedVeg,
          feedback: _buildDragFeedback(placedVeg),
          childWhenDragging: Opacity(
            opacity: 0.3,
            child: _buildVegetableWidget(placedVeg),
          ),
          onDragStarted: () {
            setState(() {
              _draggedVegetable = placedVeg;
            });
          },
          onDragUpdate: (details) {
            setState(() {
              _dragPosition = details.globalPosition;
            });
          },
          onDragEnd: (details) {
            if (_draggedVegetable != null) {
              setState(() {
                _draggedVegetable = null;
                _dragPosition = null;
              });
            }
          },
          child: GestureDetector(
            onTap: () => _showVegetableOptions(placedVeg),
            child: _buildVegetableWidget(placedVeg),
          ),
        ),
      );
    }).toList();
  }

  Widget _buildDragFeedback(PlacedVegetable vegetable) {
    return Material(
      color: Colors.transparent,
      child: _buildVegetableImage(vegetable.vegetable, size: 80),
    );
  }

  Widget _buildVegetableWidget(PlacedVegetable placedVeg) {
    return Stack(
      children: [
        _buildVegetableImage(placedVeg.vegetable, size: 80),
        Positioned(
          top: 0,
          right: 0,
          child: GestureDetector(
            onTap: () => _removeVegetable(placedVeg.id),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                color: Colors.red,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.close, color: Colors.white, size: 16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildVegetableImage(Vegetable vegetable, {double size = 80}) {
    try {
      return Image.asset(
        vegetable.imagePath,
        width: size,
        height: size,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return _buildVegetableIcon(vegetable, size: size);
        },
      );
    } catch (e) {
      return _buildVegetableIcon(vegetable, size: size);
    }
  }

  Widget _buildVegetableIcon(Vegetable vegetable, {double size = 80}) {
    IconData icon;
    switch (vegetable.name.toLowerCase()) {
      case 'sitaw':
        icon = Icons.park;
        break;
      case 'talong':
        icon = Icons.egg;
        break;
      case 'sibuyas':
        icon = Icons.circle_outlined;
        break;
      case 'carrot':
        icon = Icons.eco;
        break;
      case 'tomato':
        icon = Icons.circle;
        break;
      case 'repolyo':
        icon = Icons.grass;
        break;
      default:
        icon = Icons.eco;
    }

    return Container(
      width: size,
      height: size,
      color: vegetable.color.withOpacity(0.3),
      child: Icon(icon, color: vegetable.color, size: size * 0.6),
    );
  }

  Widget _buildVegetableSelectionPanel() {
    return Container(
      height: 140,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.9),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.all(12.0),
            child: Text(
              'Select a Vegetable to Place',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemCount: _vegetables.length,
              itemBuilder: (context, index) {
                return _buildVegetableItem(_vegetables[index]);
              },
            ),
          ),
          const SizedBox(height: 8), // Bottom padding
        ],
      ),
    );
  }

  Widget _buildVegetableItem(Vegetable vegetable) {
    bool isSelected = _selectedVegetable?.id == vegetable.id;

    return GestureDetector(
      onTap: () => _selectVegetable(vegetable),
      child: Container(
        width: 100,
        margin: const EdgeInsets.all(6),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected
              ? vegetable.color.withOpacity(0.3)
              : Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(15),
          border: Border.all(
            color: isSelected ? vegetable.color : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildVegetableImage(vegetable, size: 60),
            const SizedBox(height: 8),
            Text(
              vegetable.name,
              style: TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedVegetableInfo() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: _selectedVegetable!.color, width: 2),
      ),
      child: Row(
        children: [
          _buildVegetableImage(_selectedVegetable!, size: 50),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _selectedVegetable!.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  _selectedVegetable!.description,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: _deselectVegetable,
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionOverlay() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.8),
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Icon(Icons.touch_app, color: Colors.green, size: 28),
              SizedBox(width: 10),
              Text(
                'AR Vegetable Garden',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          _InstructionStep(step: 1, text: 'Select a vegetable from below'),
          _InstructionStep(step: 2, text: 'Point camera at a flat surface'),
          _InstructionStep(step: 3, text: 'Tap the green button to place it'),
          _InstructionStep(step: 4, text: 'Drag vegetables to move them'),
          _InstructionStep(step: 5, text: 'Create your vegetable garden!'),
        ],
      ),
    );
  }

  void _selectVegetable(Vegetable vegetable) {
    setState(() {
      _selectedVegetable = vegetable;
    });
  }

  void _deselectVegetable() {
    setState(() {
      _selectedVegetable = null;
    });
  }

  void _placeVegetable() {
    if (_selectedVegetable == null) return;

    final newPosition = Offset(
      MediaQuery.of(context).size.width / 2,
      MediaQuery.of(context).size.height / 2 - 100,
    );

    setState(() {
      _placedVegetables.add(PlacedVegetable(
        vegetable: _selectedVegetable!,
        position: newPosition,
        id: DateTime.now().millisecondsSinceEpoch,
      ));
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_selectedVegetable!.name} placed successfully!'),
        backgroundColor: Colors.green,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _updateVegetablePosition(int vegetableId, Offset newPosition) {
    setState(() {
      final index =
          _placedVegetables.indexWhere((veg) => veg.id == vegetableId);
      if (index != -1) {
        _placedVegetables[index] = PlacedVegetable(
          vegetable: _placedVegetables[index].vegetable,
          position: newPosition,
          id: _placedVegetables[index].id,
        );
      }
    });
  }

  void _showVegetableOptions(PlacedVegetable placedVegetable) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.info, color: placedVegetable.vegetable.color),
              title: const Text('Vegetable Information'),
              onTap: () {
                Navigator.pop(context);
                _showVegetableDetails(placedVegetable.vegetable);
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete, color: Colors.red),
              title: const Text('Remove'),
              onTap: () {
                Navigator.pop(context);
                _removeVegetable(placedVegetable.id);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showVegetableDetails(Vegetable vegetable) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Row(
          children: [
            _buildVegetableImage(vegetable, size: 40),
            const SizedBox(width: 12),
            Text(vegetable.name),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 10),
              Text(
                vegetable.description,
                style: const TextStyle(fontSize: 14),
              ),
              const SizedBox(height: 15),
              const Text(
                'Health Benefits:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 5),
              const Text('• Rich in vitamins and minerals'),
              const Text('• High in dietary fiber'),
              const Text('• Contains antioxidants'),
              const Text('• Supports digestive health'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _removeVegetable(int id) {
    setState(() {
      _placedVegetables.removeWhere((veg) => veg.id == id);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Vegetable removed'),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _clearAllVegetables() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear All'),
        content: const Text('Remove all vegetables?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => _placedVegetables.clear());
            },
            child: const Text('Clear', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showInstructions() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('How to Use AR Garden'),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildInstructionStep(
                  1, 'Choose a vegetable from the selection panel'),
              _buildInstructionStep(
                  2, 'Point your camera at a flat, well-lit surface'),
              _buildInstructionStep(
                  3, 'Tap the green button to place the vegetable'),
              _buildInstructionStep(4, 'Drag vegetables to move them around'),
              _buildInstructionStep(5, 'Tap on vegetables for more options'),
              _buildInstructionStep(6, 'Create your perfect vegetable garden!'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got It!'),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionStep(int step, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: Colors.green,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                step.toString(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }

  void _showErrorDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}

class _InstructionStep extends StatelessWidget {
  final int step;
  final String text;

  const _InstructionStep({required this.step, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$step.',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}
