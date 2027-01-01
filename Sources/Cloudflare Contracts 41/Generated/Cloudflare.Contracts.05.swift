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
    public struct OriginTlsComplianceModes: OriginTlsComplianceModes.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get
            func replace(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace
            func update(
                zoneId: String,
                _ request: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update
            func delete(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes: HTTP.Interface {}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "settings/origin_tls_compliance_modes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "settings/origin_tls_compliance_modes"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "settings/origin_tls_compliance_modes"
        HTTP.Body.json(CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/zones"
        \.zoneId
        "settings/origin_tls_compliance_modes"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes {
    public enum Request {}
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var value: [String]

        public init(value: [String]) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: [String]

        public init(value: [String]) {
            self.value = value
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get.Success
        public var result: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get.Success,
            result: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace.Success
        public var result: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace.Success,
            result: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update.Success
        public var result: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update.Success,
            result: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete.Success
        public var result: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete.Success,
            result: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get.Success {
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

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originTlsComplianceModes = "origin_tls_compliance_modes"
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get.Result.Id
        public var value: [String]
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: [String], modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .originTlsComplianceModes
        }

        private init(editable: Bool, id: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Get.Result.Id, value: [String], modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace.Success {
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

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originTlsComplianceModes = "origin_tls_compliance_modes"
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace.Result.Id
        public var value: [String]
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: [String], modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .originTlsComplianceModes
        }

        private init(
            editable: Bool,
            id: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Replace.Result.Id,
            value: [String],
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update.Success {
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

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originTlsComplianceModes = "origin_tls_compliance_modes"
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update.Result.Id
        public var value: [String]
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: [String], modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .originTlsComplianceModes
        }

        private init(
            editable: Bool,
            id: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Update.Result.Id,
            value: [String],
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete.Success {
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

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case originTlsComplianceModes = "origin_tls_compliance_modes"
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete.Result.Id
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .originTlsComplianceModes
        }

        private init(editable: Bool, id: CloudflareContracts41.Zones.Settings.OriginTlsComplianceModes.Reply.Delete.Result.Id, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
        }
    }
}
