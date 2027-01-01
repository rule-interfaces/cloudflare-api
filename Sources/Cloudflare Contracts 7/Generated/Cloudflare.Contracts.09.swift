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

extension CloudflareContracts7.Accounts.Magic.Bgp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpSettingsResponse
            func replace(accountId: String, _ request: CloudflareContracts7.Accounts.Magic.Bgp.Settings.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpSettingsResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.Settings: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.Bgp.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/bgp/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicMagicBgpSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicMagicBgpSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/bgp/settings"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.Bgp.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicMagicBgpSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicMagicBgpSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.Settings {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.Bgp.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var cloudflareAsn: UInt32?
        public var redistribute: Cloudflare.MagicUpdateBgpSettingsRedistributeSources?

        public init(cloudflareAsn: UInt32? = nil, redistribute: Cloudflare.MagicUpdateBgpSettingsRedistributeSources? = nil) {
            self.cloudflareAsn = cloudflareAsn
            self.redistribute = redistribute
        }
    }
}

extension CloudflareContracts7.Accounts.Magic {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Bgp: Bgp.Interface, Sendable {
        public protocol Interface {
            var filterProfiles: CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles { get }
            var settings: CloudflareContracts7.Accounts.Magic.Bgp.Settings { get }
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Ramps: Ramps.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, cf1SiteId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteRampsCollectionResponse
            func create(accountId: String, cf1SiteId: String, _ request: [Cloudflare.MagicCf1SiteRampBody]) async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteRampsCollectionResponse
            func get(accountId: String, cf1SiteId: String, rampId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteRampSingleResponse
            func delete(accountId: String, cf1SiteId: String, rampId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteRampSingleResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/cf1_sites"
        \.cf1SiteId
        "ramps"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicCf1SiteRampsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicCf1SiteRampsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/cf1_sites"
        \.cf1SiteId
        "ramps"
        HTTP.Body.json([Cloudflare.MagicCf1SiteRampBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicCf1SiteRampsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicCf1SiteRampsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/cf1_sites"
        \.cf1SiteId
        "ramps"
        \.rampId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicCf1SiteRampSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicCf1SiteRampSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/cf1_sites"
        \.cf1SiteId
        "ramps"
        \.rampId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicCf1SiteRampSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicCf1SiteRampSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cf1Sites: Cf1Sites.Interface, Sendable {
        public protocol Interface {
            var ramps: CloudflareContracts7.Accounts.Magic.Cf1Sites.Ramps { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SitesCollectionResponse
            func create(accountId: String, _ request: [Cloudflare.MagicCf1Site]) async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SitesCollectionResponse
            func get(accountId: String, cf1SiteId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteSingleResponse
            func update(
                accountId: String,
                cf1SiteId: String,
                _ request: CloudflareContracts7.Accounts.Magic.Cf1Sites.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteSingleResponse
            func delete(accountId: String, cf1SiteId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicCf1SiteSingleResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/cf1_sites"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicCf1SitesCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicCf1SitesCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/cf1_sites"
        HTTP.Body.json([Cloudflare.MagicCf1Site].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicCf1SitesCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicCf1SitesCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/cf1_sites"
        \.cf1SiteId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicCf1SiteSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicCf1SiteSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/cf1_sites"
        \.cf1SiteId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.Cf1Sites.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicCf1SiteSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicCf1SiteSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/cf1_sites"
        \.cf1SiteId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicCf1SiteSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicCf1SiteSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.Cf1Sites.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var location: Cloudflare.MagicCf1SiteLocation?
        public var name: String?

        public init(description: String? = nil, location: Cloudflare.MagicCf1SiteLocation? = nil, name: String? = nil) {
            self.description = description
            self.location = location
            self.name = name
        }
    }
}
