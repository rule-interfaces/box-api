public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FolderLock: Hashable, Sendable, JSON.Coded {
        public var folder: Box.FolderMini?
        public var id: String?
        public var type: String?
        public var createdBy: Box.UserBase?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lockedOperations: Box.FolderLock.LockedOperations?
        public var lockType: String?

        public init(
            folder: Box.FolderMini? = nil,
            id: String? = nil,
            type: String? = nil,
            createdBy: Box.UserBase? = nil,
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
