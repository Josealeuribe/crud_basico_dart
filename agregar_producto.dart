import 'dart:io';

void agregarProducto(List<Map<String, dynamic>> productos) {
  print("Ingrese el nombre del producto: ");
  String nombre = stdin.readLineSync()!;

  print("Ingrese el precio del producto: ");
  String? entradaPrecio = stdin.readLineSync();
  double? precio = double.tryParse(entradaPrecio ?? '');
  if (precio == null) {
    print("Precio inválido. Debe ser un número.\n");
    return;
  }

  print("Ingrese la cantidad del producto: ");
  String? entradaCantidad = stdin.readLineSync();
  int? cantidad = int.tryParse(entradaCantidad ?? '');
  if (cantidad == null) {
    print("Cantidad inválida. Debe ser un número entero.\n");
    return;
  }

  // Buscar el primer ID disponible (para no dejar huecos)
  int nuevoId = 1;
  while (productos.any((prod) => prod['id'] == nuevoId)) {
    nuevoId++;
  }

  productos.add({
    'id': nuevoId,
    'nombre': nombre,
    'precio': precio,
    'cantidad': cantidad,
  });

  print("Producto agregado exitosamente.\n");
}
