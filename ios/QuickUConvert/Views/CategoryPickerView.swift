import SwiftUI

/// Category selector. Ported from `CategorySelect`/`CategoryMenu` in
/// MainActivity.kt — uses a native SwiftUI `Menu` instead of a hand-rolled
/// popup with manual shadow/position math (see the plan's simplification
/// notes); `categories` is whatever list the caller wants shown (all
/// categories on the main screen, or every category in Settings).
struct CategoryPickerView: View {
    let categories: [Category]
    let current: Category
    let onChange: (Category) -> Void

    @Environment(\.appColors) private var colors

    var body: some View {
        Menu {
            ForEach(categories) { category in
                Button {
                    onChange(category)
                } label: {
                    if category == current {
                        Label(category.displayName, systemImage: "checkmark")
                    } else {
                        Text(category.displayName)
                    }
                }
            }
        } label: {
            HStack {
                Text(current.displayName)
                    .font(.title2.weight(.semibold))
                    .foregroundStyle(colors.onSecondaryContainer)
                Spacer()
                Image(systemName: "chevron.down")
                    .foregroundStyle(colors.onSecondaryContainer)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .frame(maxWidth: .infinity)
            .background(colors.secondaryContainer)
            .clipShape(RoundedRectangle(cornerRadius: boxyCornerRadius))
        }
        .buttonStyle(.plain)
    }
}
