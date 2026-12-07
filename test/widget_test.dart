import 'package:flutter_test/flutter_test.dart';
import 'package:pos_warung/core/currency_format.dart';
import 'package:pos_warung/models/product_model.dart';
import 'package:pos_warung/providers/cart_provider.dart';

void main() {
  group('CurrencyFormat Test', () {
    test('Format IDR and stock formatting', () {
      expect(CurrencyFormat.toIdr(15000), 'Rp 15.000');
      expect(CurrencyFormat.toIdr(0), 'Rp 0');
      expect(CurrencyFormat.formatStock(10.0), '10');
      expect(CurrencyFormat.formatStock(0.25), '0.25');
    });
  });

  group('CartProvider Test', () {
    test('Add regular product and nominal calculations', () {
      final cart = CartProvider();
      final product = ProductModel(
        id: 1,
        name: 'Minyak Goreng 1L',
        baseUnit: 'liter',
        baseBuyPrice: 14000,
        baseSellPrice: 17000,
        currentStock: 10,
        minStockAlert: 2,
        allowNominalBuy: true,
        units: [
          ProductUnit(
            id: 1,
            unitName: '1 Botol (1L)',
            conversionFactor: 1.0,
            sellPrice: 17000,
            isBaseUnit: true,
          ),
        ],
      );

      // Add 1 botol
      cart.addProduct(product, product.units.first);
      expect(cart.totalItemCount, 1);
      expect(cart.subtotal, 17000.0);

      // Add nominal 5000 (takaran ~0.294 liter)
      cart.addNominal(product, 5000, 5000 / 17000);
      expect(cart.items.length, 2);
      expect(cart.subtotal, 22000.0);
    });
  });
}
