public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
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

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                portalId: String,
                _ query: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/analytics/portals"
        \.portalId
        "tool-calls/timeseries"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var granularity: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.Granularity?
        public var aggregate: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.Aggregate?
        public var tz: String?
        public var days: Int64?
        public var responseStatus: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.ResponseStatus?

        public init(
            granularity: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.Granularity? = nil,
            aggregate: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.Aggregate? = nil,
            tz: String? = nil,
            days: Int64? = nil,
            responseStatus: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.ResponseStatus? = nil
        ) {
            self.granularity = granularity
            self.aggregate = aggregate
            self.tz = tz
            self.days = days
            self.responseStatus = responseStatus
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.Granularity {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.Aggregate {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.ResponseStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case daily
        case monthly
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery {
    public enum Aggregate: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery {
    public enum ResponseStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case error
        case cached
        case all
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ToolCalls: ToolCalls.Interface, Sendable {
        public protocol Interface {
            var timeseries: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries { get }
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Portals: Portals.Interface, Sendable {
        public protocol Interface {
            var toolCalls: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls { get }
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                serverId: String,
                _ query: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/ai-controls/mcp/analytics/servers"
        \.serverId
        "tool-calls/timeseries"
        HTTP.Query.form(CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries {
    public enum Request {}
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var granularity: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.Granularity?
        public var aggregate: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.Aggregate?
        public var tz: String?
        public var days: Int64?
        public var responseStatus: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.ResponseStatus?

        public init(
            granularity: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.Granularity? = nil,
            aggregate: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.Aggregate? = nil,
            tz: String? = nil,
            days: Int64? = nil,
            responseStatus: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.ResponseStatus? = nil
        ) {
            self.granularity = granularity
            self.aggregate = aggregate
            self.tz = tz
            self.days = days
            self.responseStatus = responseStatus
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.Granularity {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.Aggregate {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.ResponseStatus {
    public var description: String { rawValue }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery {
    public enum Granularity: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case daily
        case monthly
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery {
    public enum Aggregate: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case `true`
        case `false`
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery {
    public enum ResponseStatus: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case success
        case error
        case cached
        case all
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ToolCalls: ToolCalls.Interface, Sendable {
        public protocol Interface {
            var timeseries: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries { get }
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls: HTTP.Interface {}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Servers: Servers.Interface, Sendable {
        public protocol Interface {
            var toolCalls: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls { get }
        }
    }
}

extension CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers: HTTP.Interface {}
