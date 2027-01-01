public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
import Coder_Macros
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
    public struct BinaryAst: BinaryAst.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.BinaryAst.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.BinaryAst.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.BinaryAst.Reply.Update
        }
    }
}

extension CloudflareContracts41.Zones.Settings.BinaryAst: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.BinaryAst.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/binary_ast"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.BinaryAst.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.BinaryAst.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.BinaryAst.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/binary_ast"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.BinaryAst.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.BinaryAst.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.BinaryAst.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.BinaryAst {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.BinaryAst.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts41.Zones.Settings.BinaryAst.Request.Update.Value

        public init(value: CloudflareContracts41.Zones.Settings.BinaryAst.Request.Update.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.BinaryAst {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.BinaryAst.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedBinaryAstResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedBinaryAstResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.BinaryAst.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedBinaryAstResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedBinaryAstResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.BinaryAst.Request.Update.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "on": .on
            case "latest": .latest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .on: "on"
        case .latest: "latest"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.BinaryAst.Request.Update {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case on
        case latest
        case other(String)
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CsamScannerThirdParty: CsamScannerThirdParty.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.CsamConfigServiceCsamScannerSingleResponse
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.CsamScannerThirdParty.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.CsamConfigServiceCsamScannerSingleResponse
        }
    }
}

extension CloudflareContracts41.Zones.Settings.CsamScannerThirdParty: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.CsamScannerThirdParty.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/csam_scanner_third_party"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CsamConfigServiceCsamScannerSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CsamConfigServiceCsamScannerSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.CsamScannerThirdParty.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/csam_scanner_third_party"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.CsamScannerThirdParty.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CsamConfigServiceCsamScannerSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CsamConfigServiceCsamScannerSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.CsamScannerThirdParty {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.CsamScannerThirdParty.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var value: Cloudflare.CsamConfigServiceCsamScannerThirdPartyUpdateValue?

        public init(id: String? = nil, value: Cloudflare.CsamConfigServiceCsamScannerThirdPartyUpdateValue? = nil) {
            self.id = id
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Fonts: Fonts.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Fonts.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.Fonts.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Fonts.Reply.Update
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Fonts: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.Fonts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/fonts"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.Fonts.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.Fonts.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Fonts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/fonts"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.Fonts.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.Fonts.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.Fonts.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Fonts {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.Fonts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts41.Zones.Settings.Fonts.Request.Update.Value

        public init(value: CloudflareContracts41.Zones.Settings.Fonts.Request.Update.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Fonts {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.Fonts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedCloudflareFonts?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedCloudflareFonts? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Fonts.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedCloudflareFonts?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedCloudflareFonts? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Fonts.Request.Update.Value {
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

extension CloudflareContracts41.Zones.Settings.Fonts.Request.Update {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Get
            func replace(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Replace
        }
    }
}

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/google-tag-gateway/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "settings/google-tag-gateway/config"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var endpoint: String
        @Named("measurementId")
        public var measurementId: String
        @Named("forwardClientIpHeaders")
        public var forwardClientIpHeaders: Bool?
        @Named("hideOriginalIp")
        public var hideOriginalIp: Bool?
        @Named("setUpTag")
        public var setUpTag: Bool?

        public init(enabled: Bool, endpoint: String, measurementId: String, forwardClientIpHeaders: Bool? = nil, hideOriginalIp: Bool? = nil, setUpTag: Bool? = nil) {
            self.enabled = enabled
            self.endpoint = endpoint
            self.measurementId = measurementId
            self.forwardClientIpHeaders = forwardClientIpHeaders
            self.hideOriginalIp = hideOriginalIp
            self.setUpTag = setUpTag
        }
    }
}

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Get.Success
        public var result: Cloudflare.GoogleTagGatewayGoogleTagGatewayConfigResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.GoogleTagGatewayGoogleTagGatewayConfigResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Get.Success,
            result: Cloudflare.GoogleTagGatewayGoogleTagGatewayConfigResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Replace.Success
        public var result: Cloudflare.GoogleTagGatewayGoogleTagGatewayConfigResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.GoogleTagGatewayGoogleTagGatewayConfigResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Replace.Success,
            result: Cloudflare.GoogleTagGatewayGoogleTagGatewayConfigResponse?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Get.Success {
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

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Replace.Success {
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

extension CloudflareContracts41.Zones.Settings.GoogleTagGateway.Config.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
