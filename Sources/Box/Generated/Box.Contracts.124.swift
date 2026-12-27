import Box_Contracts_1
public import Box_Types
public import Box_Types_1
public import Byte
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import HTTP_Router_Reply

extension Box.Path.User {
    public struct Avatar: Sendable {
        package let contract: BoxContracts.API
        package let userId: String
    }
}

extension Box.Path.User {
    public var avatar: Box.Path.User.Avatar { .init(contract: contract, userId: userId) }
}

extension Box.Path.User.Avatar {
    public func get() async throws(Box.Failure) -> [Byte] { try await self.contract.users.avatar.get(userId: self.userId) }

    public func create(pic: HTTP.Body.Multipart.File) async throws(Box.Failure) -> Box.UserAvatar {
        try await self.contract.users.avatar.create(userId: self.userId, BoxContracts1.Users.Avatar.Request.Create(pic: pic)).body
    }

    public func delete() async throws(Box.Failure) { try await self.contract.users.avatar.delete(userId: self.userId) }

    public func createReply(pic: HTTP.Body.Multipart.File) async throws(Box.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Box.UserAvatar> {
        try await self.contract.users.avatar.create(userId: self.userId, BoxContracts1.Users.Avatar.Request.Create(pic: pic))
    }
}
