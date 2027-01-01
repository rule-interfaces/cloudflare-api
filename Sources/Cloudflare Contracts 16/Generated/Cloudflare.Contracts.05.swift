public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_8
public import Coder
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts16.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Challenges: Challenges.Interface, Sendable {
        public protocol Interface {
            var widgets: CloudflareContracts16.Accounts.Challenges.Widgets { get }
        }
    }
}

extension CloudflareContracts16.Accounts.Challenges: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Cni {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cnis: Cnis.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts16.Accounts.Cni.Cnis.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.NscCniList
            func create(accountId: String, _ request: CloudflareContracts16.Accounts.Cni.Cnis.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.NscCni
            func get(accountId: String, cni: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.NscCni
            func replace(
                accountId: String,
                cni: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts16.Accounts.Cni.Cnis.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.NscCni
            func delete(accountId: String, cni: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Cnis: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Cni.Cnis.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cni/cnis"
        HTTP.Query.form(CloudflareContracts16.Accounts.Cni.Cnis.Request.ListQuery.self)
    }
}

extension CloudflareContracts16.Accounts.Cni.Cnis.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cni/cnis"
        HTTP.Body.json(CloudflareContracts16.Accounts.Cni.Cnis.Request.Create.self)
    }
}

extension CloudflareContracts16.Accounts.Cni.Cnis.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cni/cnis"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts16.Accounts.Cni.Cnis.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cni/cnis"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts16.Accounts.Cni.Cnis.Request.Replace.self)
    }
}

extension CloudflareContracts16.Accounts.Cni.Cnis.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cni/cnis"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts16.Accounts.Cni.Cnis {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Cni.Cnis.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var slot: String?
        public var tunnelId: String?
        public var cursor: Int32?
        public var limit: Int64?

        public init(slot: String? = nil, tunnelId: String? = nil, cursor: Int32? = nil, limit: Int64? = nil) {
            self.slot = slot
            self.tunnelId = tunnelId
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Cnis.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var interconnect: String
        public var magic: Cloudflare.NscMagicSettings
        public var bgp: CloudflareContracts16.Accounts.Cni.Cnis.Request.Create.Bgp?

        public init(account: String, interconnect: String, magic: Cloudflare.NscMagicSettings, bgp: CloudflareContracts16.Accounts.Cni.Cnis.Request.Create.Bgp? = nil) {
            self.account = account
            self.interconnect = interconnect
            self.magic = magic
            self.bgp = bgp
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Cnis.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var account: String
        public var custIp: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var interconnect: String
        public var magic: Cloudflare.NscMagicSettings
        public var p2pIp: String
        public var bgp: CloudflareContracts16.Accounts.Cni.Cnis.Request.Replace.Bgp?
        public var bgpMode: CloudflareContracts16.Accounts.Cni.Cnis.Request.Replace.BgpMode?

        public init(
            account: String,
            custIp: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            interconnect: String,
            magic: Cloudflare.NscMagicSettings,
            p2pIp: String,
            bgp: CloudflareContracts16.Accounts.Cni.Cnis.Request.Replace.Bgp? = nil,
            bgpMode: CloudflareContracts16.Accounts.Cni.Cnis.Request.Replace.BgpMode? = nil
        ) {
            self.account = account
            self.custIp = custIp
            self.id = id
            self.interconnect = interconnect
            self.magic = magic
            self.p2pIp = p2pIp
            self.bgp = bgp
            self.bgpMode = bgpMode
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Cnis.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bgp: Hashable, Sendable, JSON.Coded {
        public var customerAsn: Int32
        public var extraPrefixes: [String]
        public var md5Key: String?

        public init(customerAsn: Int32, extraPrefixes: [String], md5Key: String? = nil) {
            self.customerAsn = customerAsn
            self.extraPrefixes = extraPrefixes
            self.md5Key = md5Key
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Cnis.Request.Replace.BgpMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dynamic_route_exchange": .dynamicRouteExchange
            case "advertise_only": .advertiseOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dynamicRouteExchange: "dynamic_route_exchange"
        case .advertiseOnly: "advertise_only"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Cnis.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Bgp: Hashable, Sendable, JSON.Coded {
        public var customerAsn: Int32
        public var extraPrefixes: [String]
        public var md5Key: String?

        public init(customerAsn: Int32, extraPrefixes: [String], md5Key: String? = nil) {
            self.customerAsn = customerAsn
            self.extraPrefixes = extraPrefixes
            self.md5Key = md5Key
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Cnis.Request.Replace {
    public enum BgpMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dynamicRouteExchange
        case advertiseOnly
        case other(String)
    }
}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Loa {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Default: Default.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, icon: String) async throws(Cloudflare.Failure) -> Cloudflare.NscDefaultNameResponse
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Loa.Default: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Loa.Default.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cni/interconnects"
        \.icon
        "loa/default"
    }
}
