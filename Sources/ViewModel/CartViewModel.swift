// CartViewModel.swift
import Foundation
import ShopBusinessBase

public class CartViewModel {

    public var items: [CartItem] { CartManager.shared.items }
    public var totalPrice: Double {
        CartManager.shared.items.filter { $0.isSelected }.reduce(0) { $0 + $1.product.price * Double($1.quantity) }
    }
    public var selectedCount: Int { CartManager.shared.items.filter { $0.isSelected }.count }

    public var onDataUpdated: (() -> Void)?

    public init() {
        NotificationCenter.default.addObserver(self, selector: #selector(cartChanged),
                                               name: .cartDidChange, object: nil)
    }

    @objc private func cartChanged() { onDataUpdated?() }

    public func removeItem(at index: Int) {
        CartManager.shared.removeItem(at: index)
    }

    public func updateQuantity(_ quantity: Int, at index: Int) {
        CartManager.shared.updateQuantity(quantity, at: index)
    }

    public func toggleSelect(at index: Int) {
        CartManager.shared.toggleSelect(at: index)
        onDataUpdated?()
    }

    public func checkout() {
        CartManager.shared.clear()
    }

    deinit { NotificationCenter.default.removeObserver(self) }
}
