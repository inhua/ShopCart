// Target_Cart.swift - 购物车组件对外暴露的 Target-Action 入口
import UIKit
import ShopBase
import ShopBusinessBase

@objc(Target_Cart)
public class Target_Cart: NSObject {

    @objc public func action_badgeCount(_ params: [String: Any]?) -> NSNumber {
        return NSNumber(value: CartManager.shared.totalCount)
    }

    @objc public func action_addProduct(_ params: [String: Any]?) {
        guard let product = params?["product"] as? ProductModel else { return }
        CartManager.shared.addProduct(product)
    }

    @objc public func action_viewController(_ params: [String: Any]?) -> UIViewController {
        return CartViewController()
    }
}
