public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ShieldInformationBarrierReportDetails: Hashable, Sendable, JSON.Coded {
        public var details: Box.ShieldInformationBarrierReportDetails.Details?

        public init(details: Box.ShieldInformationBarrierReportDetails.Details? = nil) {
            self.details = details
        }
    }
}

extension Box.ShieldInformationBarrierReportDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var folderId: String?

        public init(folderId: String? = nil) {
            self.folderId = folderId
        }
    }
}
