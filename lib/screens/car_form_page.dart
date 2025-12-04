import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/car.dart';
import '../services/car_service.dart';

class CarFormPage extends StatefulWidget {
  final Car? carToEdit;
  final bool isEditing;
  
  const CarFormPage({
    Key? key,
    this.carToEdit,
    this.isEditing = false,
  }) : super(key: key);
  
  @override
  _CarFormPageState createState() => _CarFormPageState();
}

class _CarFormPageState extends State<CarFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _brandController;
  late TextEditingController _modelController;
  late TextEditingController _yearController;
  late TextEditingController _priceController;
  bool _automatic = true;
  
  @override
  void initState() {
    super.initState();
    _brandController = TextEditingController(text: widget.carToEdit?.brand ?? '');
    _modelController = TextEditingController(text: widget.carToEdit?.model ?? '');
    _yearController = TextEditingController(
      text: widget.carToEdit?.year.toString() ?? ''
    );
    _priceController = TextEditingController(
      text: widget.carToEdit?.price.toString() ?? ''
    );
    _automatic = widget.carToEdit?.automatic ?? true;
  }
  
  @override
  void dispose() {
    _brandController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _priceController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    final carService = Provider.of<CarService>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEditing ? 'Edit Car' : 'Add New Car'),
        actions: widget.isEditing ? [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              _showDeleteDialog(context, carService, widget.carToEdit!.id);
            },
          ),
        ] : null,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _brandController,
                decoration: const InputDecoration(
                  labelText: 'Brand',
                  hintText: 'e.g., Toyota, Ford',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a brand';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _modelController,
                decoration: const InputDecoration(
                  labelText: 'Model',
                  hintText: 'e.g., Corolla, Mustang',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a model';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _yearController,
                decoration: const InputDecoration(
                  labelText: 'Year',
                  hintText: 'e.g., 2020',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a year';
                  }
                  final year = int.tryParse(value);
                  if (year == null || year < 1886 || year > DateTime.now().year + 1) {
                    return 'Please enter a valid year';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(
                  labelText: 'Price (\$)',
                  hintText: 'e.g., 25000.00',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter price';
                  }
                  final price = double.tryParse(value);
                  if (price == null || price <= 0) {
                    return 'Please enter a valid price';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              
              // FIXED TRANSMISSION SELECTOR
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Transmission Type',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        // Automatic Option
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _automatic = true;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                color: _automatic 
                                    ? Colors.blue.shade50 
                                    : Colors.transparent,
                                border: Border.all(
                                  color: _automatic 
                                      ? Colors.blue 
                                      : Colors.grey.shade300,
                                  width: _automatic ? 2 : 1,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.autorenew,
                                    color: _automatic ? Colors.blue : Colors.grey,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Automatic',
                                    style: TextStyle(
                                      fontWeight: _automatic 
                                          ? FontWeight.bold 
                                          : FontWeight.normal,
                                      color: _automatic ? Colors.blue : Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Manual Option
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              setState(() {
                                _automatic = false;
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                vertical: 12,
                                horizontal: 8,
                              ),
                              decoration: BoxDecoration(
                                color: !_automatic 
                                    ? Colors.orange.shade50 
                                    : Colors.transparent,
                                border: Border.all(
                                  color: !_automatic 
                                      ? Colors.orange 
                                      : Colors.grey.shade300,
                                  width: !_automatic ? 2 : 1,
                                ),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.settings,
                                    color: !_automatic ? Colors.orange : Colors.grey,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'Manual',
                                    style: TextStyle(
                                      fontWeight: !_automatic 
                                          ? FontWeight.bold 
                                          : FontWeight.normal,
                                      color: !_automatic ? Colors.orange : Colors.grey.shade700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    // Alternative: Using traditional Radio buttons (non-deprecated)
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Radio<bool>(
                          value: true,
                          groupValue: _automatic,
                          onChanged: (bool? value) {
                            if (value != null) {
                              setState(() {
                                _automatic = value;
                              });
                            }
                          },
                        ),
                        const Text('Automatic'),
                        const SizedBox(width: 30),
                        Radio<bool>(
                          value: false,
                          groupValue: _automatic,
                          onChanged: (bool? value) {
                            if (value != null) {
                              setState(() {
                                _automatic = value;
                              });
                            }
                          },
                        ),
                        const Text('Manual'),
                      ],
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // SAVE/UPDATE BUTTON WITH BETTER FEEDBACK
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: widget.isEditing ? Colors.blue : Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () async {
                  if (_formKey.currentState!.validate()) {
                    // Show loading
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) => const Center(
                        child: CircularProgressIndicator(),
                      ),
                    );
                    
                    try {
                      // Prepare car data
                      final car = Car(
                        id: widget.carToEdit?.id ?? '',
                        brand: _brandController.text.trim(),
                        model: _modelController.text.trim(),
                        year: int.tryParse(_yearController.text) ?? 0,
                        price: double.tryParse(_priceController.text) ?? 0.0,
                        automatic: _automatic,
                        dataCreated: widget.carToEdit?.dataCreated ?? DateTime.now(),
                      );
                      
                      print('Saving car: ${car.toMap()}'); // Debug
                      
                      bool success;
                      if (widget.isEditing && widget.carToEdit != null) {
                        success = await carService.updateCar(widget.carToEdit!.id, car);
                      } else {
                        success = await carService.addCar(car);
                      }
                      
                      // Close loading dialog
                      if (context.mounted) {
                        Navigator.pop(context);
                      }
                      
                      if (success) {
                        // Success - return to home
                        if (context.mounted) {
                          Navigator.pop(context);
                        }
                      } else {
                        // Error - show message
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                carService.error ?? 'Operation failed',
                                style: const TextStyle(color: Colors.white),
                              ),
                              backgroundColor: Colors.red,
                              duration: const Duration(seconds: 3),
                            ),
                          );
                        }
                      }
                    } catch (e) {
                      // Close loading dialog
                      if (context.mounted) {
                        Navigator.pop(context);
                      }
                      
                      if (context.mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Error: $e'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      }
                    }
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(widget.isEditing ? Icons.save : Icons.add),
                    const SizedBox(width: 10),
                    Text(
                      widget.isEditing ? 'UPDATE CAR' : 'ADD CAR',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              
              // CANCEL BUTTON
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.cancel),
                    SizedBox(width: 10),
                    Text(
                      'CANCEL',
                      style: TextStyle(fontSize: 16),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  void _showDeleteDialog(BuildContext context, CarService carService, String carId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Car'),
        content: const Text('Are you sure you want to delete this car? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.blue)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
            onPressed: () async {
              // Show loading
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (context) => const Center(
                  child: CircularProgressIndicator(),
                ),
              );
              
              final success = await carService.deleteCar(carId);
              
              // Close loading dialog
              if (context.mounted) {
                Navigator.pop(context);
              }
              
              if (success && context.mounted) {
                // Close delete dialog
                Navigator.pop(context);
                // Close form page
                Navigator.pop(context);
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Car deleted successfully'),
                    backgroundColor: Colors.green,
                  ),
                );
              } else if (context.mounted) {
                // Show error
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Failed to delete: ${carService.error}'),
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