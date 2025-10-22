import 'dart:io';

void listarProductos(List<Map<String, dynamic>> productos) {
  if (productos.isEmpty) {
    print("No hay productos registrados.\n");
  } else {
    print("Lista de productos:");

    var productosOrdenados = List<Map<String, dynamic>>.from(productos);
    productosOrdenados.sort((a, b) => a['id'].compareTo(b['id']));

    for (var producto in productosOrdenados) {
      print("ID: ${producto['id']}, Nombre: ${producto['nombre']}, Precio: \$${producto['precio']}, cantidad: ${producto['cantidad']}");
    }
    print("");
  }
}
