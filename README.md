# Extension

A collection of practical Swift utilities and extensions designed to simplify everyday development, reduce boilerplate code, and improve code reusability.

## Features

### Filtering

- **Enumeration Filter** — Provides filtering support for enumerations through `EnumerationFilterElement`, including special options such as All, None, and Unknown.
- **Collection Filter** — Provides filtering support for collections, allowing special filter options to be combined with collection elements.
- **Coin** — Represents a binary choice with Yes and No cases, conforming to `EnumerationFilterElement` for use in enumeration filtering.

### Color

- **UIColor Extensions** — Extends SwiftUI `Color` with additional system colors and application background color utilities.

### Image

- **Image Initialization** — Creates a SwiftUI `Image` directly from image data, returning `nil` when the data cannot be decoded.

### Encoding & Decoding

- **JSON Utilities** — Provides convenient tools for JSON encoding and decoding.

### Localization

- **Currency Symbols** — Retrieves the currency symbol for a specified locale.

### Notifications

- **Notification Utilities** — Provides notification-related constants and utilities to simplify notification handling.

### Numeric Constants

- **Integer Constants** — Enables `Int`, `Float`, and `Double` to use predefined integer constants, such as `zero`, `one`, `two`, and `ten`.

### String Constants

- **String Constants** — Provides commonly used string constants to reduce duplication and avoid hardcoded strings.

### Concurrency

- **Task Debounce** — Provides debounce functionality for `Task`, helping prevent unnecessary repeated task execution.

### URL Utilities

- **Relative Path** — Retrieves the relative path of the current URL against a specified base URL.
- **Append Path** — Appends the current URL's path to a specified base URL.

### Content Identification

- **Content Identifier** — Generates a content identifier from the provided data.


## Swift Package Manager
Add this package to your `Package.swift`:

dependencies: [
    .package(url: "https://github.com/NullTar/Extension.git")
]

Or add it in Xcode:
`File > Add Package Dependencies`
Paste repo url: `https://github.com/NullTar/Extension.git`

## Usage

```swift
import Extension
```

Each utility can be used independently through its corresponding API.

### Filter

#### Enum Filter
```swift
