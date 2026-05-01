// ShopCartRouteRegistrar.swift - ShopCart 路由自注册
import ShopRouter

public final class ShopCartRouteRegistrar: NSObject, MTRouteRegistrable {
    override public class func initialize() {
        super.initialize()
        guard self === ShopCartRouteRegistrar.self else { return }
        registerRoutes()
    }

    public static func registerRoutes() {
        MTRouter.shared.register(RouterPath.Cart.main) { _ in CartViewController() }
    }
}
