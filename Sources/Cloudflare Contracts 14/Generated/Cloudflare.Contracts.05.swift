public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_6
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UrlInfo: UrlInfo.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.BrandProtectionApiURLInfo
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.UrlInfo: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.UrlInfo.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "brand-protection/url-info"
    }
}

extension CloudflareContracts14.Accounts.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func update(accountId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection.Verify: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrandProtection.Verify.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "brand-protection/verify"
    }
}

extension CloudflareContracts14.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BrandProtection: BrandProtection.Interface, Sendable {
        public protocol Interface {
            var alerts: CloudflareContracts14.Accounts.BrandProtection.Alerts { get }
            var brands: CloudflareContracts14.Accounts.BrandProtection.Brands { get }
            var clear: CloudflareContracts14.Accounts.BrandProtection.Clear { get }
            var domainInfo: CloudflareContracts14.Accounts.BrandProtection.DomainInfo { get }
            var logoMatches: CloudflareContracts14.Accounts.BrandProtection.LogoMatches { get }
            var logos: CloudflareContracts14.Accounts.BrandProtection.Logos { get }
            var matches: CloudflareContracts14.Accounts.BrandProtection.Matches { get }
            var queries: CloudflareContracts14.Accounts.BrandProtection.Queries { get }
            var recentSubmissions: CloudflareContracts14.Accounts.BrandProtection.RecentSubmissions { get }
            var refute: CloudflareContracts14.Accounts.BrandProtection.Refute { get }
            var scanLogo: CloudflareContracts14.Accounts.BrandProtection.ScanLogo { get }
            var scanPage: CloudflareContracts14.Accounts.BrandProtection.ScanPage { get }
            var search: CloudflareContracts14.Accounts.BrandProtection.Search { get }
            var submissionInfo: CloudflareContracts14.Accounts.BrandProtection.SubmissionInfo { get }
            var submit: CloudflareContracts14.Accounts.BrandProtection.Submit { get }
            var totalQueries: CloudflareContracts14.Accounts.BrandProtection.TotalQueries { get }
            var trackedDomains: CloudflareContracts14.Accounts.BrandProtection.TrackedDomains { get }
            var urlInfo: CloudflareContracts14.Accounts.BrandProtection.UrlInfo { get }
            var verify: CloudflareContracts14.Accounts.BrandProtection.Verify { get }
        }
    }
}

extension CloudflareContracts14.Accounts.BrandProtection: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserExtension.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Inventories: Inventories.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrexInventoriesResponse
            func get(accountId: String, registrationId: String) async throws(Cloudflare.Failure) -> Cloudflare.BrexInventoryResponse
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-extension/config/inventories"
        HTTP.Query.form(CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrexInventoriesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrexInventoriesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-extension/config/inventories"
        \.registrationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrexInventoryResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrexInventoryResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?

        public init(cursor: String? = nil, perPage: Int64? = nil) {
            self.cursor = cursor
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Search: Search.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrexExtensionEventsSearchResponse
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-extension/config/logs/extension-events/search"
        HTTP.Body.json(CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrexExtensionEventsSearchResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrexExtensionEventsSearchResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var fields: [CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search.Request.Create.Fields]?
        public var filters: [Cloudflare.BrexExtensionEventFilter]?
        @Named("includeTotal")
        public var includeTotal: Bool?
        public var limit: Int64?
        public var page: Int64?

        public init(
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            fields: [CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search.Request.Create.Fields]? = nil,
            filters: [Cloudflare.BrexExtensionEventFilter]? = nil,
            includeTotal: Bool? = nil,
            limit: Int64? = nil,
            page: Int64? = nil
        ) {
            self.from = from
            self.to = to
            self.fields = fields
            self.filters = filters
            self.includeTotal = includeTotal
            self.limit = limit
            self.page = page
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search.Request.Create.Fields {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "timestamp": .timestamp
            case "durationMs": .durationMs
            case "eventName": .eventName
            case "action": .action
            case "userEmail": .userEmail
            case "registrationId": .registrationId
            case "eventId": .eventId
            case "policyId": .policyId
            case "url": .url
            case "matchedDlpProfiles": .matchedDlpProfiles
            case "inventoryExtensionId": .inventoryExtensionId
            case "inventoryExtensionName": .inventoryExtensionName
            case "inventoryExtensionVersion": .inventoryExtensionVersion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timestamp: "timestamp"
        case .durationMs: "durationMs"
        case .eventName: "eventName"
        case .action: "action"
        case .userEmail: "userEmail"
        case .registrationId: "registrationId"
        case .eventId: "eventId"
        case .policyId: "policyId"
        case .url: "url"
        case .matchedDlpProfiles: "matchedDlpProfiles"
        case .inventoryExtensionId: "inventoryExtensionId"
        case .inventoryExtensionName: "inventoryExtensionName"
        case .inventoryExtensionVersion: "inventoryExtensionVersion"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search.Request.Create {
    public enum Fields: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timestamp
        case durationMs
        case eventName
        case action
        case userEmail
        case registrationId
        case eventId
        case policyId
        case url
        case matchedDlpProfiles
        case inventoryExtensionId
        case inventoryExtensionName
        case inventoryExtensionVersion
        case other(String)
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Timeseries: Timeseries.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.BrexExtensionEventsTimeseriesResponse
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-extension/config/logs/extension-events/timeseries"
        HTTP.Body.json(CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrexExtensionEventsTimeseriesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrexExtensionEventsTimeseriesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var filters: [Cloudflare.BrexExtensionEventFilter]?
        @Named("groupBy")
        public var groupBy: [CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries.Request.Create.GroupBy]?
        public var resolution: String?
        public var stats: [String]?

        public init(
            from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            filters: [Cloudflare.BrexExtensionEventFilter]? = nil,
            groupBy: [CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries.Request.Create.GroupBy]? = nil,
            resolution: String? = nil,
            stats: [String]? = nil
        ) {
            self.from = from
            self.to = to
            self.filters = filters
            self.groupBy = groupBy
            self.resolution = resolution
            self.stats = stats
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries.Request.Create.GroupBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eventName": .eventName
            case "action": .action
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eventName: "eventName"
        case .action: "action"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries.Request.Create {
    public enum GroupBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eventName
        case action
        case other(String)
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExtensionEvents: ExtensionEvents.Interface, Sendable {
        public protocol Interface {
            var search: CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Search { get }
            var timeseries: CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents.Timeseries { get }
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserExtension.Config {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            var extensionEvents: CloudflareContracts14.Accounts.BrowserExtension.Config.Logs.ExtensionEvents { get }
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Logs: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserExtension {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            var inventories: CloudflareContracts14.Accounts.BrowserExtension.Config.Inventories { get }
            var logs: CloudflareContracts14.Accounts.BrowserExtension.Config.Logs { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.BrexConfigResponse
            func create(accountId: String, _ request: CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.BrexConfigResponse
            func replace(accountId: String, _ request: CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.BrexConfigResponse
            func delete(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.BrexDeleteResponse
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-extension/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrexConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrexConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "browser-extension/config"
        HTTP.Body.json(CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrexConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrexConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "browser-extension/config"
        HTTP.Body.json(CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrexConfigResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrexConfigResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "browser-extension/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BrexDeleteResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BrexDeleteResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config {
    public enum Request {}
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Create.Config

        public init(config: CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Create.Config) {
            self.config = config
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var config: CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Replace.Config

        public init(config: CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Replace.Config) {
            self.config = config
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var teamName: String
        public var minExtensionVersion: String?

        public init(teamName: String, minExtensionVersion: String? = nil) {
            self.teamName = teamName
            self.minExtensionVersion = minExtensionVersion
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension.Config.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var teamName: String
        public var minExtensionVersion: String?

        public init(teamName: String, minExtensionVersion: String? = nil) {
            self.teamName = teamName
            self.minExtensionVersion = minExtensionVersion
        }
    }
}

extension CloudflareContracts14.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BrowserExtension: BrowserExtension.Interface, Sendable {
        public protocol Interface {
            var config: CloudflareContracts14.Accounts.BrowserExtension.Config { get }
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserExtension: HTTP.Interface {}
