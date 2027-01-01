public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_2
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    public enum AccessAppPolicyWriteRequest: Hashable, Sendable, JSON.Coded {
        indirect case accessAppPolicyRequest(Cloudflare.AccessAppPolicyRequest)
        indirect case accessInfraPolicyReq(Cloudflare.AccessInfraPolicyReq)
        case other(JSON)
    }
}

extension Cloudflare.AccessAppPolicyWriteRequest {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) {
                    do throws(JSON.Error) {
                        return .accessAppPolicyRequest(try Cloudflare.AccessAppPolicyRequest.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["name", "decision", "include"]) { return .accessInfraPolicyReq(try Cloudflare.AccessInfraPolicyReq.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessAppPolicyRequest(let value): try Cloudflare.AccessAppPolicyRequest.coder.json(value)
                case .accessInfraPolicyReq(let value): try Cloudflare.AccessInfraPolicyReq.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimUserCollectionResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.AccessScimUserCollectionResponse.Success
        public var result: Cloudflare.AccessScimUserListResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.AccessScimUserListResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.AccessScimUserCollectionResponse.Success, result: Cloudflare.AccessScimUserListResponse?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AccessScimUserCollectionResponse.Success {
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

extension Cloudflare.AccessScimUserCollectionResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigDeleteGatewayDynamicRouteReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.AigConfigDeleteGatewayDynamicRouteReply.Result
        public var success: Bool

        public init(result: Cloudflare.AigConfigDeleteGatewayDynamicRouteReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AigConfigDeleteGatewayDynamicRouteReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var elements: [Cloudflare.Elements]
        public var gatewayId: String
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            elements: [Cloudflare.Elements],
            gatewayId: String,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String
        ) {
            self.createdAt = createdAt
            self.elements = elements
            self.gatewayId = gatewayId
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Routes: Hashable, Sendable, JSON.Coded {
        public var accountTag: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deployment: Cloudflare.Deployment
        public var elements: [Cloudflare.Elements]
        public var gatewayId: String
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var version: Cloudflare.Version

        public init(
            accountTag: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deployment: Cloudflare.Deployment,
            elements: [Cloudflare.Elements],
            gatewayId: String,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            version: Cloudflare.Version
        ) {
            self.accountTag = accountTag
            self.createdAt = createdAt
            self.deployment = deployment
            self.elements = elements
            self.gatewayId = gatewayId
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigPostGatewayDynamicRouteReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.AigConfigPostGatewayDynamicRouteReply.Result
        public var success: Bool

        public init(result: Cloudflare.AigConfigPostGatewayDynamicRouteReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AigConfigPostGatewayDynamicRouteReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var deployment: Cloudflare.Deployment
        public var elements: [Cloudflare.Elements]
        public var gatewayId: String
        public var id: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var version: Cloudflare.Version

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            deployment: Cloudflare.Deployment,
            elements: [Cloudflare.Elements],
            gatewayId: String,
            id: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            version: Cloudflare.Version
        ) {
            self.createdAt = createdAt
            self.deployment = deployment
            self.elements = elements
            self.gatewayId = gatewayId
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigCreateGatewayReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result12
        public var success: Bool

        @inline(never)
        public init(result: Cloudflare.Result12, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlIntrospectionResponse: Hashable, Sendable, JSON.Coded {
        public var datasets: [Cloudflare.AnalyticsSqlIntrospectionDataset]

        public init(datasets: [Cloudflare.AnalyticsSqlIntrospectionDataset]) {
            self.datasets = datasets
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingSpendPoliciesPolicyActivityResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BillingSpendPoliciesMessage]
        public var messages: [Cloudflare.BillingSpendPoliciesMessage]
        public let success: Cloudflare.BillingSpendPoliciesPolicyActivityResponse.Success
        public var result: [Cloudflare.BillingSpendPoliciesPolicyActivityEvent]
        public var resultInfo: Cloudflare.BillingSpendPoliciesPolicyActivityResponse.ResultInfo

        public init(
            errors: [Cloudflare.BillingSpendPoliciesMessage],
            messages: [Cloudflare.BillingSpendPoliciesMessage],
            result: [Cloudflare.BillingSpendPoliciesPolicyActivityEvent],
            resultInfo: Cloudflare.BillingSpendPoliciesPolicyActivityResponse.ResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.BillingSpendPoliciesMessage],
            messages: [Cloudflare.BillingSpendPoliciesMessage],
            success: Cloudflare.BillingSpendPoliciesPolicyActivityResponse.Success,
            result: [Cloudflare.BillingSpendPoliciesPolicyActivityEvent],
            resultInfo: Cloudflare.BillingSpendPoliciesPolicyActivityResponse.ResultInfo
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyActivityResponse.Success {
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

extension Cloudflare.BillingSpendPoliciesPolicyActivityResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyActivityResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var cursor: String?

        public init(count: Int64, cursor: String? = nil) {
            self.count = count
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelConfiguration: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var config: Cloudflare.TunnelConfig?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var source: Cloudflare.TunnelConfiguration.Source?
        public var tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var version: Int64?

        public init(
            accountId: String? = nil,
            config: Cloudflare.TunnelConfig? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            source: Cloudflare.TunnelConfiguration.Source? = nil,
            tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            version: Int64? = nil
        ) {
            self.accountId = accountId
            self.config = config
            self.createdAt = createdAt
            self.source = source
            self.tunnelId = tunnelId
            self.version = version
        }
    }
}

extension Cloudflare.TunnelConfiguration.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "local": .local
            case "cloudflare": .cloudflare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .local: "local"
        case .cloudflare: "cloudflare"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TunnelConfiguration {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case local
        case cloudflare
        case other(String)
    }
}

extension Cloudflare {
    public enum CloudforceOneEventsPirDefinition: Hashable, Sendable, JSON.Coded {
        indirect case managed(Cloudflare.CloudforceOneEventsPirDefinition.Managed)
        indirect case custom(Cloudflare.CloudforceOneEventsPirDefinition.Custom)
        case other(JSON)
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.EventSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "operational": .operational
            case "analytics": .analytics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operational: "operational"
        case .analytics: "analytics"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Inherit.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Inherit {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inherit
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Replace.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Replace {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replace
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("replace") { return .replace(try Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Replace.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("inherit") { return .inherit(try Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Inherit.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inherit(let value): try Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Inherit.coder.json(value)
                case .replace(let value): try Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Replace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inherit: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Inherit.Mode

        public init() {
            self.mode = .inherit
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Inherit.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Replace.Mode
        public var value: String

        public init(value: String) {
            self.value = value
            self.mode = .replace
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Replace.Mode, value: String) {
            self.mode = mode
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Inherit.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Inherit {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case inherit
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Replace.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Replace {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case replace
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("replace") { return .replace(try Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Replace.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("inherit") { return .inherit(try Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Inherit.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .inherit(let value): try Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Inherit.coder.json(value)
                case .replace(let value): try Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Replace.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Inherit: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Inherit.Mode

        public init() {
            self.mode = .inherit
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Inherit.Mode) {
            self.mode = mode
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Replace.Mode
        public var value: String

        public init(value: String) {
            self.value = value
            self.mode = .replace
        }

        private init(mode: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Replace.Mode, value: String) {
            self.mode = mode
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CriterionSelections: Hashable, Sendable, JSON.Coded {
        public var add: [String]?
        public var remove: [String]?

        public init(add: [String]? = nil, remove: [String]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed {
    public enum EventSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operational
        case analytics
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managed
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed {
    public enum Question: Hashable, Sendable, JSON.Coded {
        indirect case inherit(Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Inherit)
        indirect case replace(Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question.Replace)
        case other(JSON)
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Managed {
    public enum Title: Hashable, Sendable, JSON.Coded {
        indirect case inherit(Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Inherit)
        indirect case replace(Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title.Replace)
        case other(JSON)
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Custom.EventSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "operational": .operational
            case "analytics": .analytics
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operational: "operational"
        case .analytics: "analytics"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Custom.Mode {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Custom {
    public enum EventSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operational
        case analytics
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition.Custom {
    public enum Mode: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case custom
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("custom") { return .custom(try Cloudflare.CloudforceOneEventsPirDefinition.Custom.coder.parse(json: json)) }
                if json.isObject && json["mode"] == .string("managed") { return .managed(try Cloudflare.CloudforceOneEventsPirDefinition.Managed.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .managed(let value): try Cloudflare.CloudforceOneEventsPirDefinition.Managed.coder.json(value)
                case .custom(let value): try Cloudflare.CloudforceOneEventsPirDefinition.Custom.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Managed: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Mode
        public var schemaVersion: Int64
        public var topicId: String
        public var additionalCriteria: [Cloudflare.CloudforceOneEventsPirRelevanceCriterion]?
        public var criterionSelections: Cloudflare.CloudforceOneEventsPirDefinition.Managed.CriterionSelections?
        public var eventSource: Cloudflare.CloudforceOneEventsPirDefinition.Managed.EventSource?
        public var question: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question?
        public var selections: Cloudflare.CloudforceOneEventsPirSelections?
        public var title: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title?

        public init(
            schemaVersion: Int64,
            topicId: String,
            additionalCriteria: [Cloudflare.CloudforceOneEventsPirRelevanceCriterion]? = nil,
            criterionSelections: Cloudflare.CloudforceOneEventsPirDefinition.Managed.CriterionSelections? = nil,
            eventSource: Cloudflare.CloudforceOneEventsPirDefinition.Managed.EventSource? = nil,
            question: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question? = nil,
            selections: Cloudflare.CloudforceOneEventsPirSelections? = nil,
            title: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title? = nil
        ) {
            self.schemaVersion = schemaVersion
            self.topicId = topicId
            self.additionalCriteria = additionalCriteria
            self.criterionSelections = criterionSelections
            self.eventSource = eventSource
            self.question = question
            self.selections = selections
            self.title = title
            self.mode = .managed
        }

        private init(
            mode: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Mode,
            schemaVersion: Int64,
            topicId: String,
            additionalCriteria: [Cloudflare.CloudforceOneEventsPirRelevanceCriterion]?,
            criterionSelections: Cloudflare.CloudforceOneEventsPirDefinition.Managed.CriterionSelections?,
            eventSource: Cloudflare.CloudforceOneEventsPirDefinition.Managed.EventSource?,
            question: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Question?,
            selections: Cloudflare.CloudforceOneEventsPirSelections?,
            title: Cloudflare.CloudforceOneEventsPirDefinition.Managed.Title?
        ) {
            self.mode = mode
            self.schemaVersion = schemaVersion
            self.topicId = topicId
            self.additionalCriteria = additionalCriteria
            self.criterionSelections = criterionSelections
            self.eventSource = eventSource
            self.question = question
            self.selections = selections
            self.title = title
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirDefinition {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Custom: Hashable, Sendable, JSON.Coded {
        public let mode: Cloudflare.CloudforceOneEventsPirDefinition.Custom.Mode
        public var question: String
        public var relevanceCriteria: [Cloudflare.CloudforceOneEventsPirRelevanceCriterion]
        public var schemaVersion: Int64
        public var title: String
        public var eventSource: Cloudflare.CloudforceOneEventsPirDefinition.Custom.EventSource?
        public var selections: Cloudflare.CloudforceOneEventsPirSelections?

        public init(
            question: String,
            relevanceCriteria: [Cloudflare.CloudforceOneEventsPirRelevanceCriterion],
            schemaVersion: Int64,
            title: String,
            eventSource: Cloudflare.CloudforceOneEventsPirDefinition.Custom.EventSource? = nil,
            selections: Cloudflare.CloudforceOneEventsPirSelections? = nil
        ) {
            self.question = question
            self.relevanceCriteria = relevanceCriteria
            self.schemaVersion = schemaVersion
            self.title = title
            self.eventSource = eventSource
            self.selections = selections
            self.mode = .custom
        }

        private init(
            mode: Cloudflare.CloudforceOneEventsPirDefinition.Custom.Mode,
            question: String,
            relevanceCriteria: [Cloudflare.CloudforceOneEventsPirRelevanceCriterion],
            schemaVersion: Int64,
            title: String,
            eventSource: Cloudflare.CloudforceOneEventsPirDefinition.Custom.EventSource?,
            selections: Cloudflare.CloudforceOneEventsPirSelections?
        ) {
            self.mode = mode
            self.question = question
            self.relevanceCriteria = relevanceCriteria
            self.schemaVersion = schemaVersion
            self.title = title
            self.eventSource = eventSource
            self.selections = selections
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscInterconnectList: Hashable, Sendable, JSON.Coded {
        public var items: [Cloudflare.NscInterconnect]
        public var next: Int32?

        public init(items: [Cloudflare.NscInterconnect], next: Int32? = nil) {
            self.items = items
            self.next = next
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcApplicationVersion: Hashable, Sendable, JSON.Coded {
        public var configuration: Cloudflare.CcModifyUserDeploymentConfiguration
        public var percentage: Int64
        public var version: Int64

        public init(configuration: Cloudflare.CcModifyUserDeploymentConfiguration, percentage: Int64, version: Int64) {
            self.configuration = configuration
            self.percentage = percentage
            self.version = version
        }
    }
}
