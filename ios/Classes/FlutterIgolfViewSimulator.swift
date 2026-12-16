#if targetEnvironment(simulator)
import Flutter
import UIKit

/// The viewer channel on the simulator, where IGolfViewer3D is neither compiled
/// nor linked: every call fails with `unavailable_on_simulator`, so a host that
/// reaches for the iGolf viewer there gets a clear error rather than silence.
enum SimulatorCourseViewerChannel {
    static let name = "plugins.filledstacks.flutter_igolf_viewer/course_viewer_method"

    static func register(with messenger: FlutterBinaryMessenger) -> FlutterMethodChannel {
        let channel = FlutterMethodChannel(name: name, binaryMessenger: messenger)
        channel.setMethodCallHandler { call, result in
            result(FlutterError(
                code: "unavailable_on_simulator",
                message: "The iGolf viewer is not available on the iOS simulator (\(call.method)).",
                details: nil
            ))
        }
        return channel
    }
}

/// Stands in for the iGolf platform view on the simulator: an empty view.
class FlutterIgolfView: NSObject, FlutterPlatformView {
    private let placeholder: UIView

    init(
        frame: CGRect,
        viewIdentifier viewId: Int64,
        arguments args: Any?,
        binaryMessenger messenger: FlutterBinaryMessenger?,
        eventStreamHandler: CourseViewerEventStreamHandler
    ) {
        placeholder = UIView(frame: frame)
        super.init()
    }

    func view() -> UIView {
        placeholder
    }
}
#endif
