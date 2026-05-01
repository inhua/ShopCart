// CartItemCell.swift - 购物车商品行
import UIKit
import ShopBusinessBase

public class CartItemCell: UITableViewCell {
    public static let reuseID = "CartItemCell"

    public var onQuantityChange: ((Int) -> Void)?
    public var onToggleSelect: (() -> Void)?

    private var quantity = 1

    private let selectButton: UIButton = {
        let b = UIButton(type: .system)
        b.setImage(UIImage(systemName: "circle"), for: .normal)
        b.setImage(UIImage(systemName: "checkmark.circle.fill"), for: .selected)
        b.tintColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1)
        return b
    }()

    private let productImageView: UIView = {
        let v = UIView()
        v.backgroundColor = .systemGray5
        v.layer.cornerRadius = 8
        return v
    }()

    private let nameLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 14)
        l.numberOfLines = 2
        return l
    }()

    private let priceLabel: UILabel = {
        let l = UILabel()
        l.font = .boldSystemFont(ofSize: 16)
        l.textColor = UIColor(red: 1.0, green: 0.3, blue: 0.3, alpha: 1)
        return l
    }()

    private let minusButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("－", for: .normal)
        b.layer.borderWidth = 1
        b.layer.borderColor = UIColor.systemGray4.cgColor
        b.layer.cornerRadius = 4
        return b
    }()

    private let quantityLabel: UILabel = {
        let l = UILabel()
        l.font = .systemFont(ofSize: 14)
        l.textAlignment = .center
        return l
    }()

    private let plusButton: UIButton = {
        let b = UIButton(type: .system)
        b.setTitle("＋", for: .normal)
        b.layer.borderWidth = 1
        b.layer.borderColor = UIColor.systemGray4.cgColor
        b.layer.cornerRadius = 4
        return b
    }()

    override public init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        [selectButton, productImageView, nameLabel, priceLabel, minusButton, quantityLabel, plusButton].forEach {
            $0.translatesAutoresizingMaskIntoConstraints = false
            contentView.addSubview($0)
        }
        NSLayoutConstraint.activate([
            selectButton.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            selectButton.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            selectButton.widthAnchor.constraint(equalToConstant: 28),
            selectButton.heightAnchor.constraint(equalToConstant: 28),

            productImageView.leadingAnchor.constraint(equalTo: selectButton.trailingAnchor, constant: 8),
            productImageView.centerYAnchor.constraint(equalTo: contentView.centerYAnchor),
            productImageView.widthAnchor.constraint(equalToConstant: 72),
            productImageView.heightAnchor.constraint(equalToConstant: 72),

            nameLabel.topAnchor.constraint(equalTo: productImageView.topAnchor),
            nameLabel.leadingAnchor.constraint(equalTo: productImageView.trailingAnchor, constant: 10),
            nameLabel.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),

            priceLabel.bottomAnchor.constraint(equalTo: productImageView.bottomAnchor),
            priceLabel.leadingAnchor.constraint(equalTo: nameLabel.leadingAnchor),

            plusButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            plusButton.centerYAnchor.constraint(equalTo: priceLabel.centerYAnchor),
            plusButton.widthAnchor.constraint(equalToConstant: 28),
            plusButton.heightAnchor.constraint(equalToConstant: 28),

            quantityLabel.trailingAnchor.constraint(equalTo: plusButton.leadingAnchor, constant: -4),
            quantityLabel.centerYAnchor.constraint(equalTo: plusButton.centerYAnchor),
            quantityLabel.widthAnchor.constraint(equalToConstant: 32),

            minusButton.trailingAnchor.constraint(equalTo: quantityLabel.leadingAnchor, constant: -4),
            minusButton.centerYAnchor.constraint(equalTo: plusButton.centerYAnchor),
            minusButton.widthAnchor.constraint(equalToConstant: 28),
            minusButton.heightAnchor.constraint(equalToConstant: 28)
        ])

        selectButton.addTarget(self, action: #selector(toggleSelect), for: .touchUpInside)
        minusButton.addTarget(self, action: #selector(minus), for: .touchUpInside)
        plusButton.addTarget(self, action: #selector(plus), for: .touchUpInside)
    }

    required public init?(coder: NSCoder) { fatalError() }

    public func configure(with item: CartItem) {
        nameLabel.text = item.product.name
        priceLabel.text = "¥\(String(format: "%.2f", item.product.price))"
        quantity = item.quantity
        quantityLabel.text = "\(quantity)"
        selectButton.isSelected = item.isSelected
    }

    @objc private func toggleSelect() {
        selectButton.isSelected = !selectButton.isSelected
        onToggleSelect?()
    }

    @objc private func minus() {
        guard quantity > 1 else { return }
        quantity -= 1
        quantityLabel.text = "\(quantity)"
        onQuantityChange?(quantity)
    }

    @objc private func plus() {
        quantity += 1
        quantityLabel.text = "\(quantity)"
        onQuantityChange?(quantity)
    }
}
