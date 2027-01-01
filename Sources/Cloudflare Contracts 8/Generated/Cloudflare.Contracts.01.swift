public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_7
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts8.Accounts.Magic {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Routes: Routes.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicRoutesCollectionResponse
            func create(accountId: String, _ request: CloudflareContracts8.Accounts.Magic.Routes.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.MagicCreateRouteResponse
            func replace(
                accountId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Routes.Request.ReplaceAccountIdRequest
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicMultipleRouteModifiedResponse
            func delete(
                accountId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Routes.Request.DeleteAccountIdRequest
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicMultipleRouteDeleteResponse
            func get(accountId: String, routeId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicRouteSingleResponse
            func replace(
                accountId: String,
                routeId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Routes.Request.ReplaceAccountIdRouteId
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicRouteModifiedResponse
            func delete(accountId: String, routeId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicRouteDeletedResponse
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Routes: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Magic.Routes.GetAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/routes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicRoutesCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicRoutesCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Routes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/routes"
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Routes.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicCreateRouteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicCreateRouteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Routes.ReplaceAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/routes"
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Routes.Request.ReplaceAccountIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicMultipleRouteModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicMultipleRouteModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Routes.DeleteAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/routes"
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Routes.Request.DeleteAccountIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicMultipleRouteDeleteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicMultipleRouteDeleteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Routes.GetAccountIdRouteId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/routes"
        \.routeId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicRouteSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicRouteSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Routes.ReplaceAccountIdRouteId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/routes"
        \.routeId
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Routes.Request.ReplaceAccountIdRouteId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicRouteModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicRouteModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Routes.DeleteAccountIdRouteId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/routes"
        \.routeId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicRouteDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicRouteDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Routes {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Magic.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var nexthop: String
        public var prefix: String
        public var priority: Int64
        public var description: String?
        public var scope: Cloudflare.MagicScope?
        public var weight: Int64?

        public init(nexthop: String, prefix: String, priority: Int64, description: String? = nil, scope: Cloudflare.MagicScope? = nil, weight: Int64? = nil) {
            self.nexthop = nexthop
            self.prefix = prefix
            self.priority = priority
            self.description = description
            self.scope = scope
            self.weight = weight
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceAccountIdRequest: Hashable, Sendable, JSON.Coded {
        public var routes: [Cloudflare.MagicRouteUpdateSingleRequest]

        public init(routes: [Cloudflare.MagicRouteUpdateSingleRequest]) {
            self.routes = routes
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccountIdRequest: Hashable, Sendable, JSON.Coded {
        public var routes: [Cloudflare.MagicRouteDeleteId]

        public init(routes: [Cloudflare.MagicRouteDeleteId]) {
            self.routes = routes
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Routes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceAccountIdRouteId: Hashable, Sendable, JSON.Coded {
        public var nexthop: String
        public var prefix: String
        public var priority: Int64
        public var description: String?
        public var scope: Cloudflare.MagicScope?
        public var weight: Int64?

        public init(nexthop: String, prefix: String, priority: Int64, description: String? = nil, scope: Cloudflare.MagicScope? = nil, weight: Int64? = nil) {
            self.nexthop = nexthop
            self.prefix = prefix
            self.priority = priority
            self.description = description
            self.scope = scope
            self.weight = weight
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Acls: Acls.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, siteId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicAclsCollectionResponse
            func create(
                accountId: String,
                siteId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAclSingleResponse
            func get(accountId: String, siteId: String, aclId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicAclSingleResponse
            func replace(
                accountId: String,
                siteId: String,
                aclId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAclModifiedResponse
            func update(
                accountId: String,
                siteId: String,
                aclId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAclModifiedResponse
            func delete(accountId: String, siteId: String, aclId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicAclDeletedResponse
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "acls"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAclsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAclsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "acls"
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAclSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAclSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "acls"
        \.aclId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAclSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAclSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "acls"
        \.aclId
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAclModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAclModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "acls"
        \.aclId
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAclModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAclModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "acls"
        \.aclId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAclDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAclDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("lan_1")
        public var lan1: Cloudflare.MagicLanAclConfiguration
        @Named("lan_2")
        public var lan2: Cloudflare.MagicLanAclConfiguration
        public var name: String
        public var description: String?
        public var forwardLocally: Bool?
        public var protocols: [CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Create.Protocols]?
        public var unidirectional: Bool?

        public init(
            lan1: Cloudflare.MagicLanAclConfiguration,
            lan2: Cloudflare.MagicLanAclConfiguration,
            name: String,
            description: String? = nil,
            forwardLocally: Bool? = nil,
            protocols: [CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Create.Protocols]? = nil,
            unidirectional: Bool? = nil
        ) {
            self.lan1 = lan1
            self.lan2 = lan2
            self.name = name
            self.description = description
            self.forwardLocally = forwardLocally
            self.protocols = protocols
            self.unidirectional = unidirectional
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var forwardLocally: Bool?
        @Named("lan_1")
        public var lan1: Cloudflare.MagicLanAclConfiguration?
        @Named("lan_2")
        public var lan2: Cloudflare.MagicLanAclConfiguration?
        public var name: String?
        public var protocols: [CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Replace.Protocols]?
        public var unidirectional: Bool?

        public init(
            description: String? = nil,
            forwardLocally: Bool? = nil,
            lan1: Cloudflare.MagicLanAclConfiguration? = nil,
            lan2: Cloudflare.MagicLanAclConfiguration? = nil,
            name: String? = nil,
            protocols: [CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Replace.Protocols]? = nil,
            unidirectional: Bool? = nil
        ) {
            self.description = description
            self.forwardLocally = forwardLocally
            self.lan1 = lan1
            self.lan2 = lan2
            self.name = name
            self.protocols = protocols
            self.unidirectional = unidirectional
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var forwardLocally: Bool?
        @Named("lan_1")
        public var lan1: Cloudflare.MagicLanAclConfiguration?
        @Named("lan_2")
        public var lan2: Cloudflare.MagicLanAclConfiguration?
        public var name: String?
        public var protocols: [CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Update.Protocols]?
        public var unidirectional: Bool?

        public init(
            description: String? = nil,
            forwardLocally: Bool? = nil,
            lan1: Cloudflare.MagicLanAclConfiguration? = nil,
            lan2: Cloudflare.MagicLanAclConfiguration? = nil,
            name: String? = nil,
            protocols: [CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Update.Protocols]? = nil,
            unidirectional: Bool? = nil
        ) {
            self.description = description
            self.forwardLocally = forwardLocally
            self.lan1 = lan1
            self.lan2 = lan2
            self.name = name
            self.protocols = protocols
            self.unidirectional = unidirectional
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Create.Protocols {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            case "icmp": .icmp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .icmp: "icmp"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Create {
    public enum Protocols: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case icmp
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Replace.Protocols {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            case "icmp": .icmp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .icmp: "icmp"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Replace {
    public enum Protocols: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case icmp
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Update.Protocols {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "tcp": .tcp
            case "udp": .udp
            case "icmp": .icmp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tcp: "tcp"
        case .udp: "udp"
        case .icmp: "icmp"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Acls.Request.Update {
    public enum Protocols: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tcp
        case udp
        case icmp
        case other(String)
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AppConfigs: AppConfigs.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, siteId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppConfigsCollectionResponse
            func create(
                accountId: String,
                siteId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppConfigSingleResponse
            func replace(
                accountId: String,
                siteId: String,
                appConfigId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppConfigSingleResponse
            func update(
                accountId: String,
                siteId: String,
                appConfigId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppConfigSingleResponse
            func delete(accountId: String, siteId: String, appConfigId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppConfigSingleResponse
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.AppConfigs: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "app_configs"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAppConfigsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAppConfigsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "app_configs"
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAppConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAppConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "app_configs"
        \.appConfigId
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAppConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAppConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "app_configs"
        \.appConfigId
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAppConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAppConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "app_configs"
        \.appConfigId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAppConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAppConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.AppConfigs {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var breakout: Bool?
        public var preferredWans: [String]?
        public var priority: Int64?
        public var accountAppId: String?
        public var managedAppId: String?

        public init(breakout: Bool? = nil, preferredWans: [String]? = nil, priority: Int64? = nil, accountAppId: String? = nil, managedAppId: String? = nil) {
            self.breakout = breakout
            self.preferredWans = preferredWans
            self.priority = priority
            self.accountAppId = accountAppId
            self.managedAppId = managedAppId
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var accountAppId: String?
        public var breakout: Bool?
        public var managedAppId: String?
        public var preferredWans: [String]?
        public var priority: Int64?

        public init(accountAppId: String? = nil, breakout: Bool? = nil, managedAppId: String? = nil, preferredWans: [String]? = nil, priority: Int64? = nil) {
            self.accountAppId = accountAppId
            self.breakout = breakout
            self.managedAppId = managedAppId
            self.preferredWans = preferredWans
            self.priority = priority
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.AppConfigs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var accountAppId: String?
        public var breakout: Bool?
        public var managedAppId: String?
        public var preferredWans: [String]?
        public var priority: Int64?

        public init(accountAppId: String? = nil, breakout: Bool? = nil, managedAppId: String? = nil, preferredWans: [String]? = nil, priority: Int64? = nil) {
            self.accountAppId = accountAppId
            self.breakout = breakout
            self.managedAppId = managedAppId
            self.preferredWans = preferredWans
            self.priority = priority
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lans: Lans.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, siteId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicLansCollectionResponse
            func create(
                accountId: String,
                siteId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.Lans.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicLansCollectionResponse
            func get(accountId: String, siteId: String, lanId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicLanSingleResponse
            func replace(
                accountId: String,
                siteId: String,
                lanId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.Lans.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicLanModifiedResponse
            func update(
                accountId: String,
                siteId: String,
                lanId: String,
                _ request: CloudflareContracts8.Accounts.Magic.Sites.Lans.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicLanModifiedResponse
            func delete(accountId: String, siteId: String, lanId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicLanDeletedResponse
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Lans: HTTP.Interface {}

extension CloudflareContracts8.Accounts.Magic.Sites.Lans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "lans"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicLansCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicLansCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Lans.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "lans"
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.Lans.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicLansCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicLansCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Lans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "lans"
        \.lanId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicLanSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicLanSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Lans.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "lans"
        \.lanId
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.Lans.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicLanModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicLanModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Lans.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "lans"
        \.lanId
        HTTP.Body.json(CloudflareContracts8.Accounts.Magic.Sites.Lans.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicLanModifiedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicLanModifiedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Lans.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/sites"
        \.siteId
        "lans"
        \.lanId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicLanDeletedResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicLanDeletedResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Lans {
    public enum Request {}
}

extension CloudflareContracts8.Accounts.Magic.Sites.Lans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var bondId: Int64?
        public var haLink: Bool?
        public var isBreakout: Bool?
        public var isPrioritized: Bool?
        public var name: String?
        public var nat: Cloudflare.MagicNat?
        public var physport: Int64?
        public var remoteSubnets: [Cloudflare.MagicRemoteSubnet]?
        public var routedSubnets: [Cloudflare.MagicRoutedSubnet]?
        public var staticAddressing: Cloudflare.MagicLanStaticAddressing?
        public var vlanTag: Int64?

        public init(
            bondId: Int64? = nil,
            haLink: Bool? = nil,
            isBreakout: Bool? = nil,
            isPrioritized: Bool? = nil,
            name: String? = nil,
            nat: Cloudflare.MagicNat? = nil,
            physport: Int64? = nil,
            remoteSubnets: [Cloudflare.MagicRemoteSubnet]? = nil,
            routedSubnets: [Cloudflare.MagicRoutedSubnet]? = nil,
            staticAddressing: Cloudflare.MagicLanStaticAddressing? = nil,
            vlanTag: Int64? = nil
        ) {
            self.bondId = bondId
            self.haLink = haLink
            self.isBreakout = isBreakout
            self.isPrioritized = isPrioritized
            self.name = name
            self.nat = nat
            self.physport = physport
            self.remoteSubnets = remoteSubnets
            self.routedSubnets = routedSubnets
            self.staticAddressing = staticAddressing
            self.vlanTag = vlanTag
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Lans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var bondId: Int64?
        public var haLink: Bool?
        public var isBreakout: Bool?
        public var isPrioritized: Bool?
        public var name: String?
        public var nat: Cloudflare.MagicNat?
        public var physport: Int64?
        public var remoteSubnets: [Cloudflare.MagicRemoteSubnet]?
        public var routedSubnets: [Cloudflare.MagicRoutedSubnet]?
        public var staticAddressing: Cloudflare.MagicLanStaticAddressing?
        public var vlanTag: Int64?

        public init(
            bondId: Int64? = nil,
            haLink: Bool? = nil,
            isBreakout: Bool? = nil,
            isPrioritized: Bool? = nil,
            name: String? = nil,
            nat: Cloudflare.MagicNat? = nil,
            physport: Int64? = nil,
            remoteSubnets: [Cloudflare.MagicRemoteSubnet]? = nil,
            routedSubnets: [Cloudflare.MagicRoutedSubnet]? = nil,
            staticAddressing: Cloudflare.MagicLanStaticAddressing? = nil,
            vlanTag: Int64? = nil
        ) {
            self.bondId = bondId
            self.haLink = haLink
            self.isBreakout = isBreakout
            self.isPrioritized = isPrioritized
            self.name = name
            self.nat = nat
            self.physport = physport
            self.remoteSubnets = remoteSubnets
            self.routedSubnets = routedSubnets
            self.staticAddressing = staticAddressing
            self.vlanTag = vlanTag
        }
    }
}

extension CloudflareContracts8.Accounts.Magic.Sites.Lans.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var bondId: Int64?
        public var haLink: Bool?
        public var isBreakout: Bool?
        public var isPrioritized: Bool?
        public var name: String?
        public var nat: Cloudflare.MagicNat?
        public var physport: Int64?
        public var remoteSubnets: [Cloudflare.MagicRemoteSubnet]?
        public var routedSubnets: [Cloudflare.MagicRoutedSubnet]?
        public var staticAddressing: Cloudflare.MagicLanStaticAddressing?
        public var vlanTag: Int64?

        public init(
            bondId: Int64? = nil,
            haLink: Bool? = nil,
            isBreakout: Bool? = nil,
            isPrioritized: Bool? = nil,
            name: String? = nil,
            nat: Cloudflare.MagicNat? = nil,
            physport: Int64? = nil,
            remoteSubnets: [Cloudflare.MagicRemoteSubnet]? = nil,
            routedSubnets: [Cloudflare.MagicRoutedSubnet]? = nil,
            staticAddressing: Cloudflare.MagicLanStaticAddressing? = nil,
            vlanTag: Int64? = nil
        ) {
            self.bondId = bondId
            self.haLink = haLink
            self.isBreakout = isBreakout
            self.isPrioritized = isPrioritized
            self.name = name
            self.nat = nat
            self.physport = physport
            self.remoteSubnets = remoteSubnets
            self.routedSubnets = routedSubnets
            self.staticAddressing = staticAddressing
            self.vlanTag = vlanTag
        }
    }
}
