public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderLock: Hashable, Sendable, JSON.Coded {
        public var folder: Box.FolderLock.Folder?
        public var id: String?
        public var type: String?
        public var createdBy: Box.FolderLock.CreatedBy?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lockedOperations: Box.FolderLock.LockedOperations?
        public var lockType: String?

        public init(
            folder: Box.FolderLock.Folder? = nil,
            id: String? = nil,
            type: String? = nil,
            createdBy: Box.FolderLock.CreatedBy? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lockedOperations: Box.FolderLock.LockedOperations? = nil,
            lockType: String? = nil
        ) {
            self.folder = folder
            self.id = id
            self.type = type
            self.createdBy = createdBy
            self.createdAt = createdAt
            self.lockedOperations = lockedOperations
            self.lockType = lockType
        }
    }
}

extension Box.FolderLock.Folder.TypeValue {
    public var description: String { rawValue }
}

extension Box.FolderLock.Folder {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case folder
    }
}

extension Box.FolderLock.CreatedBy.TypeValue {
    public var description: String { rawValue }
}

extension Box.FolderLock.CreatedBy {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension Box.FolderLock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Folder: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FolderLock.Folder.TypeValue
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

        private init(id: String, type: Box.FolderLock.Folder.TypeValue, etag: String?, sequenceId: String?, name: String?) {
            self.id = id
            self.type = type
            self.etag = etag
            self.sequenceId = sequenceId
            self.name = name
        }
    }
}

extension Box.FolderLock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedBy: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Box.FolderLock.CreatedBy.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .user
        }

        private init(id: String, type: Box.FolderLock.CreatedBy.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Box.FolderLock {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LockedOperations: Hashable, Sendable, JSON.Coded {
        public var move: Bool
        public var delete: Bool

        public init(move: Bool, delete: Bool) {
            self.move = move
            self.delete = delete
        }
    }
}
