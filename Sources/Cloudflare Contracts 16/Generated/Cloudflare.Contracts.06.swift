public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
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

extension CloudflareContracts16.Accounts.Cni.Interconnects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Loa: Loa.Interface, Sendable {
        public protocol Interface {
            var `default`: CloudflareContracts16.Accounts.Cni.Interconnects.Loa.Default { get }
            func get(accountId: String, icon: String, _ query: CloudflareContracts16.Accounts.Cni.Interconnects.Loa.Request.GetQuery) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Loa: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Loa.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cni/interconnects"
        \.icon
        "loa"
        HTTP.Query.form(CloudflareContracts16.Accounts.Cni.Interconnects.Loa.Request.GetQuery.self)
    }
}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Loa {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Loa.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var name: String?

        public init(name: String? = nil) {
            self.name = name
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Interconnects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Status: Status.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, icon: String) async throws(Cloudflare.Failure) -> Cloudflare.NscStatusInfo
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Status: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Status.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cni/interconnects"
        \.icon
        "status"
    }
}

extension CloudflareContracts16.Accounts.Cni {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Interconnects: Interconnects.Interface, Sendable {
        public protocol Interface {
            var loa: CloudflareContracts16.Accounts.Cni.Interconnects.Loa { get }
            var status: CloudflareContracts16.Accounts.Cni.Interconnects.Status { get }
            func list(accountId: String, _ query: CloudflareContracts16.Accounts.Cni.Interconnects.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.NscInterconnectList
            func create(accountId: String, _ request: Cloudflare.NscInterconnectCreate) async throws(Cloudflare.Failure) -> Cloudflare.NscInterconnect
            func get(accountId: String, icon: String) async throws(Cloudflare.Failure) -> Cloudflare.NscInterconnect
            func delete(accountId: String, icon: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Interconnects: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Cni.Interconnects.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cni/interconnects"
        HTTP.Query.form(CloudflareContracts16.Accounts.Cni.Interconnects.Request.ListQuery.self)
    }
}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cni/interconnects"
        HTTP.Body.json(Cloudflare.NscInterconnectCreate.self)
    }
}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cni/interconnects"
        \.icon
    }
}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cni/interconnects"
        \.icon
    }
}

extension CloudflareContracts16.Accounts.Cni.Interconnects {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Cni.Interconnects.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var site: String?
        public var type: String?
        public var cursor: Int32?
        public var limit: Int64?

        public init(site: String? = nil, type: String? = nil, cursor: Int32? = nil, limit: Int64? = nil) {
            self.site = site
            self.type = type
            self.cursor = cursor
            self.limit = limit
        }
    }
}

extension CloudflareContracts16.Accounts.Cni {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.NscSettings
            func replace(accountId: String, _ request: CloudflareContracts16.Accounts.Cni.Settings.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.NscSettings
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Settings: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Cni.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cni/settings"
    }
}

extension CloudflareContracts16.Accounts.Cni.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cni/settings"
        HTTP.Body.json(CloudflareContracts16.Accounts.Cni.Settings.Request.Replace.self)
    }
}

extension CloudflareContracts16.Accounts.Cni.Settings {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Cni.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultAsn: Int32?

        public init(defaultAsn: Int32? = nil) {
            self.defaultAsn = defaultAsn
        }
    }
}

extension CloudflareContracts16.Accounts.Cni {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Slots: Slots.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts16.Accounts.Cni.Slots.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.NscSlotList
            func get(accountId: String, slot: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.NscSlotInfo
        }
    }
}

extension CloudflareContracts16.Accounts.Cni.Slots: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Cni.Slots.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cni/slots"
        HTTP.Query.form(CloudflareContracts16.Accounts.Cni.Slots.Request.ListQuery.self)
    }
}

extension CloudflareContracts16.Accounts.Cni.Slots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cni/slots"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts16.Accounts.Cni.Slots {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Cni.Slots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var addressContains: String?
        public var site: String?
        public var speed: String?
        public var occupied: Bool?
        public var cursor: Int32?
        public var limit: Int64?

        public init(addressContains: String? = nil, site: String? = nil, speed: String? = nil, occupied: Bool? = nil, cursor: Int32? = nil, limit: Int64? = nil) {
            self.addressContains = addressContains
            self.site = site
            self.speed = speed
            self.occupied = occupied
            self.cursor = cursor
            self.limit = limit
        }
    }
}
