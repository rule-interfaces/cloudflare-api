public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_9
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

extension CloudflareContracts30.Accounts.WarpConnector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connectors: Connectors.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                connectorId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelWarpConnectorClientResponse
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Connectors: HTTP.Interface {}

extension CloudflareContracts30.Accounts.WarpConnector.Connectors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "connectors"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelTunnelWarpConnectorClientResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelTunnelWarpConnectorClientResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Failover: Failover.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts30.Accounts.WarpConnector.Failover.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelEmptyResponse
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Failover: HTTP.Interface {}

extension CloudflareContracts30.Accounts.WarpConnector.Failover.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "failover"
        HTTP.Body.json(CloudflareContracts30.Accounts.WarpConnector.Failover.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelEmptyResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelEmptyResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Failover {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.WarpConnector.Failover.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.clientId = clientId
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hostnames: Hostnames.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts30.Accounts.WarpConnector.Hostnames.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseCollection
            func create(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts30.Accounts.WarpConnector.Hostnames.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle
            func get(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                hostnameId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle
            func update(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                hostnameId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts30.Accounts.WarpConnector.Hostnames.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle
            func delete(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                hostnameId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Hostnames: HTTP.Interface {}

extension CloudflareContracts30.Accounts.WarpConnector.Hostnames.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "hostnames"
        HTTP.Query.form(CloudflareContracts30.Accounts.WarpConnector.Hostnames.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRecordResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRecordResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Hostnames.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "hostnames"
        HTTP.Body.json(CloudflareContracts30.Accounts.WarpConnector.Hostnames.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRecordResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRecordResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Hostnames.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "hostnames"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRecordResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRecordResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Hostnames.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "hostnames"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts30.Accounts.WarpConnector.Hostnames.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRecordResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRecordResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Hostnames.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "hostnames"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRecordResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRecordResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Hostnames {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.WarpConnector.Hostnames.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var hostname: String?
        public var canonical: Bool?
        public var isDeleted: Bool?
        public var perPage: Int64?
        public var page: Double?

        public init(hostname: String? = nil, canonical: Bool? = nil, isDeleted: Bool? = nil, perPage: Int64? = nil, page: Double? = nil) {
            self.hostname = hostname
            self.canonical = canonical
            self.isDeleted = isDeleted
            self.perPage = perPage
            self.page = page
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Hostnames.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var canonical: Bool?

        public init(hostname: String, canonical: Bool? = nil) {
            self.hostname = hostname
            self.canonical = canonical
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Hostnames.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var canonical: Bool?
        public var hostname: String?

        public init(canonical: Bool? = nil, hostname: String? = nil) {
            self.canonical = canonical
            self.hostname = hostname
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelResponseToken
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Token: HTTP.Interface {}

extension CloudflareContracts30.Accounts.WarpConnector.Token.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "token"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelTunnelResponseToken.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelTunnelResponseToken.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WarpConnector: WarpConnector.Interface, Sendable {
        public protocol Interface {
            var configurations: CloudflareContracts30.Accounts.WarpConnector.Configurations { get }
            var connections: CloudflareContracts30.Accounts.WarpConnector.Connections { get }
            var connectors: CloudflareContracts30.Accounts.WarpConnector.Connectors { get }
            var failover: CloudflareContracts30.Accounts.WarpConnector.Failover { get }
            var hostnames: CloudflareContracts30.Accounts.WarpConnector.Hostnames { get }
            var token: CloudflareContracts30.Accounts.WarpConnector.Token { get }
            func list(accountId: String, _ query: CloudflareContracts30.Accounts.WarpConnector.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.TunnelWarpConnectorResponseCollection
            func create(accountId: String, _ request: CloudflareContracts30.Accounts.WarpConnector.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.TunnelWarpConnectorResponseSingle
            func get(accountId: String, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelWarpConnectorResponseSingle
            func update(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts30.Accounts.WarpConnector.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelWarpConnectorResponseSingle
            func delete(accountId: String, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelWarpConnectorResponseSingle
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector: HTTP.Interface {}

extension CloudflareContracts30.Accounts.WarpConnector.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Query.form(CloudflareContracts30.Accounts.WarpConnector.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelWarpConnectorResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelWarpConnectorResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Body.json(CloudflareContracts30.Accounts.WarpConnector.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelWarpConnectorResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelWarpConnectorResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelWarpConnectorResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelWarpConnectorResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts30.Accounts.WarpConnector.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelWarpConnectorResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelWarpConnectorResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelWarpConnectorResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelWarpConnectorResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.WarpConnector.Request {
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
        public var status: CloudflareContracts30.Accounts.WarpConnector.Request.ListQuery.Status?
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
            status: CloudflareContracts30.Accounts.WarpConnector.Request.ListQuery.Status? = nil,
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

extension CloudflareContracts30.Accounts.WarpConnector.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var ha: Bool?

        public init(name: String, ha: Bool? = nil) {
            self.name = name
            self.ha = ha
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Request {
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

extension CloudflareContracts30.Accounts.WarpConnector.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.WarpConnector.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inactive
        case degraded
        case healthy
        case down
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Request.Update: Swift.CustomReflectable {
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
