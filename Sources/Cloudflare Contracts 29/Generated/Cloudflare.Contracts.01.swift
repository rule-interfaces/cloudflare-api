public import Cloudflare_Namespace
public import Cloudflare_Types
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

extension CloudflareContracts29.Accounts.Teamnet.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ip: Ip.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                ip: String,
                _ query: CloudflareContracts29.Accounts.Teamnet.Routes.Ip.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTeamnetResponseSingle
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Ip: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Ip.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "teamnet/routes/ip"
        \.ip
        HTTP.Query.form(CloudflareContracts29.Accounts.Teamnet.Routes.Ip.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelTeamnetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelTeamnetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Ip {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Ip.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var defaultVirtualNetworkFallback: Bool?

        public init(virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, defaultVirtualNetworkFallback: Bool? = nil) {
            self.virtualNetworkId = virtualNetworkId
            self.defaultVirtualNetworkFallback = defaultVirtualNetworkFallback
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Network: Network.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                ipNetworkEncoded: String,
                _ request: CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle
            func update(accountId: String, ipNetworkEncoded: String) async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle
            func delete(
                accountId: String,
                ipNetworkEncoded: String,
                _ query: CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Network: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Network.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "teamnet/routes/network"
        \.ipNetworkEncoded
        HTTP.Body.json(CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelRouteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelRouteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Network.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "teamnet/routes/network"
        \.ipNetworkEncoded
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelRouteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelRouteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Network.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "teamnet/routes/network"
        \.ipNetworkEncoded
        HTTP.Query.form(CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request.DeleteQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelRouteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelRouteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Network {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var comment: String?
        public var virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, comment: String? = nil, virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.tunnelId = tunnelId
            self.comment = comment
            self.virtualNetworkId = virtualNetworkId
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var tunType: CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request.DeleteQuery.TunType?
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            tunType: CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request.DeleteQuery.TunType? = nil,
            tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.virtualNetworkId = virtualNetworkId
            self.tunType = tunType
            self.tunnelId = tunnelId
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request.DeleteQuery.TunType {
    public var description: String { rawValue }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Network.Request.DeleteQuery {
    public enum TunType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cfdTunnel = "cfd_tunnel"
        case warpConnector = "warp_connector"
        case warp
        case magic
        case ipSec = "ip_sec"
        case gre
        case cni
    }
}

extension CloudflareContracts29.Accounts.Teamnet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routes: Routes.Interface, Sendable {
        public protocol Interface {
            var ip: CloudflareContracts29.Accounts.Teamnet.Routes.Ip { get }
            var network: CloudflareContracts29.Accounts.Teamnet.Routes.Network { get }
            func list(accountId: String, _ query: CloudflareContracts29.Accounts.Teamnet.Routes.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTeamnetResponseCollection
            func create(accountId: String, _ request: CloudflareContracts29.Accounts.Teamnet.Routes.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle
            func get(accountId: String, routeId: String) async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle
            func update(
                accountId: String,
                routeId: String,
                _ request: CloudflareContracts29.Accounts.Teamnet.Routes.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle
            func delete(accountId: String, routeId: String) async throws(Cloudflare.Failure) -> Cloudflare.TunnelRouteResponseSingle
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Teamnet.Routes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "teamnet/routes"
        HTTP.Query.form(CloudflareContracts29.Accounts.Teamnet.Routes.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelTeamnetResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelTeamnetResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "teamnet/routes"
        HTTP.Body.json(CloudflareContracts29.Accounts.Teamnet.Routes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelRouteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelRouteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "teamnet/routes"
        \.routeId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelRouteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelRouteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "teamnet/routes"
        \.routeId
        HTTP.Body.json(CloudflareContracts29.Accounts.Teamnet.Routes.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelRouteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelRouteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "teamnet/routes"
        \.routeId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelRouteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelRouteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var comment: String?
        public var isDeleted: Bool?
        public var networkSubset: String?
        public var networkSuperset: String?
        public var existedAt: String?
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var routeId: String?
        public var tunTypes: [CloudflareContracts29.Accounts.Teamnet.Routes.Request.ListQuery.TunTypes]?
        public var virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var perPage: Int64?
        public var page: Double?

        public init(
            comment: String? = nil,
            isDeleted: Bool? = nil,
            networkSubset: String? = nil,
            networkSuperset: String? = nil,
            existedAt: String? = nil,
            tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            routeId: String? = nil,
            tunTypes: [CloudflareContracts29.Accounts.Teamnet.Routes.Request.ListQuery.TunTypes]? = nil,
            virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            perPage: Int64? = nil,
            page: Double? = nil
        ) {
            self.comment = comment
            self.isDeleted = isDeleted
            self.networkSubset = networkSubset
            self.networkSuperset = networkSuperset
            self.existedAt = existedAt
            self.tunnelId = tunnelId
            self.routeId = routeId
            self.tunTypes = tunTypes
            self.virtualNetworkId = virtualNetworkId
            self.perPage = perPage
            self.page = page
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var network: String
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var comment: String?
        public var virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(network: String, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, comment: String? = nil, virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.network = network
            self.tunnelId = tunnelId
            self.comment = comment
            self.virtualNetworkId = virtualNetworkId
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var network: String?
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(comment: String? = nil, network: String? = nil, tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.comment = comment
            self.network = network
            self.tunnelId = tunnelId
            self.virtualNetworkId = virtualNetworkId
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Request.ListQuery.TunTypes {
    public var description: String { rawValue }
}

extension CloudflareContracts29.Accounts.Teamnet.Routes.Request.ListQuery {
    public enum TunTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cfdTunnel = "cfd_tunnel"
        case warpConnector = "warp_connector"
        case warp
        case magic
        case ipSec = "ip_sec"
        case gre
        case cni
    }
}

extension CloudflareContracts29.Accounts.Teamnet {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct VirtualNetworks: VirtualNetworks.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.TunnelVnetResponseCollection
            func create(accountId: String, _ request: CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.TunnelVnetResponseSingle
            func get(accountId: String, virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelVnetResponseSingle
            func update(
                accountId: String,
                virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelVnetResponseSingle
            func delete(accountId: String, virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.TunnelVnetResponseSingle
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet.VirtualNetworks: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "teamnet/virtual_networks"
        HTTP.Query.form(CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelVnetResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelVnetResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "teamnet/virtual_networks"
        HTTP.Body.json(CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelVnetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelVnetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "teamnet/virtual_networks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelVnetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelVnetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "teamnet/virtual_networks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelVnetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelVnetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "teamnet/virtual_networks"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelVnetResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelVnetResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Teamnet.VirtualNetworks {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var name: String?
        public var isDefault: Bool?
        public var isDefaultNetwork: Bool?
        public var isDeleted: Bool?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            name: String? = nil,
            isDefault: Bool? = nil,
            isDefaultNetwork: Bool? = nil,
            isDeleted: Bool? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.id = id
            self.name = name
            self.isDefault = isDefault
            self.isDefaultNetwork = isDefaultNetwork
            self.isDeleted = isDeleted
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var comment: String?
        public var isDefault: Bool?
        public var isDefaultNetwork: Bool?

        public init(name: String, comment: String? = nil, isDefault: Bool? = nil, isDefaultNetwork: Bool? = nil) {
            self.name = name
            self.comment = comment
            self.isDefault = isDefault
            self.isDefaultNetwork = isDefaultNetwork
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet.VirtualNetworks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var comment: String?
        public var isDefaultNetwork: Bool?
        public var name: String?

        public init(comment: String? = nil, isDefaultNetwork: Bool? = nil, name: String? = nil) {
            self.comment = comment
            self.isDefaultNetwork = isDefaultNetwork
            self.name = name
        }
    }
}

extension CloudflareContracts29.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teamnet: Teamnet.Interface, Sendable {
        public protocol Interface {
            var routes: CloudflareContracts29.Accounts.Teamnet.Routes { get }
            var virtualNetworks: CloudflareContracts29.Accounts.Teamnet.VirtualNetworks { get }
        }
    }
}

extension CloudflareContracts29.Accounts.Teamnet: HTTP.Interface {}
