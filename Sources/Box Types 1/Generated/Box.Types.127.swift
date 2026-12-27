public import Coder
public import Email
import Email_JSON
public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventSource: Hashable, Sendable, JSON.Coded {
        public var itemType: Box.EventSource.ItemType
        public var itemId: String
        public var itemName: String
        public var classification: Box.EventSource.Classification?
        public var parent: Box.EventSource.Parent?
        public var ownedBy: Box.EventSource.OwnedBy?

        public init(
            itemType: Box.EventSource.ItemType,
            itemId: String,
            itemName: String,
            classification: Box.EventSource.Classification? = nil,
            parent: Box.EventSource.Parent? = nil,
            ownedBy: Box.EventSource.OwnedBy? = nil
        ) {
            self.itemType = itemType
            self.itemId = itemId
            self.itemName = itemName
            self.classification = classification
            self.parent = parent
            self.ownedBy = ownedBy
        }
    }
}

extension Box.EventSource.ItemType {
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

extension Box.EventSource.Parent.TypeValue {
    public var description: String { rawValue }
}

extension Box.EventSource.Parent {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.EventSource.OwnedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.EventSource.OwnedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.EventSource {
    public enum ItemType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case file
        case folder
        case other(String)
    }
}

extension Box.EventSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Classification: Hashable, Sendable, JSON.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension Box.EventSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parent: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.EventSource.Parent.TypeValue
        public var etag: String?
        public var sequenceId: String?
        public var name: String?

        public init(id: String, etag: String? = nil, sequenceId: String? = nil, name: String? = nil) {
            self.id = id
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
            self.type = .folder
        }

        private init(id: String, type: Box.EventSource.Parent.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.EventSource {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.EventSource.OwnedBy.TypeValue
        public var name: String?
        public var login: Coder::Coder.Text<Email::Email.Address>?

        public init(id: String, name: String? = nil, login: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.id = id
            self.name = name
            self.login = login
            self.type = .user
        }

        private init(id: String, type: Box.EventSource.OwnedBy.TypeValue, name: String?, login: Coder::Coder.Text<Email::Email.Address>?) {
            self.id = id
            self.type = type
            self.name = name
            self.login = login
        }
    }
}
