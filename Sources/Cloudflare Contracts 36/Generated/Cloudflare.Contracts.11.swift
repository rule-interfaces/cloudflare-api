public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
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

extension CloudflareContracts36.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BotManagement: BotManagement.Interface, Sendable {
        public protocol Interface {
            var feedback: CloudflareContracts36.Zones.BotManagement.Feedback { get }
            func get(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.BotManagementBotManagementResponseBody
            func replace(zoneId: String, _ request: Cloudflare.BotManagementConfigSingle) async throws(Cloudflare.Failure) -> Cloudflare.BotManagementBotManagementResponseBody
        }
    }
}

extension CloudflareContracts36.Zones.BotManagement: HTTP.Interface {}

extension CloudflareContracts36.Zones.BotManagement.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "bot_management"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BotManagementBotManagementResponseBody.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BotManagementBotManagementResponseBody.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.BotManagement.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/zones"
        \.zoneId
        "bot_management"
        HTTP.Body.json(Cloudflare.BotManagementConfigSingle.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BotManagementBotManagementResponseBody.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BotManagementBotManagementResponseBody.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CacheReserve: CacheReserve.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.Cache.CacheReserve.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update
        }
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve: HTTP.Interface {}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "cache/cache_reserve"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "cache/cache_reserve"
        HTTP.Body.json(CloudflareContracts36.Zones.Cache.CacheReserve.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve {
    public enum Request {}
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts36.Zones.Cache.CacheReserve.Request.Update.Value

        public init(value: CloudflareContracts36.Zones.Cache.CacheReserve.Request.Update.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Success
        public var result: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Success,
            result: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Success
        public var result: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Success,
            result: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Success {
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

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Result.Value {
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

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cacheReserve = "cache_reserve"
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Result {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Result.Id
        public var value: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Result.Value
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Result.Value, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .cacheReserve
        }

        private init(
            editable: Bool,
            id: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Result.Id,
            value: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Get.Result.Value,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Request.Update.Value {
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

extension CloudflareContracts36.Zones.Cache.CacheReserve.Request.Update {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Success {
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

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Result.Value {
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

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cacheReserve = "cache_reserve"
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Result {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Result.Id
        public var value: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Result.Value
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Result.Value, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .cacheReserve
        }

        private init(
            editable: Bool,
            id: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Result.Id,
            value: CloudflareContracts36.Zones.Cache.CacheReserve.Reply.Update.Result.Value,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts36.Zones.Cache {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CacheReserveClear: CacheReserveClear.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get
            func create(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create
        }
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear: HTTP.Interface {}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "cache/cache_reserve_clear"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "cache/cache_reserve_clear"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Success
        public var result: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Success,
            result: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Success
        public var result: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Success,
            result: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Success {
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

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Result.State {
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

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cacheReserveClear = "cache_reserve_clear"
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Result {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public let id: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Result.Id
        public var startTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Result.State
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            startTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Result.State,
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
            id: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Result.Id,
            startTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Get.Result.State,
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

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Success {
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

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Result.State {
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

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cacheReserveClear = "cache_reserve_clear"
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Result {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inProgress
        case completed
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public let id: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Result.Id
        public var startTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Result.State
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var endTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            startTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Result.State,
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
            id: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Result.Id,
            startTs: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: CloudflareContracts36.Zones.Cache.CacheReserveClear.Reply.Create.Result.State,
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
