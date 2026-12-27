public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignRequestPrefillTag: Hashable, Sendable, JSON.Coded {
        public var documentTagId: String?
        public var textValue: String?
        public var checkboxValue: Bool?
        public var dateValue: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>?

        public init(documentTagId: String? = nil, textValue: String? = nil, checkboxValue: Bool? = nil, dateValue: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil) {
            self.documentTagId = documentTagId
            self.textValue = textValue
            self.checkboxValue = checkboxValue
            self.dateValue = dateValue
        }
    }
}
