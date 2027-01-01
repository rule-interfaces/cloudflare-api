public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts41.Zones.SmartShield {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Healthchecks: Healthchecks.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String, _ query: CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.SmartshieldResponseCollection
            func create(zoneId: String, _ request: CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.SmartshieldSingleHcResponse
            func get(zoneId: String, healthcheckId: String) async throws(Cloudflare.Failure) -> Cloudflare.SmartshieldSingleHcResponse
            func replace(
                zoneId: String,
                healthcheckId: String,
                _ request: CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.SmartshieldSingleHcResponse
            func update(
                zoneId: String,
                healthcheckId: String,
                _ request: CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.SmartshieldSingleHcResponse
            func delete(zoneId: String, healthcheckId: String) async throws(Cloudflare.Failure) -> Cloudflare.SmartshieldSingleHcIdResponse
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks: HTTP.Interface {}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "smart_shield/healthchecks"
        HTTP.Query.form(CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SmartshieldResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SmartshieldResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "smart_shield/healthchecks"
        HTTP.Body.json(CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SmartshieldSingleHcResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SmartshieldSingleHcResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "smart_shield/healthchecks"
        \.healthcheckId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SmartshieldSingleHcResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SmartshieldSingleHcResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "smart_shield/healthchecks"
        \.healthcheckId
        HTTP.Body.json(CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SmartshieldSingleHcResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SmartshieldSingleHcResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "smart_shield/healthchecks"
        \.healthcheckId
        HTTP.Body.json(CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SmartshieldSingleHcResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SmartshieldSingleHcResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "smart_shield/healthchecks"
        \.healthcheckId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SmartshieldSingleHcIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SmartshieldSingleHcIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks {
    public enum Request {}
}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var name: String
        public var checkRegions: [CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Create.CheckRegions]?
        public var consecutiveFails: Int64?
        public var consecutiveSuccesses: Int64?
        public var description: String?
        public var httpConfig: Cloudflare.SmartshieldHttpConfig?
        public var interval: Int64?
        public var retries: Int64?
        public var suspended: Bool?
        public var tcpConfig: Cloudflare.SmartshieldTcpConfig?
        public var timeout: Int64?
        public var type: String?

        public init(
            address: String,
            name: String,
            checkRegions: [CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Create.CheckRegions]? = nil,
            consecutiveFails: Int64? = nil,
            consecutiveSuccesses: Int64? = nil,
            description: String? = nil,
            httpConfig: Cloudflare.SmartshieldHttpConfig? = nil,
            interval: Int64? = nil,
            retries: Int64? = nil,
            suspended: Bool? = nil,
            tcpConfig: Cloudflare.SmartshieldTcpConfig? = nil,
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

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.SmartshieldHealthchecks
        public let success: CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Replace.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.SmartshieldHealthchecks) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.SmartshieldHealthchecks,
            success: CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Replace.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var name: String
        public var checkRegions: [CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Update.CheckRegions]?
        public var consecutiveFails: Int64?
        public var consecutiveSuccesses: Int64?
        public var description: String?
        public var httpConfig: Cloudflare.SmartshieldHttpConfig?
        public var interval: Int64?
        public var retries: Int64?
        public var suspended: Bool?
        public var tcpConfig: Cloudflare.SmartshieldTcpConfig?
        public var timeout: Int64?
        public var type: String?

        public init(
            address: String,
            name: String,
            checkRegions: [CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Update.CheckRegions]? = nil,
            consecutiveFails: Int64? = nil,
            consecutiveSuccesses: Int64? = nil,
            description: String? = nil,
            httpConfig: Cloudflare.SmartshieldHttpConfig? = nil,
            interval: Int64? = nil,
            retries: Int64? = nil,
            suspended: Bool? = nil,
            tcpConfig: Cloudflare.SmartshieldTcpConfig? = nil,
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

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Create.CheckRegions {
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

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Create {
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

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Replace.Success {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Update.CheckRegions {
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

extension CloudflareContracts41.Zones.SmartShield.Healthchecks.Request.Update {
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
