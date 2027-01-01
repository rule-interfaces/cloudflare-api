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

extension CloudflareContracts41.Zones.SmartShield {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CacheReserveClear: CacheReserveClear.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get
            func create(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear: HTTP.Interface {}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "smart_shield/cache_reserve_clear"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "smart_shield/cache_reserve_clear"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear {
    public enum Reply {}
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Result
        public let success: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Result,
            success: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Result
        public let success: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Result) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Result,
            success: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Result.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "In-progress": .inProgress
            case "Completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "In-progress"
        case .completed: "Completed"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cacheReserveClear = "cache_reserve_clear"
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Result {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Success {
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

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public let id: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Result.Id
        public var startTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Result.State
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            startTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Result.State,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.startTs = startTs
            self.state = state
            self.modifiedOn = modifiedOn
            self.endTs = endTs
            self.id = .cacheReserveClear
        }

        private init(
            id: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Result.Id,
            startTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get.Result.State,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            endTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.startTs = startTs
            self.state = state
            self.modifiedOn = modifiedOn
            self.endTs = endTs
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Result.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "In-progress": .inProgress
            case "Completed": .completed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inProgress: "In-progress"
        case .completed: "Completed"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cacheReserveClear = "cache_reserve_clear"
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Result {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Success {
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

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public let id: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Result.Id
        public var startTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Result.State
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            startTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Result.State,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            endTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.startTs = startTs
            self.state = state
            self.modifiedOn = modifiedOn
            self.endTs = endTs
            self.id = .cacheReserveClear
        }

        private init(
            id: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Result.Id,
            startTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create.Result.State,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            endTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.id = id
            self.startTs = startTs
            self.state = state
            self.modifiedOn = modifiedOn
            self.endTs = endTs
        }
    }
}

extension CloudflareContracts41.Zones.SmartShield.CacheReserveClear.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
