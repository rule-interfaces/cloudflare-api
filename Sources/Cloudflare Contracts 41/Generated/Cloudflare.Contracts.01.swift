public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aegis: Aegis.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Aegis.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.Aegis.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Aegis.Reply.Update
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.Aegis.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/aegis"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.Aegis.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.Aegis.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/aegis"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.Aegis.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.Aegis.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.Aegis.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "settings/aegis"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.Aegis.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: Cloudflare.CacheSettingsAegisValue

        public init(value: Cloudflare.CacheSettingsAegisValue) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts41.Zones.Settings.Aegis.Reply.Get.Success
        public var result: CloudflareContracts41.Zones.Settings.Aegis.Reply.Get.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts41.Zones.Settings.Aegis.Reply.Get.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts41.Zones.Settings.Aegis.Reply.Get.Success,
            result: CloudflareContracts41.Zones.Settings.Aegis.Reply.Get.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts41.Zones.Settings.Aegis.Reply.Update.Success
        public var result: CloudflareContracts41.Zones.Settings.Aegis.Reply.Update.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts41.Zones.Settings.Aegis.Reply.Update.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts41.Zones.Settings.Aegis.Reply.Update.Success,
            result: CloudflareContracts41.Zones.Settings.Aegis.Reply.Update.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete.Success
        public var result: CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete.Success,
            result: CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Get.Success {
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

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Get.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Get.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aegis
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts41.Zones.Settings.Aegis.Reply.Get.Result.Id
        public var value: Cloudflare.CacheSettingsAegisValue
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: Cloudflare.CacheSettingsAegisValue, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .aegis
        }

        private init(
            editable: Bool,
            id: CloudflareContracts41.Zones.Settings.Aegis.Reply.Get.Result.Id,
            value: Cloudflare.CacheSettingsAegisValue,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Update.Success {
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

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Update.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Update.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aegis
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts41.Zones.Settings.Aegis.Reply.Update.Result.Id
        public var value: Cloudflare.CacheSettingsAegisValue
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: Cloudflare.CacheSettingsAegisValue, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .aegis
        }

        private init(
            editable: Bool,
            id: CloudflareContracts41.Zones.Settings.Aegis.Reply.Update.Result.Id,
            value: Cloudflare.CacheSettingsAegisValue,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete.Success {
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

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aegis
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete.Result.Id
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.CacheSettingsAegisValue?

        public init(editable: Bool, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, value: Cloudflare.CacheSettingsAegisValue? = nil) {
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.value = value
            self.id = .aegis
        }

        private init(
            editable: Bool,
            id: CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete.Result.Id,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            value: Cloudflare.CacheSettingsAegisValue?
        ) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AutoOriginTlsKex: AutoOriginTlsKex.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.CacheAutoOriginTlsKexResponse
            func update(zoneId: String, _ request: CloudflareContracts41.Zones.Settings.AutoOriginTlsKex.Request.Update) async throws(Cloudflare.Failure) -> Cloudflare.CacheAutoOriginTlsKexResponse
        }
    }
}

extension CloudflareContracts41.Zones.Settings.AutoOriginTlsKex: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.AutoOriginTlsKex.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/auto_origin_tls_kex"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CacheAutoOriginTlsKexResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CacheAutoOriginTlsKexResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.AutoOriginTlsKex.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/auto_origin_tls_kex"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.AutoOriginTlsKex.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CacheAutoOriginTlsKexResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CacheAutoOriginTlsKexResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.AutoOriginTlsKex {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.AutoOriginTlsKex.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension CloudflareContracts41.Zones.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AutomaticPlatformOptimization: AutomaticPlatformOptimization.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Reply.Update
        }
    }
}

extension CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/automatic_platform_optimization"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/automatic_platform_optimization"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: Cloudflare.SpeedAutomaticPlatformOptimizationPatchValue

        public init(value: Cloudflare.SpeedAutomaticPlatformOptimizationPatchValue) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedAutomaticPlatformOptimizationResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedAutomaticPlatformOptimizationResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.SpeedAutomaticPlatformOptimizationResponse?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.SpeedAutomaticPlatformOptimizationResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}
