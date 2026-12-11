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
The `Filter` is designed to work with `FilterOption` at the View level, allowing you to filter data without modifying the original data or introducing complex data transformations. It also provides a reusable and generic approach to filtering.

`FilterOption` defines the following properties:

- `id`: A unique identifier.
- `icon`: An SF Symbols icon name.
- `displayed`: The text displayed in the View.

It also provides a custom initializer for convenient configuration.

The following implementation is entirely optional. Swift's flexibility allows you to handle your data in various ways. The approach below is simply an example. You can start by defining a display protocol in your own project, such as:
``` swift
/// Defines a protocol for providing display text to enumerations
/// conforming to EnumerationFilterElement
protocol HasText {
    /// The text representation of the enumeration case.
    var text: Text { get }
}
```

You can use the custom `HasText` protocol to extend `EnumerationFilter` with convenient access to display text.

```swift
/// Extends EnumerationFilter to provide convenient access to display text in views
///
/// For available properties, see FilterOption
extension EnumerationFilter: HasText where Element: HasText {
    var text: Text {
        switch self {
        case .special(let option):
            option.displayed ?? .init(String.empty)

        // Access the text of the original enumeration element
        case .consuming(let element):
            element.text
        }
    }
}

extension EnumerationFilter: HasIcon where Element: HasIcon
```

#### Enum Filter

Customize an enumeration
Using `0` || `.zero` as a `rawValue` is not recommended, since the default initializer of `FilterOption` already uses `0` as its identifier

```swift
/// Assume a product supports the following delivery methods
/// The raw integer values are stored in SQLite
enum DeliveryWays: Int {
    /// Standard delivery
    case standardDelivery = 1

    /// Next-day delivery
    case nextDayDelivery = 2

    /// Same-day delivery
    case sameDayDelivery = 3

    /// Scheduled delivery
    case scheduledDelivery = 4

    /// In-store pickup
    case storePickup = 5

    /// Parcel locker delivery
    case lockerDelivery = 6
}
```

```swift
/// Conforms to Codable for SwiftData persistence and JSON encoding/decoding
extension DeliveryWays: Codable {}
```

It is crucial to ensure that your enumeration can be processed by Filter
```swift
/// Conforms to EnumerationFilterElement for use in enumeration filters
extension DeliveryWays: EnumerationFilterElement {}
```

This step is not necessary. Remember the previous `HasText` protocol? Here you can make the enumeration conform to `HasText`
```swift
/// Makes DeliveryWays conform to HasText
extension DeliveryWays: HasText {
    var text: Text {
        switch self {
        case .standardDelivery: .init("Standard Delivery")
        case .nextDayDelivery:.init("Next Day Delivery")
        case .sameDayDelivery:.init("Same Day Delivery")
        case .scheduledDelivery:.init("Scheduled Delivery")
        case .storePickup:.init("Store Pickup")
        case .lockerDelivery:.init("Locker Delivery")
        }
    }
}
```

For enumerations conforming to EnumerationFilterElement, the associated Filter type is used internally.

The .consuming case is not suitable for this example. You can use Swift's built-in CaseIterable to access all available enumeration cases instead.

Use .special to handle custom filter options and define a default selection. The default visible option is FilterOption.

```swift
import Extension
import SwiftUI

struct EnumerationFilterView: View {
    /// quick access
    typealias Filter = DeliveryWays.Filter

    /// Holds the all filter selection
    @State private var withAllfilter: Filter = .special(.all)
    /// Holds a custom filter selection
    @State private var specialFilter: Filter = .special(defaultOption)

    /// Defines a default customize filter option
    private static let defaultOption: FilterOption = .init(
        100,
        displayed: .init("Filter condition one")
    )
    /// Defines custom filter options
    private let specialFilterOptions: [FilterOption] = [
        defaultOption, .init(101, displayed: .init("Filter condition two"))
    ]

    var body: some View {
        NavigationView {
            List {
                Picker("With All Filter", selection: $withAllfilter) {
                    // 默认选项可查看 EnumerationFilter
                    ForEach(Filter.allCasesWithAll) {
                        $0.text.tag($0)
                    }
                }
                // Customize
                Picker("Customize Filter", selection: $specialFilter) {
                    ForEach(Filter.allCases(specialFilterOptions)) {
                        $0.text.tag($0)
                    }
                }
            }
        }
    }
}
```
<div align="center">
  <img src="Assets/AllEnumerationFilter.jpeg" width="48%">
  <img src="Assets/CutomizeEnumerationFilter.jpeg" width="48%">
</div>


#### Collection Filter

```swift
/// Define a structure for storing commodity information
struct Goods: Identifiable {
    let id: UUID
    let name: String
    let deliveryWays: DeliveryWays
    // ...

    init(id: UUID = .init(), name: String, deliveryWays: DeliveryWays = .standardDelivery) {
        self.id = id
        self.name = name
        self.deliveryWays = deliveryWays
    }
}
```

```swift
/// Make the Goods conform to HasFilter
/// Define an internal Filter for quick access
extension Goods: HasFilter {
    typealias Filter = CollectionFilter<Self>
}
```

```swift
/// Define preview data
extension Goods {
    static let preview: [Self] = [
        .init(name: "iPhone 17 Pro", deliveryWays: .standardDelivery),
        .init(name: "MacBook Pro", deliveryWays: .nextDayDelivery),
        .init(name: "iPad Air", deliveryWays: .sameDayDelivery),
        .init(name: "Apple Watch", deliveryWays: .scheduledDelivery),
        .init(name: "AirPods Pro", deliveryWays: .storePickup),
        .init(name: "Magic Mouse", deliveryWays: .lockerDelivery),
        .init(name: "Magic Keyboard", deliveryWays: .standardDelivery),
        .init(name: "Studio Display", deliveryWays: .nextDayDelivery),
        .init(name: "HomePod mini", deliveryWays: .storePickup),
        .init(name: "Apple TV 4K", deliveryWays: .scheduledDelivery)
    ]
}

/// The display content can be defined in the way of an enum filter
extension Goods: HasText {
    var text: Text {
        Text(self.name)
    }
}

extension CollectionFilter: HasText where Element: HasText {
    var text: Text {
        switch self {
        case .special(let option): option.displayed ?? .init(String.empty)
        case .element(let element): element.text
        }
    }
}
```
```swift
import Extension
import SwiftUI

struct CollectionFilterView: View {
    /// Default values can be customized
    @State private var goodsfilter: Goods.Filter = .special(.none)

    var body: some View {
        NavigationView {
            List {
                Section {
                    // use [Goods].allCases(specials: [FilterOption]) support customize filterOption
                    Picker("Goods Filter", selection: $goodsfilter) {
                        ForEach(Goods.preview.allCasesWithNone) {
                            $0.text.tag($0)
                        }
                    }
                }
            }
        }
    }
}

```
![CollectionFilter](Assets/CollectionFilter.jpeg)
