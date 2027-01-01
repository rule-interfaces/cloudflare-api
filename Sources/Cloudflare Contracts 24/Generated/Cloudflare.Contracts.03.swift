public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts24.Accounts.One {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OauthApps: OauthApps.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts24.Accounts.One.OauthApps.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.OnePaginatedOAuthAppListItemList
        }
    }
}

extension CloudflareContracts24.Accounts.One.OauthApps: HTTP.Interface {}

extension CloudflareContracts24.Accounts.One.OauthApps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "one/oauth-apps"
        HTTP.Query.form(CloudflareContracts24.Accounts.One.OauthApps.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OnePaginatedOAuthAppListItemList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OnePaginatedOAuthAppListItemList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.OauthApps {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.One.OauthApps.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var integration: String?
        public var page: Int64?
        public var pageSize: Int64?
        public var search: String?

        public init(integration: String? = nil, page: Int64? = nil, pageSize: Int64? = nil, search: String? = nil) {
            self.integration = integration
            self.page = page
            self.pageSize = pageSize
            self.search = search
        }
    }
}

extension CloudflareContracts24.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct One: One.Interface, Sendable {
        public protocol Interface {
            var applications: CloudflareContracts24.Accounts.One.Applications { get }
            var integrations: CloudflareContracts24.Accounts.One.Integrations { get }
            var oauthApps: CloudflareContracts24.Accounts.One.OauthApps { get }
        }
    }
}

extension CloudflareContracts24.Accounts.One: HTTP.Interface {}

extension CloudflareContracts24.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Organizations.Reply.List
        }
    }
}

extension CloudflareContracts24.Accounts.Organizations: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "organizations"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Organizations.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Organizations.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Organizations {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [JSON]
        public var messages: [Cloudflare.OrganizationsV4Message]
        public let success: CloudflareContracts24.Accounts.Organizations.Reply.List.Success
        public var result: [Cloudflare.OrganizationsOrganization]

        public init(errors: [JSON], messages: [Cloudflare.OrganizationsV4Message], result: [Cloudflare.OrganizationsOrganization]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [JSON],
            messages: [Cloudflare.OrganizationsV4Message],
            success: CloudflareContracts24.Accounts.Organizations.Reply.List.Success,
            result: [Cloudflare.OrganizationsOrganization]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Organizations.Reply.List.Success {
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

extension CloudflareContracts24.Accounts.Organizations.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.History {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                projectName: String,
                deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs.Reply.Get
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "deployments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "history/logs"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs.Reply.Get.Success
        public var result: Cloudflare.PagesDeploymentLog

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesDeploymentLog) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs.Reply.Get.Success,
            result: Cloudflare.PagesDeploymentLog
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs.Reply.Get.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct History: History.Interface, Sendable {
        public protocol Interface {
            var logs: CloudflareContracts24.Accounts.Pages.Projects.Deployments.History.Logs { get }
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.History: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tails: Tails.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                projectName: String,
                deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Create
            func delete(
                accountId: String,
                projectName: String,
                deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                tailId: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Delete
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails: HTTP.Interface {}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "deployments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "tails"
        HTTP.Body.json(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "pages/projects"
        \.projectName
        "deployments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "tails"
        \.tailId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var filters: [JSON]?

        public init(filters: [JSON]? = nil) {
            self.filters = filters
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails {
    public enum Reply {}
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Create.Success
        public var result: Cloudflare.PagesTail

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.PagesTail) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Create.Success,
            result: Cloudflare.PagesTail
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply {
    @Coded(keys: .snake)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Create.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Delete.Success {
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

extension CloudflareContracts24.Accounts.Pages.Projects.Deployments.Tails.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
