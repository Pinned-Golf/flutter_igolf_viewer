import Flutter
import UIKit

#if targetEnvironment(simulator) && arch(arm64)
/// IGolfViewer3D has no real arm64 simulator build, so there the platform view
/// is an empty view: the app draws the course with its Dart viewer there.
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
