public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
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
    public struct OriginMaxHttpVersion: OriginMaxHttpVersion.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/origin_max_http_version"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/origin_max_http_version"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Request.Update.Value

        public init(value: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Request.Update.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Success
        public var result: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Success,
            result: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Success
        public var result: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Success,
            result: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Success {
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

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Result.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2": ._2
            case "1": ._1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._2: "2"
        case ._1: "1"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originMaxHttpVersion = "origin_max_http_version"
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Result {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _2
        case _1
        case other(String)
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Result.Id
        public var value: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Result.Value
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Result.Value, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .originMaxHttpVersion
        }

        private init(
            editable: Bool,
            id: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Result.Id,
            value: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Get.Result.Value,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Request.Update.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2": ._2
            case "1": ._1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._2: "2"
        case ._1: "1"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Request.Update {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _2
        case _1
        case other(String)
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Success {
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

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Result.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "2": ._2
            case "1": ._1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._2: "2"
        case ._1: "1"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originMaxHttpVersion = "origin_max_http_version"
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Result {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _2
        case _1
        case other(String)
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Result.Id
        public var value: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Result.Value
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Result.Value, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .originMaxHttpVersion
        }

        private init(
            editable: Bool,
            id: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Result.Id,
            value: CloudflareContracts41.Zones.Settings.OriginMaxHttpVersion.Reply.Update.Result.Value,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}
