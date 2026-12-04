//
//  PostCell.swift
//  ios101-project6-tumblr
//

import UIKit

/// Custom table view cell that shows a post's photo next to its summary.
class PostCell: UITableViewCell {

    @IBOutlet weak var postImageView: UIImageView!
    @IBOutlet weak var summaryLabel: UILabel!

    override func awakeFromNib() {
        super.awakeFromNib()
        postImageView.contentMode = .scaleAspectFill
        postImageView.clipsToBounds = true
        postImageView.layer.cornerRadius = 10
        postImageView.backgroundColor = .secondarySystemBackground
    }

    override func prepareForReuse() {
        super.prepareForReuse()
        // Cells get recycled while scrolling, so clear the old photo
        // so it doesn't flash before the new one loads.
        postImageView.image = nil
    }
}
