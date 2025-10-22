import 'dart:io';

void eliminarProducto(List<Map<String, dynamic>> productos) {
  print("Ingrese el ID del producto a eliminar: ");
  String? entradaIdEliminar = stdin.readLineSync();
  int? idEliminar = int.tryParse(entradaIdEliminar ?? '');
  if (idEliminar == null) {
    print("ID inválido.\n");
    return;
  }

  int antes = productos.length;
  productos.removeWhere((prod) => prod['id'] == idEliminar);
  int despues = productos.length;

  if (antes == despues) {
    print("Producto no encontrado.\n");
  } else {
    // Reorganizar los IDs para que sean consecutivos desde 1
    productos.sort((a, b) => a['id'].compareTo(b['id']));
    for (int i = 0; i < productos.length; i++) {
      productos[i]['id'] = i + 1; // reasignar IDs consecutivos empezando en 1
    }

    print("Producto eliminado exitosamente y IDs actualizados.\n");
  }
}

