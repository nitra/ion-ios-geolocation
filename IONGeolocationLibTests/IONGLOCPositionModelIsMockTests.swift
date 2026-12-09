import IONGeolocationLib
import XCTest

final class IONGLOCPositionModelIsMockTests: XCTestCase {

    func test_isMock_softwareSimulation_returnsTrue() {
        XCTAssertTrue(
            IONGLOCPositionModel.isMock(
                isSimulatedBySoftware: true,
                isProducedByAccessory: false
            )
        )
    }

    func test_isMock_accessoryOnly_returnsFalse() {
        XCTAssertFalse(
            IONGLOCPositionModel.isMock(
                isSimulatedBySoftware: false,
                isProducedByAccessory: true
            )
        )
    }

    func test_isMock_neitherFlag_returnsFalse() {
        XCTAssertFalse(
            IONGLOCPositionModel.isMock(
                isSimulatedBySoftware: false,
                isProducedByAccessory: false
            )
        )
    }

    func test_isMock_bothFlags_returnsTrue() {
        // Software simulation wins even if accessory flag is also set.
        XCTAssertTrue(
            IONGLOCPositionModel.isMock(
                isSimulatedBySoftware: true,
                isProducedByAccessory: true
            )
        )
    }
}
