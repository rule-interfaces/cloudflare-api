public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_2
public import Cloudflare_Types_6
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

extension CloudflareContracts36.Zones.Argo {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct TieredCaching: TieredCaching.Interface, Sendable {
        public protocol Interface {
            func get(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get
            func update(
                zoneId: String,
                _ request: CloudflareContracts36.Zones.Argo.TieredCaching.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update
        }
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching: HTTP.Interface {}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "argo/tiered_caching"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/zones"
        \.zoneId
        "argo/tiered_caching"
        HTTP.Body.json(CloudflareContracts36.Zones.Argo.TieredCaching.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching {
    public enum Request {}
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: CloudflareContracts36.Zones.Argo.TieredCaching.Request.Update.Value

        public init(value: CloudflareContracts36.Zones.Argo.TieredCaching.Request.Update.Value) {
            self.value = value
        }
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Success
        public var result: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Success,
            result: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Success
        public var result: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Success,
            result: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Success {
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

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Result.Value {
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

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tieredCaching = "tiered_caching"
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Result {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Result.Id
        public var value: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Result.Value
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Result.Value, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .tieredCaching
        }

        private init(
            editable: Bool,
            id: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Result.Id,
            value: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Get.Result.Value,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Request.Update.Value {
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

extension CloudflareContracts36.Zones.Argo.TieredCaching.Request.Update {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Success {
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

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Result.Id {
    public var description: String { rawValue }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Result.Value {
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

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Result {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case tieredCaching = "tiered_caching"
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Result {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Result.Id
        public var value: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Result.Value
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(editable: Bool, value: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Result.Value, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.editable = editable
            self.value = value
            self.modifiedOn = modifiedOn
            self.id = .tieredCaching
        }

        private init(
            editable: Bool,
            id: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Result.Id,
            value: CloudflareContracts36.Zones.Argo.TieredCaching.Reply.Update.Result.Value,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.editable = editable
            self.id = id
            self.value = value
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts36.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Argo: Argo.Interface, Sendable {
        public protocol Interface {
            var smartRouting: CloudflareContracts36.Zones.Argo.SmartRouting { get }
            var tieredCaching: CloudflareContracts36.Zones.Argo.TieredCaching { get }
        }
    }
}

extension CloudflareContracts36.Zones.Argo: HTTP.Interface {}

extension CloudflareContracts36.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AvailablePlans: AvailablePlans.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.AvailablePlans.Reply.List
            func get(zoneId: String, planIdentifier: String) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.AvailablePlans.Reply.Get
        }
    }
}

extension CloudflareContracts36.Zones.AvailablePlans: HTTP.Interface {}

extension CloudflareContracts36.Zones.AvailablePlans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "available_plans"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.AvailablePlans.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.AvailablePlans.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.AvailablePlans.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "available_plans"
        \.planIdentifier
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts36.Zones.AvailablePlans.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts36.Zones.AvailablePlans.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.AvailablePlans {
    public enum Reply {}
}

extension CloudflareContracts36.Zones.AvailablePlans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: [Cloudflare.BillSubsAvailableRatePlan]
        public let success: CloudflareContracts36.Zones.AvailablePlans.Reply.List.Success
        public var resultInfo: Cloudflare.BillSubsResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.BillSubsAvailableRatePlan], resultInfo: Cloudflare.BillSubsResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.BillSubsAvailableRatePlan],
            success: CloudflareContracts36.Zones.AvailablePlans.Reply.List.Success,
            resultInfo: Cloudflare.BillSubsResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts36.Zones.AvailablePlans.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsAvailableRatePlan
        public let success: CloudflareContracts36.Zones.AvailablePlans.Reply.Get.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsAvailableRatePlan) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.BillSubsAvailableRatePlan,
            success: CloudflareContracts36.Zones.AvailablePlans.Reply.Get.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts36.Zones.AvailablePlans.Reply.List.Success {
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

extension CloudflareContracts36.Zones.AvailablePlans.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones.AvailablePlans.Reply.Get.Success {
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

extension CloudflareContracts36.Zones.AvailablePlans.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts36.Zones {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AvailableRatePlans: AvailableRatePlans.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> Cloudflare.BillSubsPlanResponseCollection
        }
    }
}

extension CloudflareContracts36.Zones.AvailableRatePlans: HTTP.Interface {}

extension CloudflareContracts36.Zones.AvailableRatePlans.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "available_rate_plans"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.BillSubsPlanResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.BillSubsPlanResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts36.Zones.BotManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Feedback: Feedback.Interface, Sendable {
        public protocol Interface {
            func list(zoneId: String) async throws(Cloudflare.Failure) -> [Cloudflare.BotManagementFeedbackReport]
            func create(zoneId: String, _ request: CloudflareContracts36.Zones.BotManagement.Feedback.Request.Create) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts36.Zones.BotManagement.Feedback: HTTP.Interface {}

extension CloudflareContracts36.Zones.BotManagement.Feedback.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/zones"
        \.zoneId
        "bot_management/feedback"
    }
}

extension CloudflareContracts36.Zones.BotManagement.Feedback.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/zones"
        \.zoneId
        "bot_management/feedback"
        HTTP.Body.json(CloudflareContracts36.Zones.BotManagement.Feedback.Request.Create.self)
    }
}

extension CloudflareContracts36.Zones.BotManagement.Feedback {
    public enum Request {}
}

extension CloudflareContracts36.Zones.BotManagement.Feedback.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var expression: String
        public var firstRequestSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastRequestSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var requests: Int64
        public var requestsByAttribute: [String: [Cloudflare.BotManagementMetricRequests]]
        public var requestsByScore: [String: Int64]
        public var requestsByScoreSrc: [String: Int64]
        public var type: CloudflareContracts36.Zones.BotManagement.Feedback.Request.Create.TypeValue
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subtype: String?

        public init(
            description: String,
            expression: String,
            firstRequestSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastRequestSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            requests: Int64,
            requestsByAttribute: [String: [Cloudflare.BotManagementMetricRequests]],
            requestsByScore: [String: Int64],
            requestsByScoreSrc: [String: Int64],
            type: CloudflareContracts36.Zones.BotManagement.Feedback.Request.Create.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            subtype: String? = nil
        ) {
            self.description = description
            self.expression = expression
            self.firstRequestSeenAt = firstRequestSeenAt
            self.lastRequestSeenAt = lastRequestSeenAt
            self.requests = requests
            self.requestsByAttribute = requestsByAttribute
            self.requestsByScore = requestsByScore
            self.requestsByScoreSrc = requestsByScoreSrc
            self.type = type
            self.createdAt = createdAt
            self.subtype = subtype
        }
    }
}

extension CloudflareContracts36.Zones.BotManagement.Feedback.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "false_positive": .falsePositive
            case "false_negative": .falseNegative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .falsePositive: "false_positive"
        case .falseNegative: "false_negative"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts36.Zones.BotManagement.Feedback.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case falsePositive
        case falseNegative
        case other(String)
    }
}
