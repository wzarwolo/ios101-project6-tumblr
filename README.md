# Project 6 - *Tumblr Detail*

Submitted by: **Wannie Zarwolo**

**Tumblr Detail** builds on the Tumblr Feed app. It shows photo posts from the Humans of New York Tumblr blog in a scrolling list, and tapping any post pushes a detail screen with the full-size photo and the complete caption.

## Required Features

The following **required** functionality is completed:

- [x] User can tap a blog post in the feed to navigate to a Detail screen (push navigation in a navigation controller)
- [x] The Detail screen shows the post's photo and its full caption
- [x] The tapped post is passed to the Detail screen in `prepare(for:sender:)`

The following **optional** features are implemented:

- [x] Added polish and finishing touches to the UI

The following **additional** features are implemented:

- [x] Large "Blog Posts" title on the feed and a "Post Details" title on the detail screen
- [x] Caption HTML from the Tumblr API is converted to plain, readable text
- [x] Caption text view is read-only, so the keyboard never pops up when it's tapped
- [x] Pull to refresh the feed
- [x] Rounded photos, self-sizing rows and disclosure arrows on the feed
- [x] The tapped row is un-highlighted when returning from the detail screen

## Notes

- The segue is attached to the prototype cell, so `prepare(for:sender:)` receives the tapped cell as `sender`. `tableView.indexPath(for:)` turns that cell back into the right post.
- Tumblr captions come back as HTML (for example `<p>...</p>`). They're run through `trimHTMLTags()` before being shown, so the tags don't appear in the text.

## License

    Copyright 2026 Wannie Zarwolo

    Licensed under the Apache License, Version 2.0 (the "License");
    you may not use this file except in compliance with the License.
    You may obtain a copy of the License at

        http://www.apache.org/licenses/LICENSE-2.0

    Unless required by applicable law or agreed to in writing, software
    distributed under the License is distributed on an "AS IS" BASIS,
    WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
    See the License for the specific language governing permissions and
    limitations under the License.
