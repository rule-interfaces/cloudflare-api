public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PayPerCrawl: PayPerCrawl.Interface, Sendable {
        public protocol Interface {
            var canBeEnabled: CloudflareContracts39.Zones.PayPerCrawl.CanBeEnabled { get }
            var configuration: CloudflareContracts39.Zones.PayPerCrawl.Configuration { get }
        }
    }
}

extension CloudflareContracts39.Zones.PayPerCrawl: HTTP.Interface {}

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Precursor: Precursor.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, _ headers: CloudflareContracts39.Zones.Precursor.Request.GetHeaders) async throws(Cloudflare.Failure) -> Cloudflare.PrecursorPrecursorConfigResponseBody
            func replace(
                zoneId: String,
                _ headers: CloudflareContracts39.Zones.Precursor.Request.ReplaceHeaders,
                _ request: CloudflareContracts39.Zones.Precursor.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.PrecursorPrecursorConfigResponseBody
        }
    }
}

extension CloudflareContracts39.Zones.Precursor: HTTP.Interface {}

extension CloudflareContracts39.Zones.Precursor.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "precursor"
        HTTP.Header.record(CloudflareContracts39.Zones.Precursor.Request.GetHeaders.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PrecursorPrecursorConfigResponseBody.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PrecursorPrecursorConfigResponseBody.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Precursor.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "precursor"
        HTTP.Header.record(CloudflareContracts39.Zones.Precursor.Request.ReplaceHeaders.self)
        HTTP.Body.json(CloudflareContracts39.Zones.Precursor.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.PrecursorPrecursorConfigResponseBody.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.PrecursorPrecursorConfigResponseBody.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Precursor {
    public enum Request {}
}

extension CloudflareContracts39.Zones.Precursor.Request {
    public struct GetHeaders: Hashable, HTTP.Header.Record {

        public init() {
        }
    }
}

extension CloudflareContracts39.Zones.Precursor.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {

        public init() {
        }
    }
}

extension CloudflareContracts39.Zones.Precursor.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var mode: CloudflareContracts39.Zones.Precursor.Request.Replace.Mode?
        public var rules: [Cloudflare.PrecursorPrecursorRule]?
        public var showInterstitial: Bool?

        public init(mode: CloudflareContracts39.Zones.Precursor.Request.Replace.Mode? = nil, rules: [Cloudflare.PrecursorPrecursorRule]? = nil, showInterstitial: Bool? = nil) {
            self.mode = mode
            self.rules = rules
            self.showInterstitial = showInterstitial
        }
    }
}

extension CloudflareContracts39.Zones.Precursor.Request.GetHeaders.Values.CloudflareVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.Precursor.Request.GetHeaders.Values {
    public enum CloudflareVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _10 = "1.0"
    }
}

extension CloudflareContracts39.Zones.Precursor.Request.GetHeaders {
    public static var names: [String] { ["Cloudflare-Version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init()
    }

    public var values: Values { .init() }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts39.Zones.Precursor.Request.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cloudflare-Version")
        public let cloudflareVersion: CloudflareContracts39.Zones.Precursor.Request.GetHeaders.Values.CloudflareVersion

        public init() {
            self.cloudflareVersion = ._10
        }

        private init(cloudflareVersion: CloudflareContracts39.Zones.Precursor.Request.GetHeaders.Values.CloudflareVersion) {
            self.cloudflareVersion = cloudflareVersion
        }
    }
}

extension CloudflareContracts39.Zones.Precursor.Request.ReplaceHeaders.Values.CloudflareVersion {
    public var description: String { rawValue }
}

extension CloudflareContracts39.Zones.Precursor.Request.ReplaceHeaders.Values {
    public enum CloudflareVersion: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case _10 = "1.0"
    }
}

extension CloudflareContracts39.Zones.Precursor.Request.ReplaceHeaders {
    public static var names: [String] { ["Cloudflare-Version"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init()
    }

    public var values: Values { .init() }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts39.Zones.Precursor.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("Cloudflare-Version")
        public let cloudflareVersion: CloudflareContracts39.Zones.Precursor.Request.ReplaceHeaders.Values.CloudflareVersion

        public init() {
            self.cloudflareVersion = ._10
        }

        private init(cloudflareVersion: CloudflareContracts39.Zones.Precursor.Request.ReplaceHeaders.Values.CloudflareVersion) {
            self.cloudflareVersion = cloudflareVersion
        }
    }
}

extension CloudflareContracts39.Zones.Precursor.Request.Replace.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "monitor": .monitor
            case "arm": .arm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .monitor: "monitor"
        case .arm: "arm"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts39.Zones.Precursor.Request.Replace {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case monitor
        case arm
        case other(String)
    }
}
