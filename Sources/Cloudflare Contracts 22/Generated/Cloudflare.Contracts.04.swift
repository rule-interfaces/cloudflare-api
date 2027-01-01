public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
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

extension CloudflareContracts22.Accounts.LoadBalancers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pools: Pools.Interface, Sendable {
        public protocol Interface {
            var health: CloudflareContracts22.Accounts.LoadBalancers.Pools.Health { get }
            var references: CloudflareContracts22.Accounts.LoadBalancers.Pools.References { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasResponseCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasSingleResponse
            func update(
                accountId: String,
                _ query: CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdQuery2,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasResponseCollection
            func get(accountId: String, poolId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasSingleResponse
            func replace(
                accountId: String,
                poolId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasSingleResponse
            func update(
                accountId: String,
                poolId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasSingleResponse
            func delete(accountId: String, poolId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingSchemasIdResponse
            func preview(
                accountId: String,
                poolId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Preview
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPreviewResponse
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools: HTTP.Interface {}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/pools"
        HTTP.Query.form(CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "load_balancers/pools"
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.UpdateAccountIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "load_balancers/pools"
        HTTP.Query.form(CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdQuery2.self)
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/pools"
        \.poolId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "load_balancers/pools"
        \.poolId
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.UpdateAccountIdPoolId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "load_balancers/pools"
        \.poolId
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingSchemasSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingSchemasSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "load_balancers/pools"
        \.poolId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingSchemasIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingSchemasIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Preview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "load_balancers/pools"
        \.poolId
        "preview"
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Preview.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingPreviewResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingPreviewResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var limit: Int64?
        public var offset: Int64?
        public var monitor: String?

        public init(page: Int64? = nil, perPage: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil, monitor: String? = nil) {
            self.page = page
            self.perPage = perPage
            self.limit = limit
            self.offset = offset
            self.monitor = monitor
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var origins: [Cloudflare.LoadBalancingOrigin]
        public var checkRegions: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create.CheckRegions]?
        public var description: String?
        public var enabled: Bool?
        public var healthSources: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create.HealthSources]?
        public var latitude: Double?
        public var loadShedding: Cloudflare.LoadBalancingLoadShedding?
        public var longitude: Double?
        public var minimumOrigins: Int64?
        public var monitor: String?
        public var monitorGroup: String?
        public var networks: [String]?
        public var notificationEmail: String?
        public var notificationFilter: Cloudflare.LoadBalancingNotificationFilter?
        public var originSteering: Cloudflare.LoadBalancingOriginSteering?

        public init(
            name: String,
            origins: [Cloudflare.LoadBalancingOrigin],
            checkRegions: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create.CheckRegions]? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            healthSources: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create.HealthSources]? = nil,
            latitude: Double? = nil,
            loadShedding: Cloudflare.LoadBalancingLoadShedding? = nil,
            longitude: Double? = nil,
            minimumOrigins: Int64? = nil,
            monitor: String? = nil,
            monitorGroup: String? = nil,
            networks: [String]? = nil,
            notificationEmail: String? = nil,
            notificationFilter: Cloudflare.LoadBalancingNotificationFilter? = nil,
            originSteering: Cloudflare.LoadBalancingOriginSteering? = nil
        ) {
            self.name = name
            self.origins = origins
            self.checkRegions = checkRegions
            self.description = description
            self.enabled = enabled
            self.healthSources = healthSources
            self.latitude = latitude
            self.loadShedding = loadShedding
            self.longitude = longitude
            self.minimumOrigins = minimumOrigins
            self.monitor = monitor
            self.monitorGroup = monitorGroup
            self.networks = networks
            self.notificationEmail = notificationEmail
            self.notificationFilter = notificationFilter
            self.originSteering = originSteering
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateAccountIdQuery2: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var limit: Int64?
        public var offset: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.page = page
            self.perPage = perPage
            self.limit = limit
            self.offset = offset
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdQuery: Hashable, Sendable, JSON.Coded {
        public var notificationEmail: String?

        public init(notificationEmail: String? = nil) {
            self.notificationEmail = notificationEmail
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var origins: [Cloudflare.LoadBalancingOrigin]
        public var checkRegions: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace.CheckRegions]?
        public var description: String?
        public var disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var healthSources: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace.HealthSources]?
        public var latitude: Double?
        public var loadShedding: Cloudflare.LoadBalancingLoadShedding?
        public var longitude: Double?
        public var minimumOrigins: Int64?
        public var monitor: String?
        public var monitorGroup: String?
        public var networks: [String]?
        public var notificationEmail: String?
        public var notificationFilter: Cloudflare.LoadBalancingNotificationFilter?
        public var originSteering: Cloudflare.LoadBalancingOriginSteering?

        public init(
            name: String,
            origins: [Cloudflare.LoadBalancingOrigin],
            checkRegions: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace.CheckRegions]? = nil,
            description: String? = nil,
            disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            healthSources: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace.HealthSources]? = nil,
            latitude: Double? = nil,
            loadShedding: Cloudflare.LoadBalancingLoadShedding? = nil,
            longitude: Double? = nil,
            minimumOrigins: Int64? = nil,
            monitor: String? = nil,
            monitorGroup: String? = nil,
            networks: [String]? = nil,
            notificationEmail: String? = nil,
            notificationFilter: Cloudflare.LoadBalancingNotificationFilter? = nil,
            originSteering: Cloudflare.LoadBalancingOriginSteering? = nil
        ) {
            self.name = name
            self.origins = origins
            self.checkRegions = checkRegions
            self.description = description
            self.disabledAt = disabledAt
            self.enabled = enabled
            self.healthSources = healthSources
            self.latitude = latitude
            self.loadShedding = loadShedding
            self.longitude = longitude
            self.minimumOrigins = minimumOrigins
            self.monitor = monitor
            self.monitorGroup = monitorGroup
            self.networks = networks
            self.notificationEmail = notificationEmail
            self.notificationFilter = notificationFilter
            self.originSteering = originSteering
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAccountIdPoolId: Hashable, Sendable, JSON.Coded {
        public var checkRegions: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId.CheckRegions]?
        public var description: String?
        public var disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var healthSources: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId.HealthSources]?
        public var latitude: Double?
        public var loadShedding: Cloudflare.LoadBalancingLoadShedding?
        public var longitude: Double?
        public var minimumOrigins: Int64?
        public var monitor: String?
        public var monitorGroup: String?
        public var name: String?
        public var networks: [String]?
        public var notificationEmail: String?
        public var notificationFilter: Cloudflare.LoadBalancingNotificationFilter?
        public var originSteering: Cloudflare.LoadBalancingOriginSteering?
        public var origins: [Cloudflare.LoadBalancingOrigin]?

        public init(
            checkRegions: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId.CheckRegions]? = nil,
            description: String? = nil,
            disabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            healthSources: [CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId.HealthSources]? = nil,
            latitude: Double? = nil,
            loadShedding: Cloudflare.LoadBalancingLoadShedding? = nil,
            longitude: Double? = nil,
            minimumOrigins: Int64? = nil,
            monitor: String? = nil,
            monitorGroup: String? = nil,
            name: String? = nil,
            networks: [String]? = nil,
            notificationEmail: String? = nil,
            notificationFilter: Cloudflare.LoadBalancingNotificationFilter? = nil,
            originSteering: Cloudflare.LoadBalancingOriginSteering? = nil,
            origins: [Cloudflare.LoadBalancingOrigin]? = nil
        ) {
            self.checkRegions = checkRegions
            self.description = description
            self.disabledAt = disabledAt
            self.enabled = enabled
            self.healthSources = healthSources
            self.latitude = latitude
            self.loadShedding = loadShedding
            self.longitude = longitude
            self.minimumOrigins = minimumOrigins
            self.monitor = monitor
            self.monitorGroup = monitorGroup
            self.name = name
            self.networks = networks
            self.notificationEmail = notificationEmail
            self.notificationFilter = notificationFilter
            self.originSteering = originSteering
            self.origins = origins
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Preview: Hashable, Sendable, JSON.Coded {
        public var allowInsecure: Bool?
        public var consecutiveDown: Int64?
        public var consecutiveUp: Int64?
        public var description: String?
        public var expectedBody: String?
        public var expectedCodes: String?
        public var followRedirects: Bool?
        public var header: [String: [String]]?
        public var interval: Int64?
        public var method: String?
        public var path: String?
        public var port: Int64?
        public var probeZone: String?
        public var retries: Int64?
        public var timeout: Int64?
        public var type: CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Preview.TypeValue?

        public init(
            allowInsecure: Bool? = nil,
            consecutiveDown: Int64? = nil,
            consecutiveUp: Int64? = nil,
            description: String? = nil,
            expectedBody: String? = nil,
            expectedCodes: String? = nil,
            followRedirects: Bool? = nil,
            header: [String: [String]]? = nil,
            interval: Int64? = nil,
            method: String? = nil,
            path: String? = nil,
            port: Int64? = nil,
            probeZone: String? = nil,
            retries: Int64? = nil,
            timeout: Int64? = nil,
            type: CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Preview.TypeValue? = nil
        ) {
            self.allowInsecure = allowInsecure
            self.consecutiveDown = consecutiveDown
            self.consecutiveUp = consecutiveUp
            self.description = description
            self.expectedBody = expectedBody
            self.expectedCodes = expectedCodes
            self.followRedirects = followRedirects
            self.header = header
            self.interval = interval
            self.method = method
            self.path = path
            self.port = port
            self.probeZone = probeZone
            self.retries = retries
            self.timeout = timeout
            self.type = type
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create.CheckRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WNAM": .wnam
            case "ENAM": .enam
            case "WEU": .weu
            case "EEU": .eeu
            case "NSAM": .nsam
            case "SSAM": .ssam
            case "OC": .oc
            case "ME": .me
            case "NAF": .naf
            case "SAF": .saf
            case "SAS": .sas
            case "SEAS": .seas
            case "NEAS": .neas
            case "CHINA": .china
            case "ALL_REGIONS": .allRegions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wnam: "WNAM"
        case .enam: "ENAM"
        case .weu: "WEU"
        case .eeu: "EEU"
        case .nsam: "NSAM"
        case .ssam: "SSAM"
        case .oc: "OC"
        case .me: "ME"
        case .naf: "NAF"
        case .saf: "SAF"
        case .sas: "SAS"
        case .seas: "SEAS"
        case .neas: "NEAS"
        case .china: "CHINA"
        case .allRegions: "ALL_REGIONS"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create.HealthSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "regional": .regional
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .regional: "regional"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create {
    public enum CheckRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wnam
        case enam
        case weu
        case eeu
        case nsam
        case ssam
        case oc
        case me
        case naf
        case saf
        case sas
        case seas
        case neas
        case china
        case allRegions
        case other(String)
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Create {
    public enum HealthSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case regional
        case global
        case other(String)
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace.CheckRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WNAM": .wnam
            case "ENAM": .enam
            case "WEU": .weu
            case "EEU": .eeu
            case "NSAM": .nsam
            case "SSAM": .ssam
            case "OC": .oc
            case "ME": .me
            case "NAF": .naf
            case "SAF": .saf
            case "SAS": .sas
            case "SEAS": .seas
            case "NEAS": .neas
            case "CHINA": .china
            case "ALL_REGIONS": .allRegions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wnam: "WNAM"
        case .enam: "ENAM"
        case .weu: "WEU"
        case .eeu: "EEU"
        case .nsam: "NSAM"
        case .ssam: "SSAM"
        case .oc: "OC"
        case .me: "ME"
        case .naf: "NAF"
        case .saf: "SAF"
        case .sas: "SAS"
        case .seas: "SEAS"
        case .neas: "NEAS"
        case .china: "CHINA"
        case .allRegions: "ALL_REGIONS"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace.HealthSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "regional": .regional
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .regional: "regional"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace {
    public enum CheckRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wnam
        case enam
        case weu
        case eeu
        case nsam
        case ssam
        case oc
        case me
        case naf
        case saf
        case sas
        case seas
        case neas
        case china
        case allRegions
        case other(String)
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Replace {
    public enum HealthSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case regional
        case global
        case other(String)
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId.CheckRegions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "WNAM": .wnam
            case "ENAM": .enam
            case "WEU": .weu
            case "EEU": .eeu
            case "NSAM": .nsam
            case "SSAM": .ssam
            case "OC": .oc
            case "ME": .me
            case "NAF": .naf
            case "SAF": .saf
            case "SAS": .sas
            case "SEAS": .seas
            case "NEAS": .neas
            case "CHINA": .china
            case "ALL_REGIONS": .allRegions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wnam: "WNAM"
        case .enam: "ENAM"
        case .weu: "WEU"
        case .eeu: "EEU"
        case .nsam: "NSAM"
        case .ssam: "SSAM"
        case .oc: "OC"
        case .me: "ME"
        case .naf: "NAF"
        case .saf: "SAF"
        case .sas: "SAS"
        case .seas: "SEAS"
        case .neas: "NEAS"
        case .china: "CHINA"
        case .allRegions: "ALL_REGIONS"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId.HealthSources {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "regional": .regional
            case "global": .global
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .regional: "regional"
        case .global: "global"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId {
    public enum CheckRegions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wnam
        case enam
        case weu
        case eeu
        case nsam
        case ssam
        case oc
        case me
        case naf
        case saf
        case sas
        case seas
        case neas
        case china
        case allRegions
        case other(String)
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.UpdateAccountIdPoolId {
    public enum HealthSources: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case regional
        case global
        case other(String)
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Preview.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "https": .https
            case "tcp": .tcp
            case "udp_icmp": .udpIcmp
            case "icmp_ping": .icmpPing
            case "smtp": .smtp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .https: "https"
        case .tcp: "tcp"
        case .udpIcmp: "udp_icmp"
        case .icmpPing: "icmp_ping"
        case .smtp: "smtp"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Pools.Request.Preview {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case https
        case tcp
        case udpIcmp
        case icmpPing
        case smtp
        case other(String)
    }
}
