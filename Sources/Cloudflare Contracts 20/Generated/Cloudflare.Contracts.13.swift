public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_3
public import Cloudflare_Types_7
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts20.Accounts.Iam.UserGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Members: Members.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                userGroupId: String,
                _ query: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.List
            func create(
                accountId: String,
                userGroupId: String,
                _ request: [Cloudflare.AccountUserGroupMembersUpdateRequest]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Create
            func replace(
                accountId: String,
                userGroupId: String,
                _ request: [Cloudflare.AccountUserGroupMembersUpdateRequest]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Replace
            func get(accountId: String, userGroupId: String, memberId: String) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Get
            func delete(accountId: String, userGroupId: String, memberId: String) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Delete
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "iam/user_groups"
        \.userGroupId
        "members"
        HTTP.Query.form(CloudflareContracts20.Accounts.Iam.UserGroups.Members.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "iam/user_groups"
        \.userGroupId
        "members"
        HTTP.Body.json([Cloudflare.AccountUserGroupMembersUpdateRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "iam/user_groups"
        \.userGroupId
        "members"
        HTTP.Body.json([Cloudflare.AccountUserGroupMembersUpdateRequest].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "iam/user_groups"
        \.userGroupId
        "members"
        \.memberId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "iam/user_groups"
        \.userGroupId
        "members"
        \.memberId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        @Named("fuzzyEmail")
        public var fuzzyEmail: String?
        public var direction: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Request.ListQuery.Direction?

        public init(page: Int64? = nil, perPage: Int64? = nil, fuzzyEmail: String? = nil, direction: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Request.ListQuery.Direction? = nil) {
            self.page = page
            self.perPage = perPage
            self.fuzzyEmail = fuzzyEmail
            self.direction = direction
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members {
    public enum Reply {}
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.List.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamUserGroupMember]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamUserGroupMember]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.List.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamUserGroupMember]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Create.Success
        public var result: [Cloudflare.IamUserGroupMember]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.IamUserGroupMember]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Create.Success,
            result: [Cloudflare.IamUserGroupMember]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Replace.Success
        public var result: [Cloudflare.IamUserGroupMember]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.IamUserGroupMember]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Replace.Success,
            result: [Cloudflare.IamUserGroupMember]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Get.Success
        public var result: Cloudflare.IamUserGroupMemberDetailed?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamUserGroupMemberDetailed? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Get.Success,
            result: Cloudflare.IamUserGroupMemberDetailed?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Delete.Success
        public var result: Cloudflare.IamUserGroupMember?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamUserGroupMember? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Delete.Success,
            result: Cloudflare.IamUserGroupMember?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.List.Success {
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

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Create.Success {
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

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Replace.Success {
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

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Get.Success {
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

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Delete.Success {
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

extension CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
