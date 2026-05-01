// CTMediator+Cart.swift - ShopCart 组件的 CTMediator 扩展（通过 Target-Action 调用，无直接业务依赖）
import UIKit
import ShopMediator
import ShopBase

public extension CTMediator {

    func cartBadgeCount() -> Int {
        return (performTarget("Cart", action: "badgeCount", params: nil) as? NSNumber)?.intValue ?? 0
    }

    func cartAddProduct(_ product: ProductModel) {
        performTarget("Cart", action: "addProduct", params: ["product": product])
    }

    func cartViewController() -> UIViewController? {
        return performTarget("Cart", action: "viewController", params: nil) as? UIViewController
    }
}
