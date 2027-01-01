public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_7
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
    public struct PermissionGroups: PermissionGroups.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts20.Accounts.Iam.PermissionGroups.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionPermissionGroupsResponse
            func get(accountId: String, permissionGroupId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamSinglePermissionGroupsResponse
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.PermissionGroups: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Iam.PermissionGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "iam/permission_groups"
        HTTP.Query.form(CloudflareContracts20.Accounts.Iam.PermissionGroups.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamCollectionPermissionGroupsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamCollectionPermissionGroupsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.PermissionGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "iam/permission_groups"
        \.permissionGroupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSinglePermissionGroupsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSinglePermissionGroupsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.PermissionGroups {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Iam.PermissionGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var name: String?
        public var label: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(id: String? = nil, name: String? = nil, label: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.id = id
            self.name = name
            self.label = label
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts20.Accounts.Iam {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ResourceGroups: ResourceGroups.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts20.Accounts.Iam.ResourceGroups.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts20.Accounts.Iam.ResourceGroups.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Create
            func get(accountId: String, resourceGroupId: String) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Get
            func replace(
                accountId: String,
                resourceGroupId: String,
                _ request: CloudflareContracts20.Accounts.Iam.ResourceGroups.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Replace
            func delete(accountId: String, resourceGroupId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups: HTTP.Interface {}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "iam/resource_groups"
        HTTP.Query.form(CloudflareContracts20.Accounts.Iam.ResourceGroups.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "iam/resource_groups"
        HTTP.Body.json(CloudflareContracts20.Accounts.Iam.ResourceGroups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "iam/resource_groups"
        \.resourceGroupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "iam/resource_groups"
        \.resourceGroupId
        HTTP.Body.json(CloudflareContracts20.Accounts.Iam.ResourceGroups.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "iam/resource_groups"
        \.resourceGroupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups {
    public enum Request {}
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var scope: Cloudflare.IamCreateScope

        public init(name: String, scope: Cloudflare.IamCreateScope) {
            self.name = name
            self.scope = scope
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var scope: Cloudflare.IamCreateScope?

        public init(name: String? = nil, scope: Cloudflare.IamCreateScope? = nil) {
            self.name = name
            self.scope = scope
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups {
    public enum Reply {}
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.List.Success
        public var result: [Cloudflare.IamResourceGroup]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.IamResourceGroup]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.List.Success,
            result: [Cloudflare.IamResourceGroup]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Create.Success
        public var result: Cloudflare.IamResourceGroup?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamResourceGroup? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Create.Success,
            result: Cloudflare.IamResourceGroup?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Get.Success
        public var result: Cloudflare.IamResourceGroup?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamResourceGroup? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Get.Success, result: Cloudflare.IamResourceGroup?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Replace.Success
        public var result: Cloudflare.IamResourceGroup?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.IamResourceGroup? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Replace.Success,
            result: Cloudflare.IamResourceGroup?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.List.Success {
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

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Create.Success {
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

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Get.Success {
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

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Replace.Success {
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

extension CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
