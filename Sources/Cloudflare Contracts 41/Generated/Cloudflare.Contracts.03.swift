public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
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
    public struct GoogleTagGateway: GoogleTagGateway.Interface, Sendable {
        public protocol Interface {
            var config: CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config { get }
        }
    }
}

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct H2Prioritization: H2Prioritization.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.H2Prioritization.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.H2Prioritization.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.H2Prioritization.Reply.Update
        }
    }
}

extension CloudflareContracts41.Zones.Settings.H2Prioritization: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.H2Prioritization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/h2_prioritization"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.H2Prioritization.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.H2Prioritization.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.H2Prioritization.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/h2_prioritization"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.H2Prioritization.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.H2Prioritization.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.H2Prioritization.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.H2Prioritization {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.H2Prioritization.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts41.Zones.Settings.H2Prioritization.Request.Update.Value

        public init(value: CloudflareContracts41.Zones.Settings.H2Prioritization.Request.Update.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.H2Prioritization {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.H2Prioritization.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedH2PrioritizationResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedH2PrioritizationResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.H2Prioritization.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedH2PrioritizationResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedH2PrioritizationResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.H2Prioritization.Request.Update.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.H2Prioritization.Request.Update {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case custom
        case other(String)
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ImageResizing: ImageResizing.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.ImageResizing.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.ImageResizing.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.ImageResizing.Reply.Update
        }
    }
}

extension CloudflareContracts41.Zones.Settings.ImageResizing: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.ImageResizing.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/image_resizing"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.ImageResizing.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.ImageResizing.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.ImageResizing.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/image_resizing"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.ImageResizing.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.ImageResizing.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.ImageResizing.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.ImageResizing {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.ImageResizing.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts41.Zones.Settings.ImageResizing.Request.Update.Value

        public init(value: CloudflareContracts41.Zones.Settings.ImageResizing.Request.Update.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.ImageResizing {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.ImageResizing.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedImageResizingResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedImageResizingResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.ImageResizing.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedImageResizingResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedImageResizingResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.ImageResizing.Request.Update.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            case "open": .open
            case "latest": .latest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .open: "open"
        case .latest: "latest"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.ImageResizing.Request.Update {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case open
        case latest
        case other(String)
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Nel: Nel.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.NelConfigNelSettingResponse
            func update(zoneId: String, _ request: CloudflareContracts41.Zones.Settings.Nel.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.NelConfigNelSettingResponse
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Nel: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.Nel.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/nel"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.NelConfigNelSettingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.NelConfigNelSettingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Nel.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/nel"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.Nel.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.NelConfigNelSettingResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.NelConfigNelSettingResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Nel {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.Nel.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: Cloudflare.NelConfigNelValue

        public init(value: Cloudflare.NelConfigNelValue) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OhttpGateway: OhttpGateway.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.OhttpGatewayGetApiSuccessResponse
            func replace(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.OhttpGatewayCreateApiSuccessResponse
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.OhttpGatewayDeleteApiSuccessResponse
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OhttpGateway: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.OhttpGateway.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/ohttp-gateway"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OhttpGatewayGetApiSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OhttpGatewayGetApiSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.OhttpGateway.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "settings/ohttp-gateway"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OhttpGatewayCreateApiSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OhttpGatewayCreateApiSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.OhttpGateway.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "settings/ohttp-gateway"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.OhttpGatewayDeleteApiSuccessResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.OhttpGatewayDeleteApiSuccessResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OriginH2MaxStreams: OriginH2MaxStreams.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.CacheSettingsOriginH2MaxStreamsResponseValue
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.OriginH2MaxStreams.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.CacheSettingsOriginH2MaxStreamsResponseValue
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginH2MaxStreams: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.OriginH2MaxStreams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/origin_h2_max_streams"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CacheSettingsOriginH2MaxStreamsResponseValue.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CacheSettingsOriginH2MaxStreamsResponseValue.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.OriginH2MaxStreams.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/origin_h2_max_streams"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.OriginH2MaxStreams.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CacheSettingsOriginH2MaxStreamsResponseValue.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CacheSettingsOriginH2MaxStreamsResponseValue.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.OriginH2MaxStreams {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.OriginH2MaxStreams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: Int64

        public init(value: Int64) {
            self.value = value
        }
    }
}
