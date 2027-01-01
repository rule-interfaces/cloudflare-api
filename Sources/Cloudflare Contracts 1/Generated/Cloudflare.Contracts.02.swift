public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/analytics/tool-calls/timeseries"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var granularity: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.Granularity?
        public var aggregate: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.Aggregate?
        public var tz: String?
        public var days: Int64?
        public var responseStatus: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.ResponseStatus?

        public init(
            granularity: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.Granularity? = nil,
            aggregate: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.Aggregate? = nil,
            tz: String? = nil,
            days: Int64? = nil,
            responseStatus: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.ResponseStatus? = nil
        ) {
            self.granularity = granularity
            self.aggregate = aggregate
            self.tz = tz
            self.days = days
            self.responseStatus = responseStatus
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.Granularity {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.Aggregate {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.ResponseStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case daily
        case monthly
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery {
    public enum Aggregate: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery {
    public enum ResponseStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case error
        case cached
        case all
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ToolCalls: ToolCalls.Interface, Sendable {
        public protocol Interface {
            var timeseries: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries { get }
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Analytics: Analytics.Interface, Sendable {
        public protocol Interface {
            var portals: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals { get }
            var servers: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers { get }
            var toolCalls: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls { get }
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EffectiveRedirectUri: EffectiveRedirectUri.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                portalId: String,
                serverId: String
            ) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Reply.Get
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/portals"
        \.portalId
        "servers"
        \.serverId
        "effective-redirect-uri"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri {
    public enum Reply {}
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Reply.Get.Result
        public var success: Bool

        public init(result: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Reply.Get.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Reply.Get.Result.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "per_portal": .perPortal
            case "shared_mcp22": .sharedMcp22
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .perPortal: "per_portal"
        case .sharedMcp22: "shared_mcp22"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Reply.Get.Result {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case perPortal
        case sharedMcp22
        case other(String)
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var source: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Reply.Get.Result.Source

        public init(redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>, source: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Reply.Get.Result.Source) {
            self.redirectUri = redirectUri
            self.source = source
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Servers: Servers.Interface, Sendable {
        public protocol Interface {
            var effectiveRedirectUri: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri { get }
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers: HTTP.Interface {}
