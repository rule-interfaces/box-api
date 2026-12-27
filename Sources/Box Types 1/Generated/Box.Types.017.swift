public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLinkOtpWritableNone: Hashable, Sendable, JSON.Coded {
        public let mode: Box.SharedLinkOtpWritableNone.Mode

        public init() {
            self.mode = .none
        }

        private init(mode: Box.SharedLinkOtpWritableNone.Mode) {
            self.mode = mode
        }
    }
}

extension Box.SharedLinkOtpWritableNone.Mode {
    public var description: String { rawValue }
}

extension Box.SharedLinkOtpWritableNone {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case none
    }
}
