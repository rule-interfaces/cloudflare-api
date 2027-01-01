public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRequestsRequestListItem: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var priority: Cloudflare.CloudforceOneRequestsRequestListItem.Priority
        public var request: String
        public var summary: String
        public var tlp: Cloudflare.CloudforceOneRequestsRequestListItem.Tlp
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var completed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var messageTokens: Int64?
        public var readableId: String?
        public var status: Cloudflare.CloudforceOneRequestsRequestListItem.Status?
        public var tokens: Int64?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            priority: Cloudflare.CloudforceOneRequestsRequestListItem.Priority,
            request: String,
            summary: String,
            tlp: Cloudflare.CloudforceOneRequestsRequestListItem.Tlp,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            completed: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            messageTokens: Int64? = nil,
            readableId: String? = nil,
            status: Cloudflare.CloudforceOneRequestsRequestListItem.Status? = nil,
            tokens: Int64? = nil
        ) {
            self.created = created
            self.id = id
            self.priority = priority
            self.request = request
            self.summary = summary
            self.tlp = tlp
            self.updated = updated
            self.completed = completed
            self.messageTokens = messageTokens
            self.readableId = readableId
            self.status = status
            self.tokens = tokens
        }
    }
}

extension Cloudflare.CloudforceOneRequestsRequestListItem.Priority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "routine": .routine
            case "high": .high
            case "urgent": .urgent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .routine: "routine"
        case .high: "high"
        case .urgent: "urgent"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRequestsRequestListItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "open": .open
            case "accepted": .accepted
            case "reported": .reported
            case "approved": .approved
            case "completed": .completed
            case "declined": .declined
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "open"
        case .accepted: "accepted"
        case .reported: "reported"
        case .approved: "approved"
        case .completed: "completed"
        case .declined: "declined"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRequestsRequestListItem.Tlp {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "clear": .clear
            case "amber": .amber
            case "amber-strict": .amberStrict
            case "green": .green
            case "red": .red
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clear: "clear"
        case .amber: "amber"
        case .amberStrict: "amber-strict"
        case .green: "green"
        case .red: "red"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRequestsRequestListItem {
    public enum Priority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case routine
        case high
        case urgent
        case other(String)
    }
}

extension Cloudflare.CloudforceOneRequestsRequestListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case accepted
        case reported
        case approved
        case completed
        case declined
        case other(String)
    }
}

extension Cloudflare.CloudforceOneRequestsRequestListItem {
    public enum Tlp: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clear
        case amber
        case amberStrict
        case green
        case red
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneSuccessResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneResubmitApprovalResponse: Hashable, Sendable, JSON.Coded {
        public var approvalId: Double
        public var message: String
        public let requiresApproval: Cloudflare.CloudforceOneResubmitApprovalResponse.RequiresApproval
        public var revisionNumber: Int64
        public var supersedesApprovalId: Double

        public init(approvalId: Double, message: String, revisionNumber: Int64, supersedesApprovalId: Double) {
            self.approvalId = approvalId
            self.message = message
            self.revisionNumber = revisionNumber
            self.supersedesApprovalId = supersedesApprovalId
            self.requiresApproval = .`true`
        }

        private init(approvalId: Double, message: String, requiresApproval: Cloudflare.CloudforceOneResubmitApprovalResponse.RequiresApproval, revisionNumber: Int64, supersedesApprovalId: Double) {
            self.approvalId = approvalId
            self.message = message
            self.requiresApproval = requiresApproval
            self.revisionNumber = revisionNumber
            self.supersedesApprovalId = supersedesApprovalId
        }
    }
}

extension Cloudflare.CloudforceOneResubmitApprovalResponse.RequiresApproval {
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

extension Cloudflare.CloudforceOneResubmitApprovalResponse {
    public enum RequiresApproval: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneAccountExemptions: Hashable, Sendable, JSON.Coded {
        public var namespace: [String]
        public var tagMatch: [String]
        public var workerName: [String]

        public init(namespace: [String], tagMatch: [String], workerName: [String]) {
            self.namespace = namespace
            self.tagMatch = tagMatch
            self.workerName = workerName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneExemptionUpdateEntry: Hashable, Sendable, JSON.Coded {
        public var newPattern: String
        public var oldPattern: String

        public init(newPattern: String, oldPattern: String) {
            self.newPattern = newPattern
            self.oldPattern = oldPattern
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneStatsResponse: Hashable, Sendable, JSON.Coded {
        public var pendingApprovals: Double
        public var rulesByNamespace: [String: Double]
        public var totalRules: Double

        public init(pendingApprovals: Double, rulesByNamespace: [String: Double], totalRules: Double) {
            self.pendingApprovals = pendingApprovals
            self.rulesByNamespace = rulesByNamespace
            self.totalRules = totalRules
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneMetaInputEntry: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: Cloudflare.CloudforceOneMetaInputEntry.Value

        public init(key: String, value: Cloudflare.CloudforceOneMetaInputEntry.Value) {
            self.key = key
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneMetaInputEntry.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneMetaInputEntry {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Cloudflare.Fields.TypeValue

        public init(name: String, type: Cloudflare.Fields.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.Fields.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "integer": .integer
            case "float": .float
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .integer: "integer"
        case .float: "float"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Fields {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case integer
        case float
        case boolean
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEmailRuleValidationResponse: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var compiledYara: String?
        public var error: String?

        public init(valid: Bool, compiledYara: String? = nil, error: String? = nil) {
            self.valid = valid
            self.compiledYara = compiledYara
            self.error = error
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneApprovalPendingResponse: Hashable, Sendable, JSON.Coded {
        public var approvalId: Double
        public var message: String

        public init(approvalId: Double, message: String) {
            self.approvalId = approvalId
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneValidationResponse: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var error: String?

        public init(valid: Bool, error: String? = nil) {
            self.valid = valid
            self.error = error
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRuleAction: Hashable, Sendable, JSON.Coded {
        public var actionConfig: [String: Cloudflare.CloudforceOneRuleAction.ActionConfig]
        public var actionType: Cloudflare.CloudforceOneRuleAction.ActionType
        public var enabled: Bool?

        public init(actionConfig: [String: Cloudflare.CloudforceOneRuleAction.ActionConfig], actionType: Cloudflare.CloudforceOneRuleAction.ActionType, enabled: Bool? = nil) {
            self.actionConfig = actionConfig
            self.actionType = actionType
            self.enabled = enabled
        }
    }
}

extension Cloudflare.CloudforceOneRuleAction.ActionConfig {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(String.coder).parse(json: json)) }
                if json.isObject { return .object(try JSON.Dictionary(String.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .list(let value): try JSON.Array(String.coder).json(value)
                case .object(let value): try JSON.Dictionary(String.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneRuleAction.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "alert_gchat": .alertGchat
            case "webhook": .webhook
            case "logging": .logging
            case "email": .email
            case "pipeline": .pipeline
            case "remediation": .remediation
            case "throttle": .throttle
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .alertGchat: "alert_gchat"
        case .webhook: "webhook"
        case .logging: "logging"
        case .email: "email"
        case .pipeline: "pipeline"
        case .remediation: "remediation"
        case .throttle: "throttle"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRuleAction {
    public enum ActionConfig: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        indirect case list([String])
        indirect case object([String: String])
        case other(JSON)
    }
}

extension Cloudflare.CloudforceOneRuleAction {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case alertGchat
        case webhook
        case logging
        case email
        case pipeline
        case remediation
        case throttle
        case delete
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneDeleteAllResponse: Hashable, Sendable, JSON.Coded {
        public var deleted: Double

        public init(deleted: Double) {
            self.deleted = deleted
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOnePortScanApiScanConfig: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var frequency: Int64
        public var id: String
        public var ips: [String]
        public var ports: [String]

        public init(accountId: String, frequency: Int64, id: String, ips: [String], ports: [String]) {
            self.accountId = accountId
            self.frequency = frequency
            self.id = id
            self.ips = ips
            self.ports = ports
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors9: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Cloudflare.Errors9.Code?

        public init(message: String, code: Cloudflare.Errors9.Code? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.Errors9.Code {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Errors9 {
    public enum Code: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteDeleteDomainQueryReply: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var success: Bool

        public init(message: String, success: Bool) {
            self.message = message
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields2: Hashable, Sendable, JSON.Coded {
        @Named("discoveryDate")
        public var discoveryDate: String?
        public var domain: String?
        @Named("generationDate")
        public var generationDate: String?
        public var jurisdiction: String?
        @Named("registrantEmail")
        public var registrantEmail: String?
        public var registrar: String?
        @Named("registrarEmail")
        public var registrarEmail: String?
        @Named("resolutionByDate")
        public var resolutionByDate: String?
        @Named("senderCompany")
        public var senderCompany: String?
        @Named("senderEmail")
        public var senderEmail: String?
        @Named("senderName")
        public var senderName: String?
        @Named("senderTitle")
        public var senderTitle: String?
        @Named("trademarkName")
        public var trademarkName: String?
        @Named("trademarkNumber")
        public var trademarkNumber: String?
        @Named("trademarkOwner")
        public var trademarkOwner: String?

        public init(
            discoveryDate: String? = nil,
            domain: String? = nil,
            generationDate: String? = nil,
            jurisdiction: String? = nil,
            registrantEmail: String? = nil,
            registrar: String? = nil,
            registrarEmail: String? = nil,
            resolutionByDate: String? = nil,
            senderCompany: String? = nil,
            senderEmail: String? = nil,
            senderName: String? = nil,
            senderTitle: String? = nil,
            trademarkName: String? = nil,
            trademarkNumber: String? = nil,
            trademarkOwner: String? = nil
        ) {
            self.discoveryDate = discoveryDate
            self.domain = domain
            self.generationDate = generationDate
            self.jurisdiction = jurisdiction
            self.registrantEmail = registrantEmail
            self.registrar = registrar
            self.registrarEmail = registrarEmail
            self.resolutionByDate = resolutionByDate
            self.senderCompany = senderCompany
            self.senderEmail = senderEmail
            self.senderName = senderName
            self.senderTitle = senderTitle
            self.trademarkName = trademarkName
            self.trademarkNumber = trademarkNumber
            self.trademarkOwner = trademarkOwner
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteColumnDeleteReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.DeleteColumnDeleteReply.Result

        public init(result: Cloudflare.DeleteColumnDeleteReply.Result) {
            self.result = result
        }
    }
}

extension Cloudflare.DeleteColumnDeleteReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var position: Double
        public var required: Bool
        public var type: String

        public init(id: String, name: String, position: Double, required: Bool, type: String) {
            self.id = id
            self.name = name
            self.position = position
            self.required = required
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Columns: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Cloudflare.Columns.TypeValue
        public var `default`: JSON?
        public var required: Bool?

        public init(name: String, type: Cloudflare.Columns.TypeValue, default: JSON? = nil, required: Bool? = nil) {
            self.name = name
            self.type = type
            self.`default` = `default`
            self.required = required
        }
    }
}

extension Cloudflare.Columns.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "boolean": .boolean
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .boolean: "boolean"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Columns {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case boolean
        case date
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEventsPirOrganizationType: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var label: String
        public var sectors: [Cloudflare.CloudforceOneEventsPirOrganizationType.Sectors]
        public var suggestedProtectedTargets: [Cloudflare.CloudforceOneEventsPirOrganizationType.SuggestedProtectedTargets]

        public init(
            description: String,
            id: String,
            label: String,
            sectors: [Cloudflare.CloudforceOneEventsPirOrganizationType.Sectors],
            suggestedProtectedTargets: [Cloudflare.CloudforceOneEventsPirOrganizationType.SuggestedProtectedTargets]
        ) {
            self.description = description
            self.id = id
            self.label = label
            self.sectors = sectors
            self.suggestedProtectedTargets = suggestedProtectedTargets
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirOrganizationType.Sectors {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aerospace": .aerospace
            case "agriculture": .agriculture
            case "automotive": .automotive
            case "chemical": .chemical
            case "commercial": .commercial
            case "communications": .communications
            case "construction": .construction
            case "defense": .defense
            case "education": .education
            case "energy": .energy
            case "entertainment": .entertainment
            case "financial-services": .financialServices
            case "government-local": .governmentLocal
            case "government-national": .governmentNational
            case "government-public-services": .governmentPublicServices
            case "government-regional": .governmentRegional
            case "healthcare": .healthcare
            case "hospitality-leisure": .hospitalityLeisure
            case "infrastructure": .infrastructure
            case "insurance": .insurance
            case "manufacturing": .manufacturing
            case "mining": .mining
            case "non-profit": .nonProfit
            case "pharmaceuticals": .pharmaceuticals
            case "professional-services": .professionalServices
            case "retail": .retail
            case "technology": .technology
            case "telecommunications": .telecommunications
            case "transportation": .transportation
            case "utilities": .utilities
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aerospace: "aerospace"
        case .agriculture: "agriculture"
        case .automotive: "automotive"
        case .chemical: "chemical"
        case .commercial: "commercial"
        case .communications: "communications"
        case .construction: "construction"
        case .defense: "defense"
        case .education: "education"
        case .energy: "energy"
        case .entertainment: "entertainment"
        case .financialServices: "financial-services"
        case .governmentLocal: "government-local"
        case .governmentNational: "government-national"
        case .governmentPublicServices: "government-public-services"
        case .governmentRegional: "government-regional"
        case .healthcare: "healthcare"
        case .hospitalityLeisure: "hospitality-leisure"
        case .infrastructure: "infrastructure"
        case .insurance: "insurance"
        case .manufacturing: "manufacturing"
        case .mining: "mining"
        case .nonProfit: "non-profit"
        case .pharmaceuticals: "pharmaceuticals"
        case .professionalServices: "professional-services"
        case .retail: "retail"
        case .technology: "technology"
        case .telecommunications: "telecommunications"
        case .transportation: "transportation"
        case .utilities: "utilities"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirOrganizationType.SuggestedProtectedTargets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "organization": .organization
            case "customers": .customers
            case "employees": .employees
            case "executives": .executives
            case "partners": .partners
            case "events": .events
            case "products-infrastructure": .productsInfrastructure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "organization"
        case .customers: "customers"
        case .employees: "employees"
        case .executives: "executives"
        case .partners: "partners"
        case .events: "events"
        case .productsInfrastructure: "products-infrastructure"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirOrganizationType {
    public enum Sectors: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aerospace
        case agriculture
        case automotive
        case chemical
        case commercial
        case communications
        case construction
        case defense
        case education
        case energy
        case entertainment
        case financialServices
        case governmentLocal
        case governmentNational
        case governmentPublicServices
        case governmentRegional
        case healthcare
        case hospitalityLeisure
        case infrastructure
        case insurance
        case manufacturing
        case mining
        case nonProfit
        case pharmaceuticals
        case professionalServices
        case retail
        case technology
        case telecommunications
        case transportation
        case utilities
        case other(String)
    }
}

extension Cloudflare.CloudforceOneEventsPirOrganizationType {
    public enum SuggestedProtectedTargets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case customers
        case employees
        case executives
        case partners
        case events
        case productsInfrastructure
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEventsPirTopicFamily: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var label: String

        public init(id: String, label: String) {
            self.id = id
            self.label = label
        }
    }
}
