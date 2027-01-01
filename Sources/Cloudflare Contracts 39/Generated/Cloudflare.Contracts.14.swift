public import Cloudflare_Namespace
public import Cloudflare_Types
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RateLimits: RateLimits.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, _ query: CloudflareContracts39.Zones.RateLimits.Request.GetZoneIdQuery) async throws(Cloudflare.Failure)
            func create(zoneId: String, _ request: CloudflareContracts39.Zones.RateLimits.Request.Create) async throws(Cloudflare.Failure)
            func get(zoneId: String, rateLimitId: String) async throws(Cloudflare.Failure)
            func replace(zoneId: String, rateLimitId: String, _ request: CloudflareContracts39.Zones.RateLimits.Request.Replace) async throws(Cloudflare.Failure)
            func delete(zoneId: String, rateLimitId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits: HTTP.Interface {}

extension CloudflareContracts39.Zones.RateLimits.GetZoneIdQuery: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "rate_limits"
        HTTP.Query.form(CloudflareContracts39.Zones.RateLimits.Request.GetZoneIdQuery.self)
    }
}

extension CloudflareContracts39.Zones.RateLimits.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "rate_limits"
        HTTP.Body.json(CloudflareContracts39.Zones.RateLimits.Request.Create.self)
    }
}

extension CloudflareContracts39.Zones.RateLimits.GetZoneIdRateLimitId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "rate_limits"
        \.rateLimitId
    }
}

extension CloudflareContracts39.Zones.RateLimits.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "rate_limits"
        \.rateLimitId
        HTTP.Body.json(CloudflareContracts39.Zones.RateLimits.Request.Replace.self)
    }
}

extension CloudflareContracts39.Zones.RateLimits.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "rate_limits"
        \.rateLimitId
    }
}

extension CloudflareContracts39.Zones.RateLimits {
    public enum Request {}
}

extension CloudflareContracts39.Zones.RateLimits.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetZoneIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts39.Zones.RateLimits.Request.Create.Action
        public var match: CloudflareContracts39.Zones.RateLimits.Request.Create.Match
        public var period: Int64
        public var threshold: Double

        public init(action: CloudflareContracts39.Zones.RateLimits.Request.Create.Action, match: CloudflareContracts39.Zones.RateLimits.Request.Create.Match, period: Int64, threshold: Double) {
            self.action = action
            self.match = match
            self.period = period
            self.threshold = threshold
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts39.Zones.RateLimits.Request.Replace.Action
        public var match: CloudflareContracts39.Zones.RateLimits.Request.Replace.Match
        public var period: Int64
        public var threshold: Double

        public init(action: CloudflareContracts39.Zones.RateLimits.Request.Replace.Action, match: CloudflareContracts39.Zones.RateLimits.Request.Replace.Match, period: Int64, threshold: Double) {
            self.action = action
            self.match = match
            self.period = period
            self.threshold = threshold
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Create.Action.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simulate": .simulate
            case "ban": .ban
            case "challenge": .challenge
            case "js_challenge": .jsChallenge
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simulate: "simulate"
        case .ban: "ban"
        case .challenge: "challenge"
        case .jsChallenge: "js_challenge"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Create.Action {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simulate
        case ban
        case challenge
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Create.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var contentType: String?

        public init(body: String? = nil, contentType: String? = nil) {
            self.body = body
            self.contentType = contentType
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Headers.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ne": .ne
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ne: "ne"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Headers {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ne
        case other(String)
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Request.Methods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "DELETE": .delete
            case "PATCH": .patch
            case "HEAD": .head
            case "_ALL_": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .delete: "DELETE"
        case .patch: "PATCH"
        case .head: "HEAD"
        case .all: "_ALL_"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Request {
    public enum Methods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case head
        case all
        case other(String)
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Create.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var op: CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Headers.Op?
        public var value: String?

        public init(name: String? = nil, op: CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Headers.Op? = nil, value: String? = nil) {
            self.name = name
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Create.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public var methods: [CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Request.Methods]?
        public var schemes: [String]?
        public var url: String?

        public init(methods: [CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Request.Methods]? = nil, schemes: [String]? = nil, url: String? = nil) {
            self.methods = methods
            self.schemes = schemes
            self.url = url
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Create.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var originTraffic: Bool?

        public init(originTraffic: Bool? = nil) {
            self.originTraffic = originTraffic
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mode: CloudflareContracts39.Zones.RateLimits.Request.Create.Action.Mode?
        public var response: CloudflareContracts39.Zones.RateLimits.Request.Create.Action.Response?
        public var timeout: Int64?

        public init(
            mode: CloudflareContracts39.Zones.RateLimits.Request.Create.Action.Mode? = nil,
            response: CloudflareContracts39.Zones.RateLimits.Request.Create.Action.Response? = nil,
            timeout: Int64? = nil
        ) {
            self.mode = mode
            self.response = response
            self.timeout = timeout
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var headers: [CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Headers]?
        public var request: CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Request?
        public var response: CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Response?

        public init(
            headers: [CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Headers]? = nil,
            request: CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Request? = nil,
            response: CloudflareContracts39.Zones.RateLimits.Request.Create.Match.Response? = nil
        ) {
            self.headers = headers
            self.request = request
            self.response = response
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Replace.Action.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simulate": .simulate
            case "ban": .ban
            case "challenge": .challenge
            case "js_challenge": .jsChallenge
            case "managed_challenge": .managedChallenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simulate: "simulate"
        case .ban: "ban"
        case .challenge: "challenge"
        case .jsChallenge: "js_challenge"
        case .managedChallenge: "managed_challenge"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Replace.Action {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simulate
        case ban
        case challenge
        case jsChallenge
        case managedChallenge
        case other(String)
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Replace.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var body: String?
        public var contentType: String?

        public init(body: String? = nil, contentType: String? = nil) {
            self.body = body
            self.contentType = contentType
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Headers.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "ne": .ne
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .ne: "ne"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Headers {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case ne
        case other(String)
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Request.Methods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "PUT": .put
            case "DELETE": .delete
            case "PATCH": .patch
            case "HEAD": .head
            case "_ALL_": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .put: "PUT"
        case .delete: "DELETE"
        case .patch: "PATCH"
        case .head: "HEAD"
        case .all: "_ALL_"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Request {
    public enum Methods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case put
        case delete
        case patch
        case head
        case all
        case other(String)
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Replace.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var op: CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Headers.Op?
        public var value: String?

        public init(name: String? = nil, op: CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Headers.Op? = nil, value: String? = nil) {
            self.name = name
            self.op = op
            self.value = value
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Replace.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Request: Hashable, Sendable, JSON.Coded {
        public var methods: [CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Request.Methods]?
        public var schemes: [String]?
        public var url: String?

        public init(methods: [CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Request.Methods]? = nil, schemes: [String]? = nil, url: String? = nil) {
            self.methods = methods
            self.schemes = schemes
            self.url = url
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Replace.Match {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Response: Hashable, Sendable, JSON.Coded {
        public var originTraffic: Bool?

        public init(originTraffic: Bool? = nil) {
            self.originTraffic = originTraffic
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var mode: CloudflareContracts39.Zones.RateLimits.Request.Replace.Action.Mode?
        public var response: CloudflareContracts39.Zones.RateLimits.Request.Replace.Action.Response?
        public var timeout: Int64?

        public init(
            mode: CloudflareContracts39.Zones.RateLimits.Request.Replace.Action.Mode? = nil,
            response: CloudflareContracts39.Zones.RateLimits.Request.Replace.Action.Response? = nil,
            timeout: Int64? = nil
        ) {
            self.mode = mode
            self.response = response
            self.timeout = timeout
        }
    }
}

extension CloudflareContracts39.Zones.RateLimits.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Match: Hashable, Sendable, JSON.Coded {
        public var headers: [CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Headers]?
        public var request: CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Request?
        public var response: CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Response?

        public init(
            headers: [CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Headers]? = nil,
            request: CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Request? = nil,
            response: CloudflareContracts39.Zones.RateLimits.Request.Replace.Match.Response? = nil
        ) {
            self.headers = headers
            self.request = request
            self.response = response
        }
    }
}
