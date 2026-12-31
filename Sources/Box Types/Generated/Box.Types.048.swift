public import JSON
public import JSON_Macros

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionTerminationMessage: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Box {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAvatar: Hashable, Sendable, JSON.Coded {
        public var picUrls: Box.UserAvatar.PicUrls?

        public init(picUrls: Box.UserAvatar.PicUrls? = nil) {
            self.picUrls = picUrls
        }
    }
}

extension Box.UserAvatar {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PicUrls: Hashable, Sendable, JSON.Coded {
        public var small: String?
        public var large: String?
        public var preview: String?

        public init(small: String? = nil, large: String? = nil, preview: String? = nil) {
            self.small = small
            self.large = large
            self.preview = preview
        }
    }
}
