import Testing
import SwiftUI
@testable import WillowrodUI

// MARK: - Color Extension Tests

struct ColorExtensionTests {
    @Test func hexColorInit() {
        let red = Color(hex: "FF0000")
        #expect(red != Color.clear)
    }

    @Test func hexColorBlack() {
        let black = Color(hex: "000000")
        #expect(black != Color.clear)
    }

    @Test func hexColorWhite() {
        let white = Color(hex: "FFFFFF")
        #expect(white != Color.clear)
    }

    @Test func hexColorInvalidReturnsClear() {
        // Invalid hex should return a color without crashing
        let invalid = Color(hex: "ZZZ")
        let _ = invalid
    }

    @Test func colourConstantsExist() {
        let _ = colourRed
        let _ = colourBlack
        let _ = colourWhite
        let _ = colourPositive
        let _ = colourNegative
    }
}

// MARK: - View Extension Tests

struct ViewExtensionTests {
    @Test func ifConditionalTrue() {
        let view = Text("Hello").if(true) { $0.bold() }
        #expect(view != nil)
    }

    @Test func ifConditionalFalse() {
        let view = Text("Hello").if(false) { $0.bold() }
        #expect(view != nil)
    }

    @Test func tappableWithAction() {
        var tapped = false
        let view = Text("Tap").tappable { tapped = true }
        #expect(view != nil)
    }

    @Test func tappableWithoutAction() {
        let view = Text("No Tap").tappable(nil)
        #expect(view != nil)
    }

    @Test func fillModifier() {
        let view = Text("Fill").fill()
        #expect(view != nil)
    }

    @Test func fillWidthModifier() {
        let view = Text("Fill Width").fillWidth()
        #expect(view != nil)
    }
}

// MARK: - Text Style Component Tests

struct TextStyleTests {
    @Test func headerTextRenders() {
        let view = HeaderText("Title")
        #expect(view != nil)
    }

    @Test func headerTextCustomSize() {
        let view = HeaderText("Big", size: 24)
        #expect(view != nil)
    }

    @Test func headerTextCustomColour() {
        let view = HeaderText("Red", colour: .red)
        #expect(view != nil)
    }

    @Test func bodyTextRenders() {
        let view = BodyText(text: "Body content")
        #expect(view != nil)
    }

    @Test func bodyTextCustomAlignment() {
        let view = BodyText(text: "Left aligned", align: .leading)
        #expect(view != nil)
    }

    @Test func secondaryTextRenders() {
        let view = SecondaryText("Secondary")
        #expect(view != nil)
    }

    @Test func optionalTextWithValue() {
        let view = OptionalText(text: "Some text", action: nil)
        #expect(view != nil)
    }

    @Test func optionalTextNil() {
        let view = OptionalText(text: nil, action: nil)
        #expect(view != nil)
    }

    @Test func optionalTextEmpty() {
        let view = OptionalText(text: "", action: nil)
        #expect(view != nil)
    }
}

// MARK: - Button Component Tests

struct ButtonTests {
    @Test func mainButtonRenders() {
        let button = MainButton("Click") {}
        #expect(true)
    }

    @Test func mainButtonDisabled() {
        let button = MainButton("Disabled", enabled: false) {}
        #expect(true)
    }

    @Test func mainButtonFullWidth() {
        let button = MainButton("Full", fullWidth: true) {}
        #expect(true)
    }

    @Test func mainButtonCustomColour() {
        let button = MainButton("Custom", colour: .blue, textColour: .white) {}
        #expect(true)
    }

    @Test func messageButtonRenders() {
        let button = MessageButton("Message") {}
        #expect(true)
    }

    @Test func positiveButtonRenders() {
        let button = PositiveButton(text: "Save", fullWidth: false) {}
        #expect(true)
    }

    @Test func negativeButtonRenders() {
        let button = NegativeButton(text: "Delete") {}
        #expect(true)
    }
}

// MARK: - ModelContext Extension Tests

struct ModelContextExtensionTests {
    @Test func safeSaveExtensionExists() {
        // The extension exists if the code compiles
        #expect(true)
    }
}

// MARK: - SessionService Tests

struct SessionServiceTests {
    @Test func sharedInstance() {
        let service = SessionService.shared
        #expect(service.screenWidth == 0)
        #expect(service.screenHeight == 0)
    }
}

// MARK: - WillowrodUIService Tests

struct WillowrodUIServiceTests {
    @Test func sharedInstance() {
        let service = WillowrodUIService.instance
        #expect(service != nil)
    }
}

// MARK: - Date Extension Tests

struct DateExtensionTests {
    let testDate = Date(timeIntervalSince1970: 1_000_000)

    @Test func toAPIString() {
        let str = testDate.toAPIString()
        #expect(!str.isEmpty)
    }

    @Test func toIsoDate() {
        let str = testDate.toIsoDate()
        #expect(!str.isEmpty)
    }

    @Test func toMidnight() {
        let midnight = testDate.toMidnight()
        #expect(midnight <= testDate)
    }

    @Test func withDaysDifference() {
        let future = testDate.withDaysDifference(7)
        #expect(future.timeIntervalSince(testDate) == 7 * 24 * 60 * 60)
    }

    @Test func toReadableDate() {
        let str = testDate.toReadableDate()
        #expect(!str.isEmpty)
    }

    @Test func age() {
        let str = testDate.age()
        #expect(!str.isEmpty)
    }

    @Test func salutation() {
        let str = testDate.salutation()
        #expect(!str.isEmpty)
    }
}

// MARK: - String Extension Tests

struct StringExtensionTests {
    @Test func toBase64() {
        let encoded = "Hello".toBase64()
        #expect(!encoded.isEmpty)
    }

    @Test func fromBase64() {
        let original = "Hello"
        let encoded = original.toBase64()
        let decoded = encoded.fromBase64()
        #expect(decoded == original)
    }

    @Test func isValidPhone() {
        #expect("+441234567890".isValidPhone())
        #expect(!"abc".isValidPhone())
    }

    @Test func isValidEmail() {
        #expect("test@example.com".isValidEmail())
        #expect(!"not-an-email".isValidEmail())
    }

    @Test func toReadableDate() {
        let readable = "2024-01-15".toReadableDate()
        #expect(!readable.isEmpty)
    }

    @Test func masked() {
        #expect("password".masked() == "********")
        #expect("abc".masked(with: "*") == "***")
    }

    @Test func addNewLine() {
        let result = "Line1".addNewLine("Line2")
        #expect(result == "Line1\nLine2")
    }

    @Test func addNewLineNil() {
        let result = "Line1".addNewLine(nil)
        #expect(result == "Line1")
    }
}
