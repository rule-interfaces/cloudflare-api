public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_14
public import Cloudflare_Types_3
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
    public struct Integrations: Integrations.Interface, Sendable {
        public protocol Interface {
            var oauthApps: CloudflareContracts24.Accounts.One.Integrations.OauthApps { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.OnePaginatedIntegrationV2ListItemList
            func create(accountId: String, _ request: CloudflareContracts24.Accounts.One.Integrations.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.OneIntegrationCreateResponse
            func get(accountId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.OneIntegrationDetailResponse
            func update(
                accountId: String,
                id: String,
                _ request: CloudflareContracts24.Accounts.One.Integrations.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.OneIntegrationUpdateResponse
            func delete(accountId: String, id: String) async throws(Cloudflare.Failure)
            func pause(accountId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.OneIntegrationPauseResponse
            func resume(accountId: String, id: String) async throws(Cloudflare.Failure) -> Cloudflare.OneIntegrationResumeResponse
        }
    }
}

extension CloudflareContracts24.Accounts.One.Integrations: HTTP.Interface {}

extension CloudflareContracts24.Accounts.One.Integrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "one/integrations"
        HTTP.Query.form(CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OnePaginatedIntegrationV2ListItemList.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OnePaginatedIntegrationV2ListItemList.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "one/integrations"
        HTTP.Body.json(CloudflareContracts24.Accounts.One.Integrations.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OneIntegrationCreateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OneIntegrationCreateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "one/integrations"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OneIntegrationDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OneIntegrationDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "one/integrations"
        \.id
        HTTP.Body.json(CloudflareContracts24.Accounts.One.Integrations.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OneIntegrationUpdateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OneIntegrationUpdateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "one/integrations"
        \.id
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Pause: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "one/integrations"
        \.id
        "pause"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OneIntegrationPauseResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OneIntegrationPauseResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Resume: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "one/integrations"
        \.id
        "resume"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OneIntegrationResumeResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OneIntegrationResumeResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts24.Accounts.One.Integrations {
    public enum Request {}
}

extension CloudflareContracts24.Accounts.One.Integrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var application: String?
        public var direction: CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery.Direction?
        public var dlpEnabled: Bool?
        public var order: CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery.Order?
        public var page: Int64?
        public var pageSize: Int64?
        public var search: String?
        public var status: CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery.Status?
        public var useCases: String?

        public init(
            application: String? = nil,
            direction: CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery.Direction? = nil,
            dlpEnabled: Bool? = nil,
            order: CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery.Order? = nil,
            page: Int64? = nil,
            pageSize: Int64? = nil,
            search: String? = nil,
            status: CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery.Status? = nil,
            useCases: String? = nil
        ) {
            self.application = application
            self.direction = direction
            self.dlpEnabled = dlpEnabled
            self.order = order
            self.page = page
            self.pageSize = pageSize
            self.search = search
            self.status = status
            self.useCases = useCases
        }
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var application: CloudflareContracts24.Accounts.One.Integrations.Request.Create.Application
        public var credentials: JSON
        public var name: String
        public var useCases: [CloudflareContracts24.Accounts.One.Integrations.Request.Create.UseCases]
        public var authMethod: String?
        public var dlpProfiles: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var permissions: [String]?

        public init(
            application: CloudflareContracts24.Accounts.One.Integrations.Request.Create.Application,
            credentials: JSON,
            name: String,
            useCases: [CloudflareContracts24.Accounts.One.Integrations.Request.Create.UseCases],
            authMethod: String? = nil,
            dlpProfiles: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            permissions: [String]? = nil
        ) {
            self.application = application
            self.credentials = credentials
            self.name = name
            self.useCases = useCases
            self.authMethod = authMethod
            self.dlpProfiles = dlpProfiles
            self.permissions = permissions
        }
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts24.Accounts.One.Integrations.Request.Update.Config?
        public var credentials: JSON?
        public var dlpProfiles: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var name: String?
        public var permissions: [String]?
        public var useCases: [CloudflareContracts24.Accounts.One.Integrations.Request.Update.UseCases]?

        public init(
            config: CloudflareContracts24.Accounts.One.Integrations.Request.Update.Config? = nil,
            credentials: JSON? = nil,
            dlpProfiles: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            name: String? = nil,
            permissions: [String]? = nil,
            useCases: [CloudflareContracts24.Accounts.One.Integrations.Request.Update.UseCases]? = nil
        ) {
            self.config = config
            self.credentials = credentials
            self.dlpProfiles = dlpProfiles
            self.name = name
            self.permissions = permissions
            self.useCases = useCases
        }
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case application
        case created
        case name
        case status
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case healthy = "Healthy"
        case initializing = "Initializing"
        case offline = "Offline"
        case unhealthy = "Unhealthy"
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.Create.Application {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANTHROPIC": .anthropic
            case "AWS": .aws
            case "BITBUCKET": .bitbucket
            case "BOX": .box
            case "CONFLUENCE": .confluence
            case "DROPBOX": .dropbox
            case "GITHUB": .github
            case "GOOGLE_CLOUD_PLATFORM": .googleCloudPlatform
            case "GOOGLE_WORKSPACE": .googleWorkspace
            case "JIRA": .jira
            case "MICROSOFT_INTERNAL": .microsoftInternal
            case "OPENAI": .openai
            case "SALESFORCE": .salesforce
            case "SERVICENOW": .servicenow
            case "SLACK": .slack
            case "ZOOM": .zoom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anthropic: "ANTHROPIC"
        case .aws: "AWS"
        case .bitbucket: "BITBUCKET"
        case .box: "BOX"
        case .confluence: "CONFLUENCE"
        case .dropbox: "DROPBOX"
        case .github: "GITHUB"
        case .googleCloudPlatform: "GOOGLE_CLOUD_PLATFORM"
        case .googleWorkspace: "GOOGLE_WORKSPACE"
        case .jira: "JIRA"
        case .microsoftInternal: "MICROSOFT_INTERNAL"
        case .openai: "OPENAI"
        case .salesforce: "SALESFORCE"
        case .servicenow: "SERVICENOW"
        case .slack: "SLACK"
        case .zoom: "ZOOM"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.Create.UseCases {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "casb": .casb
            case "ces": .ces
            case "auto_remediation": .autoRemediation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .casb: "casb"
        case .ces: "ces"
        case .autoRemediation: "auto_remediation"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.Create {
    public enum Application: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anthropic
        case aws
        case bitbucket
        case box
        case confluence
        case dropbox
        case github
        case googleCloudPlatform
        case googleWorkspace
        case jira
        case microsoftInternal
        case openai
        case salesforce
        case servicenow
        case slack
        case zoom
        case other(String)
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.Create {
    public enum UseCases: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case casb
        case ces
        case autoRemediation
        case other(String)
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.Update.UseCases {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "casb": .casb
            case "ces": .ces
            case "auto_remediation": .autoRemediation
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .casb: "casb"
        case .ces: "ces"
        case .autoRemediation: "auto_remediation"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var gitlab: Cloudflare.OneGitLabIntegrationConfigurationRequest?

        public init(gitlab: Cloudflare.OneGitLabIntegrationConfigurationRequest? = nil) {
            self.gitlab = gitlab
        }
    }
}

extension CloudflareContracts24.Accounts.One.Integrations.Request.Update {
    public enum UseCases: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case casb
        case ces
        case autoRemediation
        case other(String)
    }
}
