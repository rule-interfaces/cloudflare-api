public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts16.Accounts.CfdTunnel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connectors: Connectors.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                connectorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelClientResponse
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Connectors: HTTP.Interface {}

extension CloudflareContracts16.Accounts.CfdTunnel.Connectors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "connectors"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelTunnelClientResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelTunnelClientResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelResponseToken
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Token: HTTP.Interface {}

extension CloudflareContracts16.Accounts.CfdTunnel.Token.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "token"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelTunnelResponseToken.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelTunnelResponseToken.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CfdTunnel: CfdTunnel.Interface, Sendable {
        public protocol Interface {
            var configurations: CloudflareContracts16.Accounts.CfdTunnel.Configurations { get }
            var connections: CloudflareContracts16.Accounts.CfdTunnel.Connections { get }
            var connectors: CloudflareContracts16.Accounts.CfdTunnel.Connectors { get }
            var token: CloudflareContracts16.Accounts.CfdTunnel.Token { get }
            func list(accountId: String, _ query: CloudflareContracts16.Accounts.CfdTunnel.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.TunnelCfdTunnelResponseCollection
            func create(accountId: String, _ request: CloudflareContracts16.Accounts.CfdTunnel.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.TunnelCfdTunnelResponseSingle
            func get(accountId: String, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelCfdTunnelResponseSingle
            func update(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts16.Accounts.CfdTunnel.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelCfdTunnelResponseSingle
            func delete(accountId: String, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelCfdTunnelResponseSingle
            func management(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts16.Accounts.CfdTunnel.Request.Management
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelResponseToken
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel: HTTP.Interface {}

extension CloudflareContracts16.Accounts.CfdTunnel.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Query.form(CloudflareContracts16.Accounts.CfdTunnel.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelCfdTunnelResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelCfdTunnelResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Body.json(CloudflareContracts16.Accounts.CfdTunnel.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelCfdTunnelResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelCfdTunnelResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelCfdTunnelResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelCfdTunnelResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts16.Accounts.CfdTunnel.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelCfdTunnelResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelCfdTunnelResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelCfdTunnelResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelCfdTunnelResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Management: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cfd_tunnel"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "management"
        HTTP.Body.json(CloudflareContracts16.Accounts.CfdTunnel.Request.Management.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelTunnelResponseToken.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelTunnelResponseToken.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.CfdTunnel.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var isDeleted: Bool?
        public var existedAt: String?
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var wasActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var wasInactiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var includePrefix: String?
        public var excludePrefix: String?
        public var status: CloudflareContracts16.Accounts.CfdTunnel.Request.ListQuery.Status?
        public var perPage: Int64?
        public var page: Double?

        public init(
            name: String? = nil,
            isDeleted: Bool? = nil,
            existedAt: String? = nil,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            wasActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            wasInactiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            includePrefix: String? = nil,
            excludePrefix: String? = nil,
            status: CloudflareContracts16.Accounts.CfdTunnel.Request.ListQuery.Status? = nil,
            perPage: Int64? = nil,
            page: Double? = nil
        ) {
            self.name = name
            self.isDeleted = isDeleted
            self.existedAt = existedAt
            self.uuid = uuid
            self.wasActiveAt = wasActiveAt
            self.wasInactiveAt = wasInactiveAt
            self.includePrefix = includePrefix
            self.excludePrefix = excludePrefix
            self.status = status
            self.perPage = perPage
            self.page = page
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var configSrc: CloudflareContracts16.Accounts.CfdTunnel.Request.Create.ConfigSrc?
        public var tunnelSecret: String?

        public init(name: String, configSrc: CloudflareContracts16.Accounts.CfdTunnel.Request.Create.ConfigSrc? = nil, tunnelSecret: String? = nil) {
            self.name = name
            self.configSrc = configSrc
            self.tunnelSecret = tunnelSecret
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var tunnelSecret: String?

        public init(name: String? = nil, tunnelSecret: String? = nil) {
            self.name = name
            self.tunnelSecret = tunnelSecret
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Management: Hashable, Sendable, JSON.Coded {
        public var resources: [String]

        public init(resources: [String]) {
            self.resources = resources
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inactive
        case degraded
        case healthy
        case down
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Request.Create.ConfigSrc {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "cloudflare": .cloudflare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .cloudflare: "cloudflare"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Request.Create {
    public enum ConfigSrc: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case cloudflare
        case other(String)
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "configSrc": configSrc as Any,
                "tunnelSecret": tunnelSecret.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts16.Accounts.CfdTunnel.Request.Update: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "tunnelSecret": tunnelSecret.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
