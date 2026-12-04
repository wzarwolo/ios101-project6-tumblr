//
//  DetailViewController.swift
//  ios101-project6-tumblr
//

import UIKit
import NukeExtensions

/// Shows one blog post: its full-width photo and the complete caption.
class DetailViewController: UIViewController {

    @IBOutlet weak var postImageView: UIImageView!
    @IBOutlet weak var captionTextView: UITextView!

    /// Set by ViewController in prepare(for:sender:) before this screen appears.
    var post: Post!

    override func viewDidLoad() {
        super.viewDidLoad()

        // Read-only caption: no keyboard pops up when the text is tapped.
        captionTextView.isEditable = false
        captionTextView.textContainerInset = UIEdgeInsets(top: 16, left: 12, bottom: 24, right: 12)
        captionTextView.font = .preferredFont(forTextStyle: .body)
        captionTextView.adjustsFontForContentSizeCategory = true

        postImageView.contentMode = .scaleAspectFill
        postImageView.clipsToBounds = true
        postImageView.backgroundColor = .secondarySystemBackground

        // The caption comes back from Tumblr as HTML, so strip the tags.
        captionTextView.text = post.caption.trimHTMLTags() ?? post.summary

        if let photo = post.photos.first {
            NukeExtensions.loadImage(with: photo.originalSize.url, into: postImageView)
        }
    }
}
