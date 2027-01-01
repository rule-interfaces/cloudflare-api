public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_2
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

extension CloudflareContracts38.Zones.Firewall.Waf {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Packages: Packages.Interface, Sendable {
        public protocol Interface {
            var groups: CloudflareContracts38.Zones.Firewall.Waf.Packages.Groups { get }
            var rules: CloudflareContracts38.Zones.Firewall.Waf.Packages.Rules { get }
            func get(zoneId: String, _ query: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPackageResponseCollection
            func get(zoneId: String, packageId: String) async throws(Cloudflare.Failure) -> Cloudflare.FirewallPackageResponseSingle
            func update(
                zoneId: String,
                packageId: String,
                _ request: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts38.Zones.Firewall.Waf.Packages.Reply.Update
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages: HTTP.Interface {}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.GetZoneIdQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/waf/packages"
        HTTP.Query.form(CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery.self)
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.GetZoneIdPackageId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "firewall/waf/packages"
        \.packageId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FirewallPackageResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FirewallPackageResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "firewall/waf/packages"
        \.packageId
        HTTP.Body.json(CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts38.Zones.Firewall.Waf.Packages.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts38.Zones.Firewall.Waf.Packages.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages {
    public enum Request {}
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetZoneIdQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var order: String?
        public var direction: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery.Direction?
        public var match: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery.Match?
        public var name: String?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: String? = nil,
            direction: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery.Direction? = nil,
            match: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery.Match? = nil,
            name: String? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.match = match
            self.name = name
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var actionMode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update.ActionMode?
        public var sensitivity: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update.Sensitivity?

        public init(
            actionMode: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update.ActionMode? = nil,
            sensitivity: CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update.Sensitivity? = nil
        ) {
            self.actionMode = actionMode
            self.sensitivity = sensitivity
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages {
    public enum Reply {}
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.FirewallAnomalyPackage
        public let success: CloudflareContracts38.Zones.Firewall.Waf.Packages.Reply.Update.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.FirewallAnomalyPackage) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.FirewallAnomalyPackage,
            success: CloudflareContracts38.Zones.Firewall.Waf.Packages.Reply.Update.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.GetZoneIdQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update.ActionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simulate": .simulate
            case "block": .block
            case "challenge": .challenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simulate: "simulate"
        case .block: "block"
        case .challenge: "challenge"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update.Sensitivity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "high": .high
            case "medium": .medium
            case "low": .low
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .high: "high"
        case .medium: "medium"
        case .low: "low"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update {
    public enum ActionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simulate
        case block
        case challenge
        case other(String)
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Request.Update {
    public enum Sensitivity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case high
        case medium
        case low
        case off
        case other(String)
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Reply.Update.Success {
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

extension CloudflareContracts38.Zones.Firewall.Waf.Packages.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts38.Zones.Firewall {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Waf: Waf.Interface, Sendable {
        public protocol Interface {
            var overrides: CloudflareContracts38.Zones.Firewall.Waf.Overrides { get }
            var packages: CloudflareContracts38.Zones.Firewall.Waf.Packages { get }
        }
    }
}

extension CloudflareContracts38.Zones.Firewall.Waf: HTTP.Interface {}

extension CloudflareContracts38.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Firewall: Firewall.Interface, Sendable {
        public protocol Interface {
            var accessRules: CloudflareContracts38.Zones.Firewall.AccessRules { get }
            var lockdowns: CloudflareContracts38.Zones.Firewall.Lockdowns { get }
            var payloadLogging: CloudflareContracts38.Zones.Firewall.PayloadLogging { get }
            var rules: CloudflareContracts38.Zones.Firewall.Rules { get }
            var uaRules: CloudflareContracts38.Zones.Firewall.UaRules { get }
            var waf: CloudflareContracts38.Zones.Firewall.Waf { get }
        }
    }
}

extension CloudflareContracts38.Zones.Firewall: HTTP.Interface {}

extension CloudflareContracts38.Zones.FraudDetection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.FraudFraudSettingsResponseBody
            func replace(zoneId: String, _ request: CloudflareContracts38.Zones.FraudDetection.Settings.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.FraudFraudSettingsResponseBody
        }
    }
}

extension CloudflareContracts38.Zones.FraudDetection.Settings: HTTP.Interface {}

extension CloudflareContracts38.Zones.FraudDetection.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "fraud_detection/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FraudFraudSettingsResponseBody.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FraudFraudSettingsResponseBody.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.FraudDetection.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "fraud_detection/settings"
        HTTP.Body.json(CloudflareContracts38.Zones.FraudDetection.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.FraudFraudSettingsResponseBody.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.FraudFraudSettingsResponseBody.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts38.Zones.FraudDetection.Settings {
    public enum Request {}
}

extension CloudflareContracts38.Zones.FraudDetection.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var authenticationSettings: Cloudflare.FraudAuthenticationSettings?
        public var userProfiles: CloudflareContracts38.Zones.FraudDetection.Settings.Request.Replace.UserProfiles?
        public var usernameExpressions: [String]?

        public init(
            authenticationSettings: Cloudflare.FraudAuthenticationSettings? = nil,
            userProfiles: CloudflareContracts38.Zones.FraudDetection.Settings.Request.Replace.UserProfiles? = nil,
            usernameExpressions: [String]? = nil
        ) {
            self.authenticationSettings = authenticationSettings
            self.userProfiles = userProfiles
            self.usernameExpressions = usernameExpressions
        }
    }
}

extension CloudflareContracts38.Zones.FraudDetection.Settings.Request.Replace.UserProfiles {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts38.Zones.FraudDetection.Settings.Request.Replace {
    public enum UserProfiles: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
