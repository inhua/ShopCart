// ShopCartRouteRegistrar.swift - ShopCart 路由注册
import ShopRouter

public final class ShopCartRouteRegistrar: NSObject, MTRouteRegistrable {
    public static func registerRoutes() {
        MTRouter.shared.register(RouterPath.Cart.main) { _ in CartViewController() }
    }
}
