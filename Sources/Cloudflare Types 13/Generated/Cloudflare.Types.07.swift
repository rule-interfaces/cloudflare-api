public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsItemsListResponseCollection: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.ListsItem]
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ListsItemsListResponseCollection.Success
        public var resultInfo: Cloudflare.ListsItemsListResponseCollection.ResultInfo?

        public init(result: [Cloudflare.ListsItem], errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], resultInfo: Cloudflare.ListsItemsListResponseCollection.ResultInfo? = nil) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            result: [Cloudflare.ListsItem],
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.ListsItemsListResponseCollection.Success,
            resultInfo: Cloudflare.ListsItemsListResponseCollection.ResultInfo?
        ) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.ListsItemsListResponseCollection.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Cloudflare.ListsItemsListResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var cursors: Cloudflare.ListsCursors?

        public init(cursors: Cloudflare.ListsCursors? = nil) {
            self.cursors = cursors
        }
    }
}

extension Cloudflare.ListsItemsListResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListsItemResponseSingle: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.ListsItem
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.ListsItemResponseSingle.Success

        public init(result: Cloudflare.ListsItem, errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage]) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(result: Cloudflare.ListsItem, errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.ListsItemResponseSingle.Success) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.ListsItemResponseSingle.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension Cloudflare.ListsItemResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
