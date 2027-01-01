public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_7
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

extension CloudflareContracts22.Accounts.LoadBalancers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Monitors: Monitors.Interface, Sendable {
        public protocol Interface {
            var references: CloudflareContracts22.Accounts.LoadBalancers.Monitors.References { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseSingle
            func get(accountId: String, monitorId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseSingle
            func replace(
                accountId: String,
                monitorId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseSingle
            func update(
                accountId: String,
                monitorId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorResponseSingle
            func delete(accountId: String, monitorId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingIdResponse
            func preview(
                accountId: String,
                monitorId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Preview
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPreviewResponse
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors: HTTP.Interface {}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitors"
        HTTP.Query.form(CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitors"
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitors"
        \.monitorId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitors"
        \.monitorId
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitors"
        \.monitorId
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitors"
        \.monitorId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingIdResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingIdResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Preview: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitors"
        \.monitorId
        "preview"
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Preview.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingPreviewResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingPreviewResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var type: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Create.TypeValue?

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
            type: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Create.TypeValue? = nil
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

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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
        public var type: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Replace.TypeValue?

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
            type: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Replace.TypeValue? = nil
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

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
        public var type: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Update.TypeValue?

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
            type: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Update.TypeValue? = nil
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

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request {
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
        public var type: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Preview.TypeValue?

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
            type: CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Preview.TypeValue? = nil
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

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Create.TypeValue {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Create {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Replace.TypeValue {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Replace {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Update.TypeValue {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Update {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Preview.TypeValue {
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

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.Request.Preview {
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
