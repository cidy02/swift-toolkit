//
//  Copyright 2026 Readium Foundation. All rights reserved.
//  Use of this source code is governed by the BSD-style license
//  available in the top-level LICENSE file of the project.
//

@testable import ReadiumNavigator
import ReadiumShared
import XCTest

/// `spreadViewDidLoad` adds every decoration again. A second `add` of one ID
/// left the group with two, and `update` then moved only the older.
class DecorationChangeTests: XCTestCase {
    func testAddReplacesADecorationWithTheSameID() throws {
        let decoration = Decoration(
            id: "tts-current",
            locator: Locator(href: try XCTUnwrap(AnyURL(string: "chapter.xhtml")), mediaType: .xhtml),
            style: .highlight()
        )
        let script = try XCTUnwrap(
            DecorationChange.add(decoration).javascript(styles: HTMLDecorationTemplate.defaultTemplates())
        )

        XCTAssertTrue(script.hasPrefix("group.update("), script)
    }
}
