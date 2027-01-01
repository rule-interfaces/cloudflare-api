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

extension CloudflareContracts36.Zones.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OriginPostQuantumEncryption: OriginPostQuantumEncryption.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get
            func replace(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption: HTTP.Interface {}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "cache/origin_post_quantum_encryption"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "cache/origin_post_quantum_encryption"
        HTTP.Body.json(CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption {
    public enum Request {}
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Request.Replace.Value

        public init(value: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Request.Replace.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Success
        public var result: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Success,
            result: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Success
        public var result: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Success,
            result: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Success {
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

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Result.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preferred": .preferred
            case "supported": .supported
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preferred: "preferred"
        case .supported: "supported"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originPqe = "origin_pqe"
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Result {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preferred
        case supported
        case off
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Result.Id
        public var value: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Result.Value
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Result.Value, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .originPqe
        }

        private init(
            editable: Bool,
            id: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Result.Id,
            value: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Get.Result.Value,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Request.Replace.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preferred": .preferred
            case "supported": .supported
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preferred: "preferred"
        case .supported: "supported"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Request.Replace {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preferred
        case supported
        case off
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Success {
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

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Result.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "preferred": .preferred
            case "supported": .supported
            case "off": .off
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .preferred: "preferred"
        case .supported: "supported"
        case .off: "off"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originPqe = "origin_pqe"
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Result {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case preferred
        case supported
        case off
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Result.Id
        public var value: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Result.Value
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Result.Value, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .originPqe
        }

        private init(
            editable: Bool,
            id: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Result.Id,
            value: CloudflareContracts36.Zones.Cache.OriginPostQuantumEncryption.Reply.Replace.Result.Value,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}
