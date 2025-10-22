import 'dart:io';

void actualizarProducto(List<Map<String, dynamic>> productos) {
  print("Ingrese el ID del producto a actualizar: ");
  String? entradaIdActualizar = stdin.readLineSync();
  int? idActualizar = int.tryParse(entradaIdActualizar ?? '');
  if (idActualizar == null) {
    print("ID inválido.\n");
    return;
  }

  int index = productos.indexWhere((prod) => prod['id'] == idActualizar);

  if (index == -1) {
    print("Producto no encontrado.\n");
  } else {
    print("Ingrese el nuevo nombre del producto (actual: ${productos[index]['nombre']}): ");
    String nuevoNombre = stdin.readLineSync()!;

    print("Ingrese el nuevo precio del producto (actual: \$${productos[index]['precio']}): ");
    String? entradaNuevoPrecio = stdin.readLineSync();
    double? nuevoPrecio = double.tryParse(entradaNuevoPrecio ?? '');
    if (nuevoPrecio == null) {
      print("Precio inválido. Debe ser un número.\n");
      return;
    }

    print("Ingrese la nueva cantidad del producto (actual: ${productos[index]['cantidad']}): ");
    String? entradaNuevaCantidad = stdin.readLineSync();
    int? nuevaCantidad = int.tryParse(entradaNuevaCantidad ?? '');
    if (nuevaCantidad == null) {
      print("Cantidad inválida. Debe ser un número entero.\n");
      return;
    }

    productos[index]['nombre'] = nuevoNombre;
    productos[index]['precio'] = nuevoPrecio;
    productos[index]['cantidad'] = nuevaCantidad;

    print("Producto actualizado exitosamente.\n");
  }
}
