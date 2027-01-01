public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Rum: Rum.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.RumRumSiteResponseSingle
            func update(zoneId: String, _ request: CloudflareContracts41.Zones.Settings.Rum.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.RumRumSiteResponseSingle
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Rum: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.Rum.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/rum"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumRumSiteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumRumSiteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Rum.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/rum"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.Rum.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RumRumSiteResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RumRumSiteResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Rum {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.Rum.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: String?

        public init(value: String? = nil) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SpeedBrain: SpeedBrain.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.SpeedBrain.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.SpeedBrain.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.SpeedBrain.Reply.Update
        }
    }
}

extension CloudflareContracts41.Zones.Settings.SpeedBrain: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.SpeedBrain.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/speed_brain"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.SpeedBrain.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.SpeedBrain.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.SpeedBrain.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/speed_brain"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.SpeedBrain.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.SpeedBrain.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.SpeedBrain.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.SpeedBrain {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.SpeedBrain.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts41.Zones.Settings.SpeedBrain.Request.Update.Value

        public init(value: CloudflareContracts41.Zones.Settings.SpeedBrain.Request.Update.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.SpeedBrain {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.SpeedBrain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedCloudflareSpeedBrainResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedCloudflareSpeedBrainResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.SpeedBrain.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedCloudflareSpeedBrainResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedCloudflareSpeedBrainResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.SpeedBrain.Request.Update.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.SpeedBrain.Request.Update {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SslAutomaticMode: SslAutomaticMode.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.CacheApiResponseSingleId
            func update(zoneId: String, _ request: CloudflareContracts41.Zones.Settings.SslAutomaticMode.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.CacheApiResponseSingleId
        }
    }
}

extension CloudflareContracts41.Zones.Settings.SslAutomaticMode: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.SslAutomaticMode.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/ssl_automatic_mode"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CacheApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CacheApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.SslAutomaticMode.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/ssl_automatic_mode"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.SslAutomaticMode.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CacheApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CacheApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.SslAutomaticMode {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.SslAutomaticMode.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts41.Zones.Settings.SslAutomaticMode.Request.Update.Value

        public init(value: CloudflareContracts41.Zones.Settings.SslAutomaticMode.Request.Update.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.SslAutomaticMode.Request.Update.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.SslAutomaticMode.Request.Update {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case custom
        case other(String)
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransformationsAllowedOrigins: TransformationsAllowedOrigins.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Reply.Update
        }
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/transformations_allowed_origins"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/transformations_allowed_origins"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedTransformationsAllowedOriginsResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedTransformationsAllowedOriginsResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsAllowedOrigins.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedTransformationsAllowedOriginsResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedTransformationsAllowedOriginsResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TransformationsC2pa: TransformationsC2pa.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.TransformationsC2pa.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.TransformationsC2pa.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.TransformationsC2pa.Reply.Update
        }
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsC2pa: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.TransformationsC2pa.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/transformations_c2pa"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.TransformationsC2pa.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.TransformationsC2pa.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsC2pa.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/transformations_c2pa"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.TransformationsC2pa.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.TransformationsC2pa.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.TransformationsC2pa.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsC2pa {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.TransformationsC2pa.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts41.Zones.Settings.TransformationsC2pa.Request.Update.Value

        public init(value: CloudflareContracts41.Zones.Settings.TransformationsC2pa.Request.Update.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsC2pa {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.TransformationsC2pa.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedTransformationsC2paResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedTransformationsC2paResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsC2pa.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedTransformationsC2paResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedTransformationsC2paResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsC2pa.Request.Update.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.TransformationsC2pa.Request.Update {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case other(String)
    }
}
