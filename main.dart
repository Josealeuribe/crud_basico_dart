import 'dart:io';

import 'agregar_producto.dart';
import 'listar_productos.dart';
import 'actualizar_producto.dart';
import 'eliminar_producto.dart';

void main() {
  int? opcion;
  List<Map<String, dynamic>> productos = [];

  do {
    print("\n");
    print("Menú de Gestión de Productos:\n");
    print("1) Agregar producto");
    print("2) Listar productos");
    print("3) Actualizar producto");
    print("4) Eliminar producto");
    print("5) Salir\n");

    opcion = int.tryParse(stdin.readLineSync() ?? '');

    if (opcion == null) {
      print("Por favor, ingresa un número válido.\n");
      continue;
    }

    switch (opcion) {
      case 1:
        agregarProducto(productos);
        break;
      case 2:
        listarProductos(productos);
        break;
      case 3:
        actualizarProducto(productos);
        break;
      case 4:
        eliminarProducto(productos);
        break;
      case 5:
        print("Saliendo...");
        break;
      default:
        print("Opción no válida.\n");
    }
  } while (opcion != 5);
}
