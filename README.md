# Postmarked

I keep the postcards I like in a small pile on my desk. I wanted to try the same thing with a collection view.

<img src="Docs/Postmarked.png" width="285" alt="Six illustrated postcards in a two-column grid">

Tap Lisbon and Skye, then switch to **Saved**. Tap Skye again and it drops out of the grid. Lisbon should still be there when you reopen the app.

The part I liked most was [drawing the scenery](App/Landscape.swift). The boat in Lisbon is just a triangle and a short line. Each cell gets its place name and scene from [six little records](App/Postcards.json).

I tried a thought experiment with the favorites. What if I move Lisbon to the bottom of the file? Saving the first cell's position would give me Kyoto instead. [Album](App/Album.swift) keeps a few IDs in UserDefaults, and one of the tests reads them back with the entire deck reversed.

There’s no server or photo library. To add a new city, give it a unique ID and pick one of the six scenes.

## Run it

Open [Postmarked.xcodeproj](Postmarked.xcodeproj) and select an iPhone simulator. Press ⌘R to run or ⌘U to run the tests. No external packages.

The October 2021 target is Xcode 13.0, Swift 5.5, iOS 15 SDK and iOS 14 or later. I ran the tests and took the screenshot with Xcode 26.3 on an iPhone 15 Pro simulator running iOS 18.6.

Reconstructed exercise. Author dates follow the study plan. Committer dates record the rebuild.
