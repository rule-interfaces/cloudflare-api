public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts7.Accounts.Magic {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AdvancedTcpProtection: AdvancedTcpProtection.Interface, Sendable {
        public protocol Interface {
            var configs: CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection.Configs { get }
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.AdvancedTcpProtection: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Apps: Apps.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppsCollectionResponse
            func create(accountId: String, _ request: CloudflareContracts7.Accounts.Magic.Apps.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppSingleResponse
            func replace(
                accountId: String,
                accountAppId: String,
                _ request: CloudflareContracts7.Accounts.Magic.Apps.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppSingleResponse
            func update(
                accountId: String,
                accountAppId: String,
                _ request: CloudflareContracts7.Accounts.Magic.Apps.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppSingleResponse
            func delete(accountId: String, accountAppId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicAppSingleResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Apps: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.Apps.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/apps"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAppsCollectionResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAppsCollectionResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Apps.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/apps"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.Apps.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAppSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAppSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Apps.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/apps"
        \.accountAppId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.Apps.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAppSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAppSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Apps.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "magic/apps"
        \.accountAppId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.Apps.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAppSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAppSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Apps.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/apps"
        \.accountAppId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicAppSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicAppSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Apps {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var hostnames: [String]?
        public var ipSubnets: [String]?
        public var sourceSubnets: [String]?

        public init(name: String, type: String, hostnames: [String]? = nil, ipSubnets: [String]? = nil, sourceSubnets: [String]? = nil) {
            self.name = name
            self.type = type
            self.hostnames = hostnames
            self.ipSubnets = ipSubnets
            self.sourceSubnets = sourceSubnets
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var hostnames: [String]?
        public var ipSubnets: [String]?
        public var name: String?
        public var sourceSubnets: [String]?
        public var type: String?

        public init(hostnames: [String]? = nil, ipSubnets: [String]? = nil, name: String? = nil, sourceSubnets: [String]? = nil, type: String? = nil) {
            self.hostnames = hostnames
            self.ipSubnets = ipSubnets
            self.name = name
            self.sourceSubnets = sourceSubnets
            self.type = type
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Apps.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var hostnames: [String]?
        public var ipSubnets: [String]?
        public var name: String?
        public var sourceSubnets: [String]?
        public var type: String?

        public init(hostnames: [String]? = nil, ipSubnets: [String]? = nil, name: String? = nil, sourceSubnets: [String]? = nil, type: String? = nil) {
            self.hostnames = hostnames
            self.ipSubnets = ipSubnets
            self.name = name
            self.sourceSubnets = sourceSubnets
            self.type = type
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FilterProfiles: FilterProfiles.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpFilterProfilesListResponse
            func create(
                accountId: String,
                _ request: CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpFilterProfileResponse
            func get(accountId: String, profileId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpFilterProfileResponse
            func replace(
                accountId: String,
                profileId: String,
                _ request: CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpFilterProfileResponse
            func delete(accountId: String, profileId: String) async throws(Cloudflare.Failure) -> Cloudflare.MagicMagicBgpFilterProfileResponse
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles: HTTP.Interface {}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/bgp/filter_profiles"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicMagicBgpFilterProfilesListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicMagicBgpFilterProfilesListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "magic/bgp/filter_profiles"
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicMagicBgpFilterProfileResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicMagicBgpFilterProfileResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "magic/bgp/filter_profiles"
        \.profileId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicMagicBgpFilterProfileResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicMagicBgpFilterProfileResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "magic/bgp/filter_profiles"
        \.profileId
        HTTP.Body.json(CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicMagicBgpFilterProfileResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicMagicBgpFilterProfileResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "magic/bgp/filter_profiles"
        \.profileId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.MagicMagicBgpFilterProfileResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.MagicMagicBgpFilterProfileResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles {
    public enum Request {}
}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var matchAction: CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Create.MatchAction
        public var name: String
        public var targets: [String]
        public var description: String?

        public init(matchAction: CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Create.MatchAction, name: String, targets: [String], description: String? = nil) {
            self.matchAction = matchAction
            self.name = name
            self.targets = targets
            self.description = description
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var matchAction: CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Replace.MatchAction?
        public var name: String?
        public var targets: [String]?

        public init(description: String? = nil, matchAction: CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Replace.MatchAction? = nil, name: String? = nil, targets: [String]? = nil) {
            self.description = description
            self.matchAction = matchAction
            self.name = name
            self.targets = targets
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Create.MatchAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Create {
    public enum MatchAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Replace.MatchAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts7.Accounts.Magic.Bgp.FilterProfiles.Request.Replace {
    public enum MatchAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}
