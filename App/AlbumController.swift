import UIKit

final class AlbumController: UICollectionViewController, UICollectionViewDelegateFlowLayout {
    private var album = Album()
    private let filter = UISegmentedControl(items: ["All", "Saved"])
    private var cards: [Postcard] {
        album.cards(savedOnly: filter.selectedSegmentIndex == 1)
    }

    // MARK: - Initialization

    init() {
        let layout = UICollectionViewFlowLayout()
        layout.minimumInteritemSpacing = 14
        layout.minimumLineSpacing = 18
        layout.sectionInset = UIEdgeInsets(top: 16, left: 18, bottom: 20, right: 18)
        super.init(collectionViewLayout: layout)
    }

    @available(*, unavailable)
    required init?(coder _: NSCoder) {
        nil
    }

    // MARK: - Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Postmarked"
        collectionView.backgroundColor = .systemGroupedBackground
        collectionView.register(PostcardCell.self, forCellWithReuseIdentifier: PostcardCell.identifier)
        do {
            album = try Album(cards: Postcard.load())
            filter.selectedSegmentIndex = 0
            filter.addTarget(self, action: #selector(refresh), for: .valueChanged)
            navigationItem.titleView = filter
        } catch {
            let message = UILabel()
            message.textAlignment = .center
            message.text = "Couldn’t open the postcard album."
            collectionView.backgroundView = message
        }
    }

    // MARK: - Collection

    override func collectionView(_: UICollectionView, numberOfItemsInSection _: Int) -> Int {
        cards.count
    }

    override func collectionView(
        _ collectionView: UICollectionView,
        cellForItemAt indexPath: IndexPath
    ) -> UICollectionViewCell {
        let cell = collectionView.dequeueReusableCell(withReuseIdentifier: PostcardCell.identifier, for: indexPath)
        let card = cards[indexPath.item]
        (cell as? PostcardCell)?.show(card, saved: album.contains(card))
        return cell
    }

    override func collectionView(_: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        album.toggle(cards[indexPath.item])
        refresh()
    }

    @objc private func refresh() {
        collectionView.backgroundView = nil
        if cards.isEmpty {
            let message = UILabel()
            message.textAlignment = .center
            message.numberOfLines = 0
            message.textColor = .secondaryLabel
            message.text = "No saved postcards yet.\nTap a card in All to keep it here."
            collectionView.backgroundView = message
        }
        collectionView.reloadData()
    }

    func collectionView(
        _ collectionView: UICollectionView,
        layout _: UICollectionViewLayout,
        sizeForItemAt _: IndexPath
    ) -> CGSize {
        let width = collectionView.bounds.inset(by: collectionView.adjustedContentInset).width
        let columns: CGFloat = width > 600 ? 4 : 2
        let item = max(1, floor((width - 36 - (columns - 1) * 14) / columns))
        return CGSize(width: item, height: (item - 16) * 0.75 + 74)
    }

    override func viewWillTransition(to size: CGSize, with coordinator: UIViewControllerTransitionCoordinator) {
        super.viewWillTransition(to: size, with: coordinator)
        collectionViewLayout.invalidateLayout()
    }
}
