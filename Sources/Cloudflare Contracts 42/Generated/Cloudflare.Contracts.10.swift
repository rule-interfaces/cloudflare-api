public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts42.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TokenValidation: TokenValidation.Interface, Sendable {
        public protocol Interface {
            var config: CloudflareContracts42.Zones.TokenValidation.Config { get }
            var rules: CloudflareContracts42.Zones.TokenValidation.Rules { get }
        }
    }
}

extension CloudflareContracts42.Zones.TokenValidation: HTTP.Interface {}

extension CloudflareContracts42.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UrlNormalization: UrlNormalization.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.UrlNormalization.Reply.Get
            func replace(
                zoneId: String,
                _ request: CloudflareContracts42.Zones.UrlNormalization.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts42.Zones.UrlNormalization.Reply.Replace
            func delete(zoneId: String) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts42.Zones.UrlNormalization: HTTP.Interface {}

extension CloudflareContracts42.Zones.UrlNormalization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "url_normalization"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.UrlNormalization.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.UrlNormalization.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.UrlNormalization.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "url_normalization"
        HTTP.Body.json(CloudflareContracts42.Zones.UrlNormalization.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts42.Zones.UrlNormalization.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts42.Zones.UrlNormalization.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.UrlNormalization.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "url_normalization"
    }
}

extension CloudflareContracts42.Zones.UrlNormalization {
    public enum Request {}
}

extension CloudflareContracts42.Zones.UrlNormalization.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var scope: CloudflareContracts42.Zones.UrlNormalization.Request.Replace.Scope
        public var type: CloudflareContracts42.Zones.UrlNormalization.Request.Replace.TypeValue

        public init(scope: CloudflareContracts42.Zones.UrlNormalization.Request.Replace.Scope, type: CloudflareContracts42.Zones.UrlNormalization.Request.Replace.TypeValue) {
            self.scope = scope
            self.type = type
        }
    }
}

extension CloudflareContracts42.Zones.UrlNormalization {
    public enum Reply {}
}

extension CloudflareContracts42.Zones.UrlNormalization.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.UrlNormalizationMessage]
        public var messages: [Cloudflare.UrlNormalizationMessage]
        public var result: Cloudflare.UrlNormalizationUrlNormalization
        public let success: CloudflareContracts42.Zones.UrlNormalization.Reply.Get.Success

        public init(errors: [Cloudflare.UrlNormalizationMessage], messages: [Cloudflare.UrlNormalizationMessage], result: Cloudflare.UrlNormalizationUrlNormalization) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.UrlNormalizationMessage],
            messages: [Cloudflare.UrlNormalizationMessage],
            result: Cloudflare.UrlNormalizationUrlNormalization,
            success: CloudflareContracts42.Zones.UrlNormalization.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts42.Zones.UrlNormalization.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.UrlNormalizationMessage]
        public var messages: [Cloudflare.UrlNormalizationMessage]
        public var result: Cloudflare.UrlNormalizationUrlNormalization
        public let success: CloudflareContracts42.Zones.UrlNormalization.Reply.Replace.Success

        public init(errors: [Cloudflare.UrlNormalizationMessage], messages: [Cloudflare.UrlNormalizationMessage], result: Cloudflare.UrlNormalizationUrlNormalization) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.UrlNormalizationMessage],
            messages: [Cloudflare.UrlNormalizationMessage],
            result: Cloudflare.UrlNormalizationUrlNormalization,
            success: CloudflareContracts42.Zones.UrlNormalization.Reply.Replace.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts42.Zones.UrlNormalization.Reply.Get.Success {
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

extension CloudflareContracts42.Zones.UrlNormalization.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.UrlNormalization.Request.Replace.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "incoming": .incoming
            case "both": .both
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incoming: "incoming"
        case .both: "both"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.UrlNormalization.Request.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloudflare": .cloudflare
            case "rfc3986": .rfc3986
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudflare: "cloudflare"
        case .rfc3986: "rfc3986"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts42.Zones.UrlNormalization.Request.Replace {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incoming
        case both
        case none
        case other(String)
    }
}

extension CloudflareContracts42.Zones.UrlNormalization.Request.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudflare
        case rfc3986
        case other(String)
    }
}

extension CloudflareContracts42.Zones.UrlNormalization.Reply.Replace.Success {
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

extension CloudflareContracts42.Zones.UrlNormalization.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts42.Zones.WaitingRooms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func create(zoneId: String, _ request: CloudflareContracts42.Zones.WaitingRooms.Preview.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomPreviewResponse
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Preview: HTTP.Interface {}

extension CloudflareContracts42.Zones.WaitingRooms.Preview.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "waiting_rooms/preview"
        HTTP.Body.json(CloudflareContracts42.Zones.WaitingRooms.Preview.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomPreviewResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomPreviewResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Preview {
    public enum Request {}
}

extension CloudflareContracts42.Zones.WaitingRooms.Preview.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var customHtml: String

        public init(customHtml: String) {
            self.customHtml = customHtml
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomZoneSettingsResponse
            func replace(zoneId: String, _ request: CloudflareContracts42.Zones.WaitingRooms.Settings.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomZoneSettingsResponse
            func update(zoneId: String, _ request: CloudflareContracts42.Zones.WaitingRooms.Settings.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomZoneSettingsResponse
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Settings: HTTP.Interface {}

extension CloudflareContracts42.Zones.WaitingRooms.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "waiting_rooms/settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomZoneSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomZoneSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Settings.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "waiting_rooms/settings"
        HTTP.Body.json(CloudflareContracts42.Zones.WaitingRooms.Settings.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomZoneSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomZoneSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "waiting_rooms/settings"
        HTTP.Body.json(CloudflareContracts42.Zones.WaitingRooms.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomZoneSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomZoneSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Settings {
    public enum Request {}
}

extension CloudflareContracts42.Zones.WaitingRooms.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var searchEngineCrawlerBypass: Bool?

        public init(searchEngineCrawlerBypass: Bool? = nil) {
            self.searchEngineCrawlerBypass = searchEngineCrawlerBypass
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var searchEngineCrawlerBypass: Bool?

        public init(searchEngineCrawlerBypass: Bool? = nil) {
            self.searchEngineCrawlerBypass = searchEngineCrawlerBypass
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Details: Details.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String, waitingRoomId: String, eventId: String) async throws(Cloudflare.Failure) -> Cloudflare.WaitingroomEventDetailsResponse
        }
    }
}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Details: HTTP.Interface {}

extension CloudflareContracts42.Zones.WaitingRooms.Events.Details.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "waiting_rooms"
        \.waitingRoomId
        "events"
        \.eventId
        "details"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WaitingroomEventDetailsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WaitingroomEventDetailsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
