public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZipDownloadStatus: Hashable, Sendable, JSON.Coded {
        public var totalFileCount: Int64?
        public var downloadedFileCount: Int64?
        public var skippedFileCount: Int64?
        public var skippedFolderCount: Int64?
        public var state: Box.ZipDownloadStatus.State?

        public init(totalFileCount: Int64? = nil, downloadedFileCount: Int64? = nil, skippedFileCount: Int64? = nil, skippedFolderCount: Int64? = nil, state: Box.ZipDownloadStatus.State? = nil) {
            self.totalFileCount = totalFileCount
            self.downloadedFileCount = downloadedFileCount
            self.skippedFileCount = skippedFileCount
            self.skippedFolderCount = skippedFolderCount
            self.state = state
        }
    }
}

extension Box.ZipDownloadStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "in_progress": .inProgress
            case "failed": .failed
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "in_progress"
        case .failed: "failed"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Box.ZipDownloadStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case failed
        case succeeded
        case other(String)
    }
}
