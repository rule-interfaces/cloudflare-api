public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_5
public import Cloudflare_Types_8
public import Cloudflare_Types_9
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

extension CloudflareContracts30.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WaitingRooms: WaitingRooms.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts30.Accounts.WaitingRooms.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomResponseCollection
        }
    }
}

extension CloudflareContracts30.Accounts.WaitingRooms: HTTP.Interface {}

extension CloudflareContracts30.Accounts.WaitingRooms.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "waiting_rooms"
        HTTP.Query.form(CloudflareContracts30.Accounts.WaitingRooms.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WaitingRooms {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.WaitingRooms.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts30.Accounts.Wallets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Activation: Activation.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts30.Accounts.Wallets.Activation.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MonetizationWalletsActivationResponse
        }
    }
}

extension CloudflareContracts30.Accounts.Wallets.Activation: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Wallets.Activation.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "wallets/activation"
        HTTP.Body.json(CloudflareContracts30.Accounts.Wallets.Activation.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MonetizationWalletsActivationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MonetizationWalletsActivationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Wallets.Activation {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Wallets.Activation.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let acceptedTermsOfService: CloudflareContracts30.Accounts.Wallets.Activation.Request.Create.AcceptedTermsOfService

        public init() {
            self.acceptedTermsOfService = .`true`
        }

        private init(acceptedTermsOfService: CloudflareContracts30.Accounts.Wallets.Activation.Request.Create.AcceptedTermsOfService) {
            self.acceptedTermsOfService = acceptedTermsOfService
        }
    }
}

extension CloudflareContracts30.Accounts.Wallets.Activation.Request.Create.AcceptedTermsOfService {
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

extension CloudflareContracts30.Accounts.Wallets.Activation.Request.Create {
    public enum AcceptedTermsOfService: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts30.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Wallets: Wallets.Interface, Sendable {
        public protocol Interface {
            var activation: CloudflareContracts30.Accounts.Wallets.Activation { get }
        }
    }
}

extension CloudflareContracts30.Accounts.Wallets: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Warp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Hostnames: Hostnames.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts30.Accounts.Warp.Hostnames.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseCollection
            func create(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts30.Accounts.Warp.Hostnames.Request.Create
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
                _ request: CloudflareContracts30.Accounts.Warp.Hostnames.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle
            func delete(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                hostnameId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRecordResponseSingle
        }
    }
}

extension CloudflareContracts30.Accounts.Warp.Hostnames: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Warp.Hostnames.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "warp"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "hostnames"
        HTTP.Query.form(CloudflareContracts30.Accounts.Warp.Hostnames.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRecordResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRecordResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Warp.Hostnames.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "warp"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "hostnames"
        HTTP.Body.json(CloudflareContracts30.Accounts.Warp.Hostnames.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRecordResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRecordResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Warp.Hostnames.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "warp"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "hostnames"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRecordResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRecordResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Warp.Hostnames.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "warp"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "hostnames"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts30.Accounts.Warp.Hostnames.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRecordResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRecordResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Warp.Hostnames.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "warp"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "hostnames"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelHostnameRecordResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelHostnameRecordResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Warp.Hostnames {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Warp.Hostnames.Request {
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

extension CloudflareContracts30.Accounts.Warp.Hostnames.Request {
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

extension CloudflareContracts30.Accounts.Warp.Hostnames.Request {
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

extension CloudflareContracts30.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Warp: Warp.Interface, Sendable {
        public protocol Interface {
            var hostnames: CloudflareContracts30.Accounts.Warp.Hostnames { get }
        }
    }
}

extension CloudflareContracts30.Accounts.Warp: HTTP.Interface {}

extension CloudflareContracts30.Accounts.WarpConnector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Configurations: Configurations.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelMeshConfigurationResponseSingle
            func replace(
                accountId: String,
                tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelMeshConfigurationResponseSingle
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Configurations: HTTP.Interface {}

extension CloudflareContracts30.Accounts.WarpConnector.Configurations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "configurations"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelMeshConfigurationResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelMeshConfigurationResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Configurations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "configurations"
        HTTP.Body.json(CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelMeshConfigurationResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelMeshConfigurationResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Configurations {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.WarpConnector.Configurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var haMode: CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace.HaMode
        public var config: CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace.Config?
        public var natMode: Bool?

        public init(
            haMode: CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace.HaMode,
            config: CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace.Config? = nil,
            natMode: Bool? = nil
        ) {
            self.haMode = haMode
            self.config = config
            self.natMode = natMode
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace.Config {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["fnr_id"]) { return .tunnelMeshAwsConfig(try Cloudflare.TunnelMeshAwsConfig.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["vips"]) { return .tunnelMeshLocalConfig(try Cloudflare.TunnelMeshLocalConfig.coder.parse(json: json)) }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .tunnelMeshAwsConfig(let value): try Cloudflare.TunnelMeshAwsConfig.coder.json(value)
                case .tunnelMeshLocalConfig(let value): try Cloudflare.TunnelMeshLocalConfig.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace.HaMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "disabled": .disabled
            case "aws": .aws
            case "local": .local
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .disabled: "disabled"
        case .aws: "aws"
        case .local: "local"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace {
    public enum Config: Hashable, Sendable, JSON.Coded {
        indirect case tunnelMeshAwsConfig(Cloudflare.TunnelMeshAwsConfig)
        indirect case tunnelMeshLocalConfig(Cloudflare.TunnelMeshLocalConfig)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Configurations.Request.Replace {
    public enum HaMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case disabled
        case aws
        case local
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.WarpConnector {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse
        }
    }
}

extension CloudflareContracts30.Accounts.WarpConnector.Connections: HTTP.Interface {}

extension CloudflareContracts30.Accounts.WarpConnector.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "warp_connector"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "connections"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelTunnelWarpConnectorConnectionsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
