// CartViewController.swift - 购物车页
import UIKit
import ShopBase
import ShopBusinessBase

public class CartViewController: BaseViewController {

    private let viewModel = CartViewModel()
    private let tableView = UITableView(frame: .zero, style: .insetGrouped)

    private let bottomBar: UIView = {
        let v = UIView()
        v.backgroundColor = .systemBackground
        return v
    }()

    private let totalLabel: UILabel = {
        let l = UILabel()
        l.font = .boldSystemFont(ofSize: 16)
        return l
    }()

    private let checkoutButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("去结算", for: .normal)
        b.backgroundColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1)
        b.setTitleColor(.white, for: .normal)
        b.titleLabel?.font = .boldSystemFont(ofSize: 16)
        b.layer.cornerRadius = 22
        return b
    }()

    private let emptyView: UIView = {
        let v = UIView()
        let iv = UIImageView(image: UIImage(systemName: "cart"))
        iv.tintColor = .lightGray
        iv.contentMode = .scaleAspectFit
        let l = UILabel()
        l.text = "购物车空空如也"
        l.textColor = .gray
        l.font = .systemFont(ofSize: 16)
        [iv, l].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            v.addSubview($0)
        }
        NSLayoutConstraint.activate([
            iv.centerXAnchor.constraint(equalTo: v.centerXAnchor),
            iv.centerYAnchor.constraint(equalTo: v.centerYAnchor, constant: -20),
            iv.widthAnchor.constraint(equalToConstant: 80),
            iv.heightAnchor.constraint(equalToConstant: 80),
            l.topAnchor.constraint(equalTo: iv.bottomAnchor, constant: 12),
            l.centerXAnchor.constraint(equalTo: v.centerXAnchor)
        ])
        return v
    }()

    override public func setupUI() {
        title = "购物车"
        tableView.register(CartItemCell.self, forCellReuseIdentifier: CartItemCell.reuseID)
        tableView.dataSource = self
        tableView.delegate = self
        tableView.rowHeight = 100

        [tableView, emptyView, bottomBar].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview($0)
        }
        [totalLabel, checkoutButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            bottomBar.addSubview($0)
        }

        NSLayoutConstraint.activate([
            tableView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: bottomBar.topAnchor),

            emptyView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor),
            emptyView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            emptyView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            emptyView.bottomAnchor.constraint(equalTo: bottomBar.topAnchor),

            bottomBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            bottomBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            bottomBar.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor),
            bottomBar.heightAnchor.constraint(equalToConstant: 64),

            totalLabel.leadingAnchor.constraint(equalTo: bottomBar.leadingAnchor, constant: 16),
            totalLabel.centerYAnchor.constraint(equalTo: bottomBar.centerYAnchor),

            checkoutButton.trailingAnchor.constraint(equalTo: bottomBar.trailingAnchor, constant: -16),
            checkoutButton.centerYAnchor.constraint(equalTo: bottomBar.centerYAnchor),
            checkoutButton.widthAnchor.constraint(equalToConstant: 120),
            checkoutButton.heightAnchor.constraint(equalToConstant: 44)
        ])

        checkoutButton.addTarget(self, action: #selector(onCheckout), for: .touchUpInside)
    }

    override public func bindViewModel() {
        viewModel.onDataUpdated = { [weak self] in
            self?.refreshUI()
        }
        refreshUI()
    }

    private func refreshUI() {
        tableView.reloadData()
        let isEmpty = viewModel.items.isEmpty
        emptyView.isHidden = !isEmpty
        tableView.isHidden = isEmpty
        totalLabel.text = "合计：¥\(String(format: "%.2f", viewModel.totalPrice))"
        checkoutButton.isEnabled = viewModel.selectedCount > 0
        checkoutButton.alpha = viewModel.selectedCount > 0 ? 1.0 : 0.5
    }

    @objc private func onCheckout() {
        requireLogin {
            let alert = UIAlertController(title: "确认结算",
                                          message: "共\(self.viewModel.selectedCount)件商品，合计¥\(String(format: "%.2f", self.viewModel.totalPrice))",
                                          preferredStyle: .alert)
            alert.addAction(UIAlertAction(title: "取消", style: .cancel))
            alert.addAction(UIAlertAction(title: "确认下单", style: .default) { [weak self] _ in
                self?.viewModel.checkout()
                self?.showToast("下单成功")
            })
            self.present(alert, animated: true)
        }
    }
}

extension CartViewController: UITableViewDataSource, UITableViewDelegate {
    public func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        viewModel.items.count
    }

    public func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: CartItemCell.reuseID, for: indexPath) as! CartItemCell
        let item = viewModel.items[indexPath.row]
        cell.configure(with: item)
        cell.onQuantityChange = { [weak self] qty in
            self?.viewModel.updateQuantity(qty, at: indexPath.row)
        }
        cell.onToggleSelect = { [weak self] in
            self?.viewModel.toggleSelect(at: indexPath.row)
        }
        return cell
    }

    public func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        let delete = UIContextualAction(style: .destructive, title: "删除") { [weak self] _, _, completion in
            self?.viewModel.removeItem(at: indexPath.row)
            completion(true)
        }
        return UISwipeActionsConfiguration(actions: [delete])
    }
}
