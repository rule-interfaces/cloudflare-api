public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
import JSON

extension CloudflareContracts24.Accounts.One.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthMethods: AuthMethods.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                applicationId: String,
                _ query: CloudflareContracts24.Accounts.One.Applications.AuthMethods.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.OnePaginatedAuthMethodDetailList
        }
    }
}

extension CloudflareContracts24.Accounts.One.Applications.AuthMethods: HTTP.Interface {}

extension CloudflareContracts24.Accounts.One.Applications.AuthMethods.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "one/applications"
        \.applicationId
        "auth-methods"
        HTTP.Query.form(CloudflareContracts24.Accounts.One.Applications.AuthMethods.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OnePaginatedAuthMethodDetailList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OnePaginatedAuthMethodDetailList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.Applications.AuthMethods {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.One.Applications.AuthMethods.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: CloudflareContracts24.Accounts.One.Applications.AuthMethods.Request.ListQuery.Environment?
        public var page: Int64?
        public var pageSize: Int64?

        public init(environment: CloudflareContracts24.Accounts.One.Applications.AuthMethods.Request.ListQuery.Environment? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.environment = environment
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension CloudflareContracts24.Accounts.One.Applications.AuthMethods.Request.ListQuery.Environment {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.One.Applications.AuthMethods.Request.ListQuery {
    public enum Environment: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fedramp
        case standard
    }
}

extension CloudflareContracts24.Accounts.One.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SetupFlows: SetupFlows.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                applicationId: String,
                _ query: CloudflareContracts24.Accounts.One.Applications.SetupFlows.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.OnePaginatedSetupFlowList
        }
    }
}

extension CloudflareContracts24.Accounts.One.Applications.SetupFlows: HTTP.Interface {}

extension CloudflareContracts24.Accounts.One.Applications.SetupFlows.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "one/applications"
        \.applicationId
        "setup-flows"
        HTTP.Query.form(CloudflareContracts24.Accounts.One.Applications.SetupFlows.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OnePaginatedSetupFlowList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OnePaginatedSetupFlowList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.Applications.SetupFlows {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.One.Applications.SetupFlows.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var authMethod: String?
        public var environment: CloudflareContracts24.Accounts.One.Applications.SetupFlows.Request.ListQuery.Environment?
        public var page: Int64?
        public var pageSize: Int64?

        public init(
            authMethod: String? = nil,
            environment: CloudflareContracts24.Accounts.One.Applications.SetupFlows.Request.ListQuery.Environment? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil
        ) {
            self.authMethod = authMethod
            self.environment = environment
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension CloudflareContracts24.Accounts.One.Applications.SetupFlows.Request.ListQuery.Environment {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.One.Applications.SetupFlows.Request.ListQuery {
    public enum Environment: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fedramp
        case standard
    }
}

extension CloudflareContracts24.Accounts.One {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Applications: Applications.Interface, Sendable {
        public protocol Interface {
            var authMethods: CloudflareContracts24.Accounts.One.Applications.AuthMethods { get }
            var setupFlows: CloudflareContracts24.Accounts.One.Applications.SetupFlows { get }
            func list(accountId: String, _ query: CloudflareContracts24.Accounts.One.Applications.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.OnePaginatedApplicationListList
            func get(
                accountId: String,
                applicationId: String,
                _ query: CloudflareContracts24.Accounts.One.Applications.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.OneApplicationDetailResponse
        }
    }
}

extension CloudflareContracts24.Accounts.One.Applications: HTTP.Interface {}

extension CloudflareContracts24.Accounts.One.Applications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "one/applications"
        HTTP.Query.form(CloudflareContracts24.Accounts.One.Applications.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OnePaginatedApplicationListList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OnePaginatedApplicationListList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.Applications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "one/applications"
        \.applicationId
        HTTP.Query.form(CloudflareContracts24.Accounts.One.Applications.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OneApplicationDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OneApplicationDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.Applications {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.One.Applications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var environment: CloudflareContracts24.Accounts.One.Applications.Request.ListQuery.Environment?
        public var page: Int64?
        public var pageSize: Int64?

        public init(environment: CloudflareContracts24.Accounts.One.Applications.Request.ListQuery.Environment? = nil, page: Int64? = nil, pageSize: Int64? = nil) {
            self.environment = environment
            self.page = page
            self.pageSize = pageSize
        }
    }
}

extension CloudflareContracts24.Accounts.One.Applications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var environment: CloudflareContracts24.Accounts.One.Applications.Request.GetQuery.Environment?

        public init(environment: CloudflareContracts24.Accounts.One.Applications.Request.GetQuery.Environment? = nil) {
            self.environment = environment
        }
    }
}

extension CloudflareContracts24.Accounts.One.Applications.Request.ListQuery.Environment {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.One.Applications.Request.ListQuery {
    public enum Environment: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fedramp
        case standard
    }
}

extension CloudflareContracts24.Accounts.One.Applications.Request.GetQuery.Environment {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.One.Applications.Request.GetQuery {
    public enum Environment: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case fedramp
        case standard
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.OauthApps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GlobalGrants: GlobalGrants.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, id: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.OnePaginatedOAuthUserGrantList
        }
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.OauthApps.GlobalGrants: HTTP.Interface {}

extension CloudflareContracts24.Accounts.One.Integrations.OauthApps.GlobalGrants.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "one/integrations"
        \.id
        "oauth-apps"
        \.appId
        "global-grants"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OnePaginatedOAuthUserGrantList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OnePaginatedOAuthUserGrantList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.OauthApps {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                id: String,
                appId: String,
                _ query: CloudflareContracts24.Accounts.One.Integrations.OauthApps.Users.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.OnePaginatedOAuthAppUserList
        }
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.OauthApps.Users: HTTP.Interface {}

extension CloudflareContracts24.Accounts.One.Integrations.OauthApps.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "one/integrations"
        \.id
        "oauth-apps"
        \.appId
        "users"
        HTTP.Query.form(CloudflareContracts24.Accounts.One.Integrations.OauthApps.Users.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OnePaginatedOAuthAppUserList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OnePaginatedOAuthAppUserList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.OauthApps.Users {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.One.Integrations.OauthApps.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var pageSize: Int64?
        public var permission: String?
        public var resource: String?
        public var search: String?

        public init(page: Int64? = nil, pageSize: Int64? = nil, permission: String? = nil, resource: String? = nil, search: String? = nil) {
            self.page = page
            self.pageSize = pageSize
            self.permission = permission
            self.resource = resource
            self.search = search
        }
    }
}

extension CloudflareContracts24.Accounts.One.Integrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OauthApps: OauthApps.Interface, Sendable {
        public protocol Interface {
            var globalGrants: CloudflareContracts24.Accounts.One.Integrations.OauthApps.GlobalGrants { get }
            var users: CloudflareContracts24.Accounts.One.Integrations.OauthApps.Users { get }
            func get(accountId: String, id: String, appId: String) async throws(Cloudflare.Failure) -> Cloudflare.OneOAuthAppDetailResponse
        }
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.OauthApps: HTTP.Interface {}

extension CloudflareContracts24.Accounts.One.Integrations.OauthApps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "one/integrations"
        \.id
        "oauth-apps"
        \.appId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OneOAuthAppDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OneOAuthAppDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
