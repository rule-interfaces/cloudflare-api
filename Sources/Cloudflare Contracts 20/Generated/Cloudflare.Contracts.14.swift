public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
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

extension CloudflareContracts20.Accounts.Iam {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserGroups: UserGroups.Interface, Sendable {
        public protocol Interface {
            var members: CloudflareContracts20.Accounts.Iam.UserGroups.Members { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts20.Accounts.Iam.UserGroups.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts20.Accounts.Iam.UserGroups.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Create
            func get(accountId: String, userGroupId: String) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Get
            func replace(
                accountId: String,
                userGroupId: String,
                _ request: CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Replace
            func delete(accountId: String, userGroupId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Iam.UserGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "iam/user_groups"
        HTTP.Query.form(CloudflareContracts20.Accounts.Iam.UserGroups.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.UserGroups.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.UserGroups.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "iam/user_groups"
        HTTP.Body.json(CloudflareContracts20.Accounts.Iam.UserGroups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "iam/user_groups"
        \.userGroupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "iam/user_groups"
        \.userGroupId
        HTTP.Body.json(CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "iam/user_groups"
        \.userGroupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var name: String?
        @Named("fuzzyName")
        public var fuzzyName: String?
        public var page: Int64?
        public var perPage: Int64?
        public var direction: CloudflareContracts20.Accounts.Iam.UserGroups.Request.ListQuery.Direction?

        public init(
            id: String? = nil,
            name: String? = nil,
            fuzzyName: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            direction: CloudflareContracts20.Accounts.Iam.UserGroups.Request.ListQuery.Direction? = nil
        ) {
            self.id = id
            self.name = name
            self.fuzzyName = fuzzyName
            self.page = page
            self.perPage = perPage
            self.direction = direction
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var policies: [Cloudflare.IamUserGroupPolicyWriteBody]?

        public init(name: String, policies: [Cloudflare.IamUserGroupPolicyWriteBody]? = nil) {
            self.name = name
            self.policies = policies
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var policies: [CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies]?

        public init(name: String? = nil, policies: [CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies]? = nil) {
            self.name = name
            self.policies = policies
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups {
    public enum Reply {}
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.UserGroups.Reply.List.Success
        public var resultInfo: Cloudflare.IamResultInfo?
        public var result: [Cloudflare.IamUserGroup]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.IamResultInfo? = nil, result: [Cloudflare.IamUserGroup]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts20.Accounts.Iam.UserGroups.Reply.List.Success,
            resultInfo: Cloudflare.IamResultInfo?,
            result: [Cloudflare.IamUserGroup]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Create.Success
        public var result: Cloudflare.IamUserGroup?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamUserGroup? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Create.Success, result: Cloudflare.IamUserGroup?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Get.Success
        public var result: Cloudflare.IamUserGroup?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamUserGroup? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Get.Success, result: Cloudflare.IamUserGroup?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Replace.Success
        public var result: Cloudflare.IamUserGroup?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamUserGroup? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Replace.Success, result: Cloudflare.IamUserGroup?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Reply.List.Success {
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

extension CloudflareContracts20.Accounts.Iam.UserGroups.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Create.Success {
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

extension CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Get.Success {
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

extension CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionGroups: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceGroups: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Policies: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var access: CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies.Access
        public var permissionGroups: [CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies.PermissionGroups]
        public var resourceGroups: [CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies.ResourceGroups]

        public init(
            id: String,
            access: CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies.Access,
            permissionGroups: [CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies.PermissionGroups],
            resourceGroups: [CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies.ResourceGroups]
        ) {
            self.id = id
            self.access = access
            self.permissionGroups = permissionGroups
            self.resourceGroups = resourceGroups
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Replace.Success {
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

extension CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
