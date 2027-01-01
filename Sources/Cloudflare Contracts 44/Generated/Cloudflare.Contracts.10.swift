public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts44 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct User: User.Interface, Sendable {
        public protocol Interface {
            var analytics: CloudflareContracts44.User.Analytics { get }
            var argo: CloudflareContracts44.User.Argo { get }
            var auditLogs: CloudflareContracts44.User.AuditLogs { get }
            var billing: CloudflareContracts44.User.Billing { get }
            var communicationPreferences: CloudflareContracts44.User.CommunicationPreferences { get }
            var firewall: CloudflareContracts44.User.Firewall { get }
            var invites: CloudflareContracts44.User.Invites { get }
            var loadBalancers: CloudflareContracts44.User.LoadBalancers { get }
            var loadBalancingAnalytics: CloudflareContracts44.User.LoadBalancingAnalytics { get }
            var memberships: CloudflareContracts44.User.Memberships { get }
            var organizations: CloudflareContracts44.User.Organizations { get }
            var spectrumAnalytics: CloudflareContracts44.User.SpectrumAnalytics { get }
            var subscriptions: CloudflareContracts44.User.Subscriptions { get }
            var tenants: CloudflareContracts44.User.Tenants { get }
            var tokens: CloudflareContracts44.User.Tokens { get }
            func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSingleUserResponse
            func update(_ request: CloudflareContracts44.User.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleUserResponse
        }
    }
}

extension CloudflareContracts44.User: HTTP.Interface {}

extension CloudflareContracts44.User.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleUserResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleUserResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/user"
        HTTP.Body.json(CloudflareContracts44.User.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleUserResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleUserResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User {
    public enum Request {}
}

extension CloudflareContracts44.User.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var country: String?
        public var firstName: String?
        public var lastName: String?
        public var telephone: String?
        public var zipcode: String?

        public init(country: String? = nil, firstName: String? = nil, lastName: String? = nil, telephone: String? = nil, zipcode: String? = nil) {
            self.country = country
            self.firstName = firstName
            self.lastName = lastName
            self.telephone = telephone
            self.zipcode = zipcode
        }
    }
}

extension CloudflareContracts44.Versions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calendar: Calendar.Interface, Sendable {
        public protocol Interface {
            func list() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts44.Versions.Calendar.Reply.ListHeaders, CloudflareContracts44.Versions.Calendar.Reply.List>
        }
    }
}

extension CloudflareContracts44.Versions.Calendar: HTTP.Interface {}

extension CloudflareContracts44.Versions.Calendar.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/versions/calendar"
    }

    public static var reply:
        HTTP.Reply.Answer<
            HTTP.Reply.Parts<
                HTTP.Header.Form<HTTP.Router.Response, CloudflareContracts44.Versions.Calendar.Reply.ListHeaders>,
                HTTP.Reply.JSON<CloudflareContracts44.Versions.Calendar.Reply.List.Codec>
            >,
            Cloudflare.Failure.Refusal
        >
    {
        .init(
            HTTP.Reply.Parts(HTTP.Header.reply(CloudflareContracts44.Versions.Calendar.Reply.ListHeaders.self), HTTP.Reply.JSON(CloudflareContracts44.Versions.Calendar.Reply.List.coder)),
            or: Cloudflare.Failure.Refusal(withinSuccess: true)
        )
    }
}

extension CloudflareContracts44.Versions.Calendar {
    public enum Reply {}
}

extension CloudflareContracts44.Versions.Calendar.Reply {
    public struct ListHeaders: Hashable, HTTP.Header.Record {
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts44.Versions.Calendar.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts44.Versions.Calendar.Reply.List.Success
        public var result: [Cloudflare.ApiVersioningReleaseCalendarEntry]

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.ApiVersioningReleaseCalendarEntry]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts44.Versions.Calendar.Reply.List.Success,
            result: [Cloudflare.ApiVersioningReleaseCalendarEntry]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts44.Versions.Calendar.Reply.ListHeaders {
    public static var names: [String] { ["cache-control"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cacheControl: values.cacheControl)
    }

    public var values: Values { .init(cacheControl: cacheControl) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts44.Versions.Calendar.Reply.ListHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("cache-control")
        public var cacheControl: String?

        public init(cacheControl: String? = nil) {
            self.cacheControl = cacheControl
        }
    }
}

extension CloudflareContracts44.Versions.Calendar.Reply.List.Success {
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

extension CloudflareContracts44.Versions.Calendar.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts44 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            var calendar: CloudflareContracts44.Versions.Calendar { get }
        }
    }
}

extension CloudflareContracts44.Versions: HTTP.Interface {}

extension CloudflareContracts44.Workers.Builds {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DeployHooks: DeployHooks.Interface, Sendable {
        public protocol Interface {
            func update(deployHookUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts44.Workers.Builds.DeployHooks.Reply.Update
        }
    }
}

extension CloudflareContracts44.Workers.Builds.DeployHooks: HTTP.Interface {}

extension CloudflareContracts44.Workers.Builds.DeployHooks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/workers/builds/deploy_hooks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts44.Workers.Builds.DeployHooks.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts44.Workers.Builds.DeployHooks.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.Workers.Builds.DeployHooks {
    public enum Reply {}
}

extension CloudflareContracts44.Workers.Builds.DeployHooks.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BuildsApiError]
        public var messages: [String]
        public var result: Cloudflare.BuildsTriggerDeployHookResponse
        public var success: Bool
        public var resultInfo: Cloudflare.BuildsPaginationInfo?

        public init(errors: [Cloudflare.BuildsApiError], messages: [String], result: Cloudflare.BuildsTriggerDeployHookResponse, success: Bool, resultInfo: Cloudflare.BuildsPaginationInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts44.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Builds: Builds.Interface, Sendable {
        public protocol Interface {
            var deployHooks: CloudflareContracts44.Workers.Builds.DeployHooks { get }
        }
    }
}

extension CloudflareContracts44.Workers.Builds: HTTP.Interface {}

extension CloudflareContracts44 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Workers: Workers.Interface, Sendable {
        public protocol Interface {
            var builds: CloudflareContracts44.Workers.Builds { get }
        }
    }
}

extension CloudflareContracts44.Workers: HTTP.Interface {}
