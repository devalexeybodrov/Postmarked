import UIKit

final class PostcardCell: UICollectionViewCell {
    static let identifier = "Postcard"

    private let heart = UIImageView()
    private let picture = Landscape()
    private let city = UILabel()
    private let country = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        contentView.backgroundColor = .secondarySystemGroupedBackground
        contentView.layer.cornerRadius = 12
        picture.contentMode = .redraw
        picture.layer.cornerRadius = 6
        picture.clipsToBounds = true
        city.font = .systemFont(ofSize: 17, weight: .bold)
        city.adjustsFontSizeToFitWidth = true
        city.minimumScaleFactor = 0.7
        country.font = .systemFont(ofSize: 13, weight: .medium)
        country.textColor = .secondaryLabel
        heart.tintColor = .systemPink
        heart.contentMode = .scaleAspectFit
        for item in [picture, city, country, heart] {
            contentView.addSubview(item)
            item.translatesAutoresizingMaskIntoConstraints = false
        }
        NSLayoutConstraint.activate([
            picture.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 8),
            picture.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 8),
            picture.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -8),
            picture.heightAnchor.constraint(equalTo: picture.widthAnchor, multiplier: 0.75),
            city.topAnchor.constraint(equalTo: picture.bottomAnchor, constant: 9),
            city.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 12),
            city.trailingAnchor.constraint(equalTo: heart.leadingAnchor, constant: -4),
            heart.centerYAnchor.constraint(equalTo: city.bottomAnchor),
            heart.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -12),
            heart.widthAnchor.constraint(equalToConstant: 21),
            country.topAnchor.constraint(equalTo: city.bottomAnchor, constant: 2),
            country.leadingAnchor.constraint(equalTo: city.leadingAnchor)
        ])
        isAccessibilityElement = true
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        nil
    }

    func show(_ card: Postcard, saved: Bool) {
        heart.image = UIImage(systemName: saved ? "heart.fill" : "heart")
        accessibilityTraits = saved ? [.button, .selected] : .button
        accessibilityHint = saved ? "Remove from saved postcards" : "Save postcard"
        picture.scene = card.scene
        city.text = card.city
        country.text = card.country
        accessibilityLabel = card.city + ", " + card.country
    }
}
