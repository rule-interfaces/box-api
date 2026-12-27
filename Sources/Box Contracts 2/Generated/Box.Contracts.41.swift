public import Box_Types
public import Box_Types_1
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension BoxContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ZipDownloads: ZipDownloads.Interface, Sendable {
        public protocol Interface {
            var content: BoxContracts2.ZipDownloads.Content { get }
            var status: BoxContracts2.ZipDownloads.Status { get }
            func create(_ request: BoxContracts2.ZipDownloads.Request.Create) async throws(Box.Failure) -> Box.ZipDownload
        }
    }
}

extension BoxContracts2.ZipDownloads: HTTP.Interface {}

extension BoxContracts2.ZipDownloads.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "2.0/zip_downloads"
        HTTP.Body.json(BoxContracts2.ZipDownloads.Request.Create.self)
    }
}

extension BoxContracts2.ZipDownloads {
    public enum Request {}
}

extension BoxContracts2.ZipDownloads.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [BoxContracts2.ZipDownloads.Request.Create.Items]
        public var downloadFileName: String?

        public init(items: [BoxContracts2.ZipDownloads.Request.Create.Items], downloadFileName: String? = nil) {
            self.items = items
            self.downloadFileName = downloadFileName
        }
    }
}

extension BoxContracts2.ZipDownloads.Request.Create.Items.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "file": .file
            case "folder": .folder
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .file: "file"
        case .folder: "folder"
        case .other(let value): value
        }
    }
}

extension BoxContracts2.ZipDownloads.Request.Create.Items {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case folder
        case other(String)
    }
}

extension BoxContracts2.ZipDownloads.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var type: BoxContracts2.ZipDownloads.Request.Create.Items.TypeValue
        public var id: String

        public init(type: BoxContracts2.ZipDownloads.Request.Create.Items.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}
