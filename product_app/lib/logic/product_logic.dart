import '../entities/product.dart';

Product? mostExpensive;
Product? cheapest;
Product? highestQuantity;
Product? lowestQuantity;

double totalPrice = 0;
int productCount = 0;


void addProduct(Product product) {
  productCount++;
  totalPrice += product.price;

  if (mostExpensive == null ||
      product.price > mostExpensive!.price) {
    mostExpensive = product;
  }

  if (cheapest == null ||
      product.price < cheapest!.price) {
    cheapest = product;
  }

  if (highestQuantity == null ||
      product.quantity > highestQuantity!.quantity) {
    highestQuantity = product;
  }

  if (lowestQuantity == null ||
      product.quantity < lowestQuantity!.quantity) {
    lowestQuantity = product;
  }
}



bool hasProducts() {
  return productCount > 0;
}

double averagePrice() {
  if (productCount == 0) {
    return 0;
  }

  return totalPrice / productCount;
}