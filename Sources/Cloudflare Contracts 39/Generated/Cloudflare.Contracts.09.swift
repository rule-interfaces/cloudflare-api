public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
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

extension CloudflareContracts39.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PageShield: PageShield.Interface, Sendable {
        public protocol Interface {
            var connections: CloudflareContracts39.Zones.PageShield.Connections { get }
            var cookies: CloudflareContracts39.Zones.PageShield.Cookies { get }
            var policies: CloudflareContracts39.Zones.PageShield.Policies { get }
            var scripts: CloudflareContracts39.Zones.PageShield.Scripts { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.PageShield.Reply.Get
            func replace(zoneId: String, _ request: CloudflareContracts39.Zones.PageShield.Request.Replace) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.PageShield.Reply.Replace
        }
    }
}

extension CloudflareContracts39.Zones.PageShield: HTTP.Interface {}

extension CloudflareContracts39.Zones.PageShield.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "page_shield"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.PageShield.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.PageShield.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PageShield.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "page_shield"
        HTTP.Body.json(CloudflareContracts39.Zones.PageShield.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.PageShield.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.PageShield.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.PageShield {
    public enum Request {}
}

extension CloudflareContracts39.Zones.PageShield.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var useCloudflareReportingEndpoint: Bool?
        public var useConnectionUrlPath: Bool?

        public init(enabled: Bool? = nil, useCloudflareReportingEndpoint: Bool? = nil, useConnectionUrlPath: Bool? = nil) {
            self.enabled = enabled
            self.useCloudflareReportingEndpoint = useCloudflareReportingEndpoint
            self.useConnectionUrlPath = useConnectionUrlPath
        }
    }
}

extension CloudflareContracts39.Zones.PageShield {
    public enum Reply {}
}

extension CloudflareContracts39.Zones.PageShield.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public let success: CloudflareContracts39.Zones.PageShield.Reply.Get.Success
        public var errors: [Cloudflare.CodedMessage]?
        public var messages: [Cloudflare.CodedMessage]?
        public var result: Cloudflare.ClientSideSecurityGetZoneSettingsResponse?

        public init(errors: [Cloudflare.CodedMessage]? = nil, messages: [Cloudflare.CodedMessage]? = nil, result: Cloudflare.ClientSideSecurityGetZoneSettingsResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            success: CloudflareContracts39.Zones.PageShield.Reply.Get.Success,
            errors: [Cloudflare.CodedMessage]?,
            messages: [Cloudflare.CodedMessage]?,
            result: Cloudflare.ClientSideSecurityGetZoneSettingsResponse?
        ) {
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let success: CloudflareContracts39.Zones.PageShield.Reply.Replace.Success
        public var errors: [Cloudflare.CodedMessage]?
        public var messages: [Cloudflare.CodedMessage]?
        public var result: Cloudflare.ClientSideSecurityUpdateZoneSettingsResponse?

        public init(errors: [Cloudflare.CodedMessage]? = nil, messages: [Cloudflare.CodedMessage]? = nil, result: Cloudflare.ClientSideSecurityUpdateZoneSettingsResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            success: CloudflareContracts39.Zones.PageShield.Reply.Replace.Success,
            errors: [Cloudflare.CodedMessage]?,
            messages: [Cloudflare.CodedMessage]?,
            result: Cloudflare.ClientSideSecurityUpdateZoneSettingsResponse?
        ) {
            self.success = success
            self.errors = errors
            self.messages = messages
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.PageShield.Reply.Get.Success {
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

extension CloudflareContracts39.Zones.PageShield.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.PageShield.Reply.Replace.Success {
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

extension CloudflareContracts39.Zones.PageShield.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts39.Zones.Pagerules {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts39.Zones.Pagerules.Settings.Reply.List
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Settings: HTTP.Interface {}

extension CloudflareContracts39.Zones.Pagerules.Settings.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "pagerules/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts39.Zones.Pagerules.Settings.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts39.Zones.Pagerules.Settings.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts39.Zones.Pagerules.Settings {
    public enum Reply {}
}

extension CloudflareContracts39.Zones.Pagerules.Settings.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts39.Zones.Pagerules.Settings.Reply.List.Success
        public var result: [JSON]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [JSON]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts39.Zones.Pagerules.Settings.Reply.List.Success, result: [JSON]?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts39.Zones.Pagerules.Settings.Reply.List.Success {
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

extension CloudflareContracts39.Zones.Pagerules.Settings.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
