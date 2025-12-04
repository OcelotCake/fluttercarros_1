import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/car.dart';
import '../services/car_service.dart';
import 'car_form_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCars();
    });
  }

  Future<void> _loadCars() async {
    final carService = Provider.of<CarService>(context, listen: false);
    await carService.loadCars();
  }

  @override
  Widget build(BuildContext context) {
    final carService = Provider.of<CarService>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Car Manager'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: carService.isLoading ? null : _loadCars,
          ),
        ],
      ),
      body: _buildBody(carService),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CarFormPage(),
            ),
          ).then((_) => _loadCars());
        },
      ),
    );
  }

  Widget _buildBody(CarService carService) {
    if (carService.isLoading && carService.cars.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (carService.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Error: ${carService.error}'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _loadCars,
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (carService.cars.isEmpty) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.directions_car_outlined,
              size: 80,
              color: Colors.grey,
            ),
            SizedBox(height: 20),
            Text(
              'No cars in your collection',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            SizedBox(height: 10),
            Text(
              'Tap the + button to add your first car',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: _loadCars,
      child: ListView.builder(
        itemCount: carService.cars.length,
        itemBuilder: (context, index) {
          final car = carService.cars[index];
          return _buildCarCard(context, car, carService);
        },
      ),
    );
  }

  Widget _buildCarCard(BuildContext context, Car car, CarService carService) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            // Car Icon
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.blue.shade100,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Center(
                child: Icon(
                  Icons.directions_car,
                  color: Colors.blue.shade800,
                  size: 30,
                ),
              ),
            ),
            
            const SizedBox(width: 16),
            
            // Car Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${car.brand} ${car.model}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  const SizedBox(height: 4),
                  
                  Row(
                    children: [
                      _buildDetailChip('${car.year}', Icons.calendar_today),
                      const SizedBox(width: 8),
                      _buildDetailChip(
                        '\$${car.price.toStringAsFixed(0)}',
                        Icons.attach_money,
                      ),
                      const SizedBox(width: 8),
                      _buildDetailChip(
                        car.automatic ? 'Auto' : 'Manual',
                        Icons.settings,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Edit/Delete Buttons
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // EDIT BUTTON
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.edit,
                      size: 20,
                      color: Colors.blue,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CarFormPage(
                          carToEdit: car,
                          isEditing: true,
                        ),
                      ),
                    ).then((_) => _loadCars());
                  },
                ),
                
                // DELETE BUTTON
                IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.red.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.delete,
                      size: 20,
                      color: Colors.red,
                    ),
                  ),
                  onPressed: () {
                    _showDeleteConfirmationDialog(context, carService, car.id);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailChip(String text, IconData icon) {
    return Chip(
      label: Text(text),
      avatar: Icon(icon, size: 16),
      backgroundColor: Colors.grey.shade100,
      labelStyle: const TextStyle(fontSize: 12),
      visualDensity: VisualDensity.compact,
      padding: const EdgeInsets.symmetric(horizontal: 8),
    );
  }

  void _showDeleteConfirmationDialog(BuildContext context, CarService carService, String carId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Car'),
        content: const Text('Are you sure you want to delete this car? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              Navigator.pop(context);
              final success = await carService.deleteCar(carId);
              if (!success && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Failed to delete car: ${carService.error}'),
                    backgroundColor: Colors.red,
                  ),
                );
              }
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}