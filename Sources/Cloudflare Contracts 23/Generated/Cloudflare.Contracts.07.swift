public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts23.Accounts.Mnm {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var full: CloudflareContracts23.Accounts.Mnm.Config.Full { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse
            func create(accountId: String, _ request: CloudflareContracts23.Accounts.Mnm.Config.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse
            func replace(
                accountId: String,
                _ request: CloudflareContracts23.Accounts.Mnm.Config.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse
            func update(accountId: String, _ request: CloudflareContracts23.Accounts.Mnm.Config.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Config: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Mnm.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "mnm/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Config.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "mnm/config"
        HTTP.Body.json(CloudflareContracts23.Accounts.Mnm.Config.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Config.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "mnm/config"
        HTTP.Body.json(CloudflareContracts23.Accounts.Mnm.Config.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Config.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "mnm/config"
        HTTP.Body.json(CloudflareContracts23.Accounts.Mnm.Config.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Config.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "mnm/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmConfigSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Config {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.Mnm.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var defaultSampling: Double
        public var name: String
        public var routerIps: [String]?
        public var warpDevices: [Cloudflare.MagicVisibilityMnmMnmConfigWarpDevice]?

        public init(defaultSampling: Double, name: String, routerIps: [String]? = nil, warpDevices: [Cloudflare.MagicVisibilityMnmMnmConfigWarpDevice]? = nil) {
            self.defaultSampling = defaultSampling
            self.name = name
            self.routerIps = routerIps
            self.warpDevices = warpDevices
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultSampling: Double
        public var name: String
        public var routerIps: [String]?
        public var warpDevices: [Cloudflare.MagicVisibilityMnmMnmConfigWarpDevice]?

        public init(defaultSampling: Double, name: String, routerIps: [String]? = nil, warpDevices: [Cloudflare.MagicVisibilityMnmMnmConfigWarpDevice]? = nil) {
            self.defaultSampling = defaultSampling
            self.name = name
            self.routerIps = routerIps
            self.warpDevices = warpDevices
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var defaultSampling: Double?
        public var name: String?
        public var routerIps: [String]?
        public var warpDevices: [Cloudflare.MagicVisibilityMnmMnmConfigWarpDevice]?

        public init(defaultSampling: Double? = nil, name: String? = nil, routerIps: [String]? = nil, warpDevices: [Cloudflare.MagicVisibilityMnmMnmConfigWarpDevice]? = nil) {
            self.defaultSampling = defaultSampling
            self.name = name
            self.routerIps = routerIps
            self.warpDevices = warpDevices
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bulk: Bulk.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: [Cloudflare.MagicVisibilityMnmMnmRuleCreate?]) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse
            func replace(accountId: String, _ request: [Cloudflare.MagicVisibilityMnmMnmRuleCreate?]) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Bulk: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Mnm.Rules.Bulk.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "mnm/rules/bulk"
        HTTP.Body.json([Cloudflare.MagicVisibilityMnmMnmRuleCreate?].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Bulk.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "mnm/rules/bulk"
        HTTP.Body.json([Cloudflare.MagicVisibilityMnmMnmRuleCreate?].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmRulesCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Advertisement: Advertisement.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String, ruleId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityMnmMnmRuleAdvertisementSingleResponse
        }
    }
}

extension CloudflareContracts23.Accounts.Mnm.Rules.Advertisement: HTTP.Interface {}

extension CloudflareContracts23.Accounts.Mnm.Rules.Advertisement.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "mnm/rules"
        \.ruleId
        "advertisement"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicVisibilityMnmMnmRuleAdvertisementSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicVisibilityMnmMnmRuleAdvertisementSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
