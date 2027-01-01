public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_2
public import Cloudflare_Types_7
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts38.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FraudDetection: FraudDetection.Interface, Sendable {
        public protocol Interface {
            var settings: CloudflareContracts38.Zones.FraudDetection.Settings { get }
        }
    }
}

extension CloudflareContracts38.Zones.FraudDetection: HTTP.Interface {}

extension CloudflareContracts38.Zones.Healthchecks {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String, _ request: CloudflareContracts38.Zones.Healthchecks.Preview.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.HealthchecksSingleResponse
            func get(zoneId: String, healthcheckId: String) async throws(Cloudflare.Failure) -> Cloudflare.HealthchecksSingleResponse
            func delete(zoneId: String, healthcheckId: String) async throws(Cloudflare.Failure) -> Cloudflare.HealthchecksIdResponse
        }
    }
}

extension CloudflareContracts38.Zones.Healthchecks.Preview: HTTP.Interface {}

extension CloudflareContracts38.Zones.Healthchecks.Preview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "healthchecks/preview"
        HTTP.Body.json(CloudflareContracts38.Zones.Healthchecks.Preview.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.HealthchecksSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.HealthchecksSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Healthchecks.Preview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "healthchecks/preview"
        \.healthcheckId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.HealthchecksSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.HealthchecksSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Healthchecks.Preview.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "healthchecks/preview"
        \.healthcheckId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.HealthchecksIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.HealthchecksIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Healthchecks.Preview {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Healthchecks.Preview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var name: String
        public var checkRegions: [CloudflareContracts38.Zones.Healthchecks.Preview.Request.Create.CheckRegions]?
        public var consecutiveFails: Int64?
        public var consecutiveSuccesses: Int64?
        public var description: String?
        public var httpConfig: Cloudflare.HealthchecksHttpConfig?
        public var interval: Int64?
        public var retries: Int64?
        public var suspended: Bool?
        public var tcpConfig: Cloudflare.HealthchecksTcpConfig?
        public var timeout: Int64?
        public var type: String?

        public init(
            address: String,
            name: String,
            checkRegions: [CloudflareContracts38.Zones.Healthchecks.Preview.Request.Create.CheckRegions]? = nil,
            consecutiveFails: Int64? = nil,
            consecutiveSuccesses: Int64? = nil,
            description: String? = nil,
            httpConfig: Cloudflare.HealthchecksHttpConfig? = nil,
            interval: Int64? = nil,
            retries: Int64? = nil,
            suspended: Bool? = nil,
            tcpConfig: Cloudflare.HealthchecksTcpConfig? = nil,
            timeout: Int64? = nil,
            type: String? = nil
        ) {
            self.address = address
            self.name = name
            self.checkRegions = checkRegions
            self.consecutiveFails = consecutiveFails
            self.consecutiveSuccesses = consecutiveSuccesses
            self.description = description
            self.httpConfig = httpConfig
            self.interval = interval
            self.retries = retries
            self.suspended = suspended
            self.tcpConfig = tcpConfig
            self.timeout = timeout
            self.type = type
        }
    }
}

extension CloudflareContracts38.Zones.Healthchecks.Preview.Request.Create.CheckRegions {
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
            case "IN": .`in`
            case "SEAS": .seas
            case "NEAS": .neas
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
        case .`in`: "IN"
        case .seas: "SEAS"
        case .neas: "NEAS"
        case .allRegions: "ALL_REGIONS"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.Healthchecks.Preview.Request.Create {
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
        case `in`
        case seas
        case neas
        case allRegions
        case other(String)
    }
}
