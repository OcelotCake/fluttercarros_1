import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/car.dart';

class CarService extends ChangeNotifier {
  List<Car> _cars = [];
  bool _isLoading = false;
  String? _error;

  List<Car> get cars => _cars;
  bool get isLoading => _isLoading;
  String? get error => _error;

  // YOUR MOCKAPI ENDPOINT - MAKE SURE THIS IS CORRECT
  static const String baseUrl = 'https://6912665b52a60f10c8218a8d.mockapi.io/api/v1';
  static const String endpoint = '/cars';

  // Full API URL for debugging
  String get apiUrl => '$baseUrl$endpoint';

  Future<void> loadCars() async {
    print('Loading cars from: $apiUrl'); // Debug print
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await http.get(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
      );

      print('API Response Status: ${response.statusCode}'); // Debug
      print('API Response Body: ${response.body}'); // Debug

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        print('Number of cars received: ${data.length}'); // Debug
        
        _cars = data.map((item) => Car.fromMap(item)).toList();
        
        if (_cars.isEmpty) {
          print('No cars in API. Empty list.'); // Debug
        } else {
          print('Successfully loaded ${_cars.length} cars'); // Debug
        }
      } else {
        _error = 'API Error: ${response.statusCode} - ${response.reasonPhrase}';
        print('Error: $_error'); // Debug
      }
    } catch (e) {
      _error = 'Network Error: $e';
      print('Exception: $e'); // Debug
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> addCar(Car car) async {
    print('Adding car to: $apiUrl'); // Debug
    print('Car data: ${car.toMap()}'); // Debug
    
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(car.toMap()),
      );

      print('Add Car Response: ${response.statusCode}'); // Debug
      print('Response Body: ${response.body}'); // Debug

      _isLoading = false;
      notifyListeners();

      if (response.statusCode == 201) {
        print('Car added successfully!'); // Debug
        await loadCars(); // Reload to get the new car with ID
        return true;
      } else {
        _error = 'Failed to add car: ${response.statusCode} - ${response.body}';
        print('Error: $_error'); // Debug
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _error = 'Error adding car: $e';
      print('Exception: $e'); // Debug
      notifyListeners();
      return false;
    }
  }

  Future<bool> updateCar(String id, Car updatedCar) async {
    print('Updating car at: $apiUrl/$id'); // Debug
    print('Updated data: ${updatedCar.toMap()}'); // Debug
    
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.put(
        Uri.parse('$apiUrl/$id'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(updatedCar.toMap()),
      );

      print('Update Response: ${response.statusCode}'); // Debug
      
      _isLoading = false;
      notifyListeners();

      if (response.statusCode == 200) {
        print('Car updated successfully!'); // Debug
        await loadCars();
        return true;
      } else {
        _error = 'Failed to update car: ${response.statusCode}';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _error = 'Error updating car: $e';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteCar(String id) async {
    print('Deleting car from: $apiUrl/$id'); // Debug
    
    _isLoading = true;
    notifyListeners();

    try {
      final response = await http.delete(
        Uri.parse('$apiUrl/$id'),
      );

      print('Delete Response: ${response.statusCode}'); // Debug
      
      _isLoading = false;
      notifyListeners();

      if (response.statusCode == 200) {
        print('Car deleted successfully!'); // Debug
        await loadCars();
        return true;
      } else {
        _error = 'Failed to delete car: ${response.statusCode}';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _isLoading = false;
      _error = 'Error deleting car: $e';
      notifyListeners();
      return false;
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}