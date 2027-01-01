public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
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

extension CloudflareContracts16.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Calls: Calls.Interface, Sendable {
        public protocol Interface {
            var apps: CloudflareContracts16.Accounts.Calls.Apps { get }
            var turnKeys: CloudflareContracts16.Accounts.Calls.TurnKeys { get }
        }
    }
}

extension CloudflareContracts16.Accounts.Calls: HTTP.Interface {}

extension CloudflareContracts16.Accounts.CfdTunnel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configurations: Configurations.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelConfigurationResponse
            func replace(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts16.Accounts.CfdTunnel.Configurations.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelConfigurationResponse
            func delete(accountId: String, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations: HTTP.Interface {}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "configurations"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelConfigurationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelConfigurationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "configurations"
        HTTP.Body.json(CloudflareContracts16.Accounts.CfdTunnel.Configurations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelConfigurationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelConfigurationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "configurations"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts16.Accounts.CfdTunnel.Configurations.Request.Replace.Config?

        public init(config: CloudflareContracts16.Accounts.CfdTunnel.Configurations.Request.Replace.Config? = nil) {
            self.config = config
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations {
    public enum Reply {}
}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete.Success
        public var result: CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete.Success,
            result: CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations.Request.Replace.Config {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WarpRouting: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var ingress: [Cloudflare.TunnelIngressRule]?
        @Named("originRequest")
        public var originRequest: Cloudflare.TunnelOriginRequest?
        @Named("warp-routing")
        public var warpRouting: CloudflareContracts16.Accounts.CfdTunnel.Configurations.Request.Replace.Config.WarpRouting?

        public init(
            ingress: [Cloudflare.TunnelIngressRule]? = nil,
            originRequest: Cloudflare.TunnelOriginRequest? = nil,
            warpRouting: CloudflareContracts16.Accounts.CfdTunnel.Configurations.Request.Replace.Config.WarpRouting? = nil
        ) {
            self.ingress = ingress
            self.originRequest = originRequest
            self.warpRouting = warpRouting
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete.Success {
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

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete.Result {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .tunnelConfiguration(try Cloudflare.TunnelConfiguration.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tunnelConfiguration(let value): try Cloudflare.TunnelConfiguration.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Configurations.Reply.Delete {
    public enum Result: Hashable, Sendable, JSON.Coded {
        indirect case tunnelConfiguration(Cloudflare.TunnelConfiguration)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelConnectionsResponse
            func delete(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts16.Accounts.CfdTunnel.Connections.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelEmptyResponse
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Connections: HTTP.Interface {}

extension CloudflareContracts16.Accounts.CfdTunnel.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "connections"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelTunnelConnectionsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelTunnelConnectionsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Connections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "connections"
        HTTP.Query.form(CloudflareContracts16.Accounts.CfdTunnel.Connections.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Connections {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.CfdTunnel.Connections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.clientId = clientId
        }
    }
}
