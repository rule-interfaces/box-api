public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SharedLinkOtpWritableOpen: Hashable, Sendable, JSON.Coded {
        public let mode: Box.SharedLinkOtpWritableOpen.Mode

        public init() {
            self.mode = .open
        }

        private init(mode: Box.SharedLinkOtpWritableOpen.Mode) {
            self.mode = mode
        }
    }
}

extension Box.SharedLinkOtpWritableOpen.Mode {
    public var description: String { rawValue }
}

extension Box.SharedLinkOtpWritableOpen {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case open
    }
}
