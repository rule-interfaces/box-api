public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension BoxContracts2.ZipDownloads {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(zipDownloadId: String) async throws(Box.Failure) -> Box.ZipDownloadStatus
        }
    }
}

extension BoxContracts2.ZipDownloads.Status: HTTP.Interface {}

extension BoxContracts2.ZipDownloads.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "2.0/zip_downloads"
        \.zipDownloadId
        "status"
    }
}
