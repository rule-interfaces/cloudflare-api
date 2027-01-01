public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionSynProtectionRule: Hashable, Sendable, JSON.Coded {
        public var burstSensitivity: String
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var mitigationType: String
        public var mode: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var rateSensitivity: String
        public var scope: String

        public init(
            burstSensitivity: String,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            mitigationType: String,
            mode: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            rateSensitivity: String,
            scope: String
        ) {
            self.burstSensitivity = burstSensitivity
            self.createdOn = createdOn
            self.id = id
            self.mitigationType = mitigationType
            self.mode = mode
            self.modifiedOn = modifiedOn
            self.name = name
            self.rateSensitivity = rateSensitivity
            self.scope = scope
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionTcpFlowProtectionRule: Hashable, Sendable, JSON.Coded {
        public var burstSensitivity: String
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var mode: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var rateSensitivity: String
        public var scope: String

        public init(
            burstSensitivity: String,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            mode: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            rateSensitivity: String,
            scope: String
        ) {
            self.burstSensitivity = burstSensitivity
            self.createdOn = createdOn
            self.id = id
            self.mode = mode
            self.modifiedOn = modifiedOn
            self.name = name
            self.rateSensitivity = rateSensitivity
            self.scope = scope
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AdvancedDdosProtectionProtectionStatus: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool

        public init(enabled: Bool) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsPaymentMethod: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var address2: String?
        public var bankAccountType: String?
        public var bankCode: String?
        public var bankCountry: String?
        public var bankName: String?
        public var bankRoutingNumber: String?
        public var cashappCashTag: String?
        public var city: String?
        public var country: String?
        public var `default`: Bool?
        public var deviceData: String?
        public var expirationDate: String?
        public var firstName: String?
        public var id: String?
        public var lastFour: String?
        public var lastName: String?
        public var nickName: String?
        public var paymentAccountEmail: String?
        public var paymentEmail: String?
        public var paymentGateway: String?
        public var paymentNonce: String?
        public var state: String?
        public var type: Cloudflare.BillSubsPaymentMethod.TypeValue?
        public var zipcode: String?

        public init(
            address: String? = nil,
            address2: String? = nil,
            bankAccountType: String? = nil,
            bankCode: String? = nil,
            bankCountry: String? = nil,
            bankName: String? = nil,
            bankRoutingNumber: String? = nil,
            cashappCashTag: String? = nil,
            city: String? = nil,
            country: String? = nil,
            default: Bool? = nil,
            deviceData: String? = nil,
            expirationDate: String? = nil,
            firstName: String? = nil,
            id: String? = nil,
            lastFour: String? = nil,
            lastName: String? = nil,
            nickName: String? = nil,
            paymentAccountEmail: String? = nil,
            paymentEmail: String? = nil,
            paymentGateway: String? = nil,
            paymentNonce: String? = nil,
            state: String? = nil,
            type: Cloudflare.BillSubsPaymentMethod.TypeValue? = nil,
            zipcode: String? = nil
        ) {
            self.address = address
            self.address2 = address2
            self.bankAccountType = bankAccountType
            self.bankCode = bankCode
            self.bankCountry = bankCountry
            self.bankName = bankName
            self.bankRoutingNumber = bankRoutingNumber
            self.cashappCashTag = cashappCashTag
            self.city = city
            self.country = country
            self.`default` = `default`
            self.deviceData = deviceData
            self.expirationDate = expirationDate
            self.firstName = firstName
            self.id = id
            self.lastFour = lastFour
            self.lastName = lastName
            self.nickName = nickName
            self.paymentAccountEmail = paymentAccountEmail
            self.paymentEmail = paymentEmail
            self.paymentGateway = paymentGateway
            self.paymentNonce = paymentNonce
            self.state = state
            self.type = type
            self.zipcode = zipcode
        }
    }
}

extension Cloudflare.BillSubsPaymentMethod.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREDIT_CARD": .creditCard
            case "PAYPAL": .paypal
            case "CASHAPP": .cashapp
            case "SEPA_DEBIT": .sepaDebit
            case "LINK": .link
            case "ACH_DIRECT_DEBIT": .achDirectDebit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .creditCard: "CREDIT_CARD"
        case .paypal: "PAYPAL"
        case .cashapp: "CASHAPP"
        case .sepaDebit: "SEPA_DEBIT"
        case .link: "LINK"
        case .achDirectDebit: "ACH_DIRECT_DEBIT"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillSubsPaymentMethod {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case creditCard
        case paypal
        case cashapp
        case sepaDebit
        case link
        case achDirectDebit
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesPipelineExtended: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var id: String
        public var modifiedAt: String
        public var name: String
        public var outdated: Bool
        public var sql: String
        public var status: String
        public var tables: [Cloudflare.CloudflarePipelinesPipelineExtended.Tables]
        public var failureReason: String?

        public init(
            createdAt: String,
            id: String,
            modifiedAt: String,
            name: String,
            outdated: Bool,
            sql: String,
            status: String,
            tables: [Cloudflare.CloudflarePipelinesPipelineExtended.Tables],
            failureReason: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.outdated = outdated
            self.sql = sql
            self.status = status
            self.tables = tables
            self.failureReason = failureReason
        }
    }
}

extension Cloudflare.CloudflarePipelinesPipelineExtended.Tables.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "stream": .stream
            case "sink": .sink
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .stream: "stream"
        case .sink: "sink"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudflarePipelinesPipelineExtended.Tables {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case stream
        case sink
        case other(String)
    }
}

extension Cloudflare.CloudflarePipelinesPipelineExtended {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tables: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var latest: Int64
        public var name: String
        public var type: Cloudflare.CloudflarePipelinesPipelineExtended.Tables.TypeValue
        public var version: Int64

        public init(id: String, latest: Int64, name: String, type: Cloudflare.CloudflarePipelinesPipelineExtended.Tables.TypeValue, version: Int64) {
            self.id = id
            self.latest = latest
            self.name = name
            self.type = type
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesSinkJsonFormat: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.CloudflarePipelinesSinkJsonFormat.TypeValue
        public var decimalEncoding: Cloudflare.CloudflarePipelinesSinkJsonFormat.DecimalEncoding?
        public var timestampFormat: Cloudflare.CloudflarePipelinesSinkJsonFormat.TimestampFormat?
        public var unstructured: Bool?
        public var compression: Cloudflare.CloudflarePipelinesSinkJsonFormat.Compression?

        public init(
            decimalEncoding: Cloudflare.CloudflarePipelinesSinkJsonFormat.DecimalEncoding? = nil,
            timestampFormat: Cloudflare.CloudflarePipelinesSinkJsonFormat.TimestampFormat? = nil,
            unstructured: Bool? = nil,
            compression: Cloudflare.CloudflarePipelinesSinkJsonFormat.Compression? = nil
        ) {
            self.decimalEncoding = decimalEncoding
            self.timestampFormat = timestampFormat
            self.unstructured = unstructured
            self.compression = compression
            self.type = .json
        }

        private init(
            type: Cloudflare.CloudflarePipelinesSinkJsonFormat.TypeValue,
            decimalEncoding: Cloudflare.CloudflarePipelinesSinkJsonFormat.DecimalEncoding?,
            timestampFormat: Cloudflare.CloudflarePipelinesSinkJsonFormat.TimestampFormat?,
            unstructured: Bool?,
            compression: Cloudflare.CloudflarePipelinesSinkJsonFormat.Compression?
        ) {
            self.type = type
            self.decimalEncoding = decimalEncoding
            self.timestampFormat = timestampFormat
            self.unstructured = unstructured
            self.compression = compression
        }
    }
}

extension Cloudflare.CloudflarePipelinesSinkJsonFormat.DecimalEncoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "number": .number
            case "string": .string
            case "bytes": .bytes
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .number: "number"
        case .string: "string"
        case .bytes: "bytes"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudflarePipelinesSinkJsonFormat.TimestampFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rfc3339": .rfc3339
            case "unix_millis": .unixMillis
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rfc3339: "rfc3339"
        case .unixMillis: "unix_millis"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudflarePipelinesSinkJsonFormat.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "uncompressed": .uncompressed
            case "gzip": .gzip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .uncompressed: "uncompressed"
        case .gzip: "gzip"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudflarePipelinesSinkJsonFormat.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudflarePipelinesSinkJsonFormat {
    public enum DecimalEncoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case number
        case string
        case bytes
        case other(String)
    }
}

extension Cloudflare.CloudflarePipelinesSinkJsonFormat {
    public enum TimestampFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rfc3339
        case unixMillis
        case other(String)
    }
}

extension Cloudflare.CloudflarePipelinesSinkJsonFormat {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case uncompressed
        case gzip
        case other(String)
    }
}

extension Cloudflare.CloudflarePipelinesSinkJsonFormat {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesPipelineEdge: Hashable, Sendable, JSON.Coded {
        public var destId: Int32
        public var edgeType: String
        public var keyType: String
        public var srcId: Int32
        public var valueType: String

        public init(destId: Int32, edgeType: String, keyType: String, srcId: Int32, valueType: String) {
            self.destId = destId
            self.edgeType = edgeType
            self.keyType = keyType
            self.srcId = srcId
            self.valueType = valueType
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflarePipelinesPipelineNode: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var nodeId: Int32
        public var `operator`: String
        public var parallelism: Int32

        public init(description: String, nodeId: Int32, operator: String, parallelism: Int32) {
            self.description = description
            self.nodeId = nodeId
            self.`operator` = `operator`
            self.parallelism = parallelism
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Caller: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: Cloudflare.Caller.TypeValue?
        @Named("user_Id")
        public var userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(name: String? = nil, type: Cloudflare.Caller.TypeValue? = nil, userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.name = name
            self.type = type
            self.userId = userId
        }
    }
}

extension Cloudflare.Caller.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ORGANIZATION": .organization
            case "USER": .user
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .organization: "ORGANIZATION"
        case .user: "USER"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Caller {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case organization
        case user
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlexandriaApplicationListItem: Hashable, Sendable, JSON.Coded {
        public var id: Int64
        public var applicationConfidenceScore: Double?
        public var applicationScoreComposition: JSON?
        public var applicationSource: String?
        public var applicationType: String?
        public var applicationTypeDescription: String?
        public var categoryId: Int64?
        public var createdAt: String?
        public var genAiScore: Double?
        public var hostnames: [String]?
        public var humanId: String?
        public var ipSubnets: [String]?
        public var name: String?
        public var portProtocols: [String]?
        public var reviewStatus: Cloudflare.AlexandriaApplicationListItem.ReviewStatus?
        public var supportDomains: [String]?
        public var supported: [Cloudflare.AlexandriaApplicationListItem.Supported]?
        public var updatedAt: String?
        public var version: String?

        public init(
            id: Int64,
            applicationConfidenceScore: Double? = nil,
            applicationScoreComposition: JSON? = nil,
            applicationSource: String? = nil,
            applicationType: String? = nil,
            applicationTypeDescription: String? = nil,
            categoryId: Int64? = nil,
            createdAt: String? = nil,
            genAiScore: Double? = nil,
            hostnames: [String]? = nil,
            humanId: String? = nil,
            ipSubnets: [String]? = nil,
            name: String? = nil,
            portProtocols: [String]? = nil,
            reviewStatus: Cloudflare.AlexandriaApplicationListItem.ReviewStatus? = nil,
            supportDomains: [String]? = nil,
            supported: [Cloudflare.AlexandriaApplicationListItem.Supported]? = nil,
            updatedAt: String? = nil,
            version: String? = nil
        ) {
            self.id = id
            self.applicationConfidenceScore = applicationConfidenceScore
            self.applicationScoreComposition = applicationScoreComposition
            self.applicationSource = applicationSource
            self.applicationType = applicationType
            self.applicationTypeDescription = applicationTypeDescription
            self.categoryId = categoryId
            self.createdAt = createdAt
            self.genAiScore = genAiScore
            self.hostnames = hostnames
            self.humanId = humanId
            self.ipSubnets = ipSubnets
            self.name = name
            self.portProtocols = portProtocols
            self.reviewStatus = reviewStatus
            self.supportDomains = supportDomains
            self.supported = supported
            self.updatedAt = updatedAt
            self.version = version
        }
    }
}

extension Cloudflare.AlexandriaApplicationListItem.ReviewStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "unapproved": .unapproved
            case "in_review": .inReview
            case "unreviewed": .unreviewed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .unapproved: "unapproved"
        case .inReview: "in_review"
        case .unreviewed: "unreviewed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AlexandriaApplicationListItem.Supported {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GATEWAY": .gateway
            case "ACCESS": .access
            case "CASB": .casb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gateway: "GATEWAY"
        case .access: "ACCESS"
        case .casb: "CASB"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AlexandriaApplicationListItem {
    public enum ReviewStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case unapproved
        case inReview
        case unreviewed
        case other(String)
    }
}

extension Cloudflare.AlexandriaApplicationListItem {
    public enum Supported: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gateway
        case access
        case casb
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlexandriaApplicationReference: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var type: String

        public init(id: String, name: String, type: String) {
            self.id = id
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlexandriaApplication: Hashable, Sendable, JSON.Coded {
        public var applicationConfidenceScore: Double
        public var applicationSource: String
        public var applicationType: String
        public var applicationTypeDescription: String
        public var categoryId: Int64
        public var createdAt: String
        public var genAiScore: Double
        public var hostnames: [String]
        public var humanId: String
        public var id: Int64
        public var ipSubnets: [String]
        public var name: String
        public var portProtocols: [String]
        public var supportDomains: [String]
        public var supported: [Cloudflare.AlexandriaApplication.Supported]
        public var updatedAt: String
        public var version: String
        public var applicationScoreComposition: JSON?

        public init(
            applicationConfidenceScore: Double,
            applicationSource: String,
            applicationType: String,
            applicationTypeDescription: String,
            categoryId: Int64,
            createdAt: String,
            genAiScore: Double,
            hostnames: [String],
            humanId: String,
            id: Int64,
            ipSubnets: [String],
            name: String,
            portProtocols: [String],
            supportDomains: [String],
            supported: [Cloudflare.AlexandriaApplication.Supported],
            updatedAt: String,
            version: String,
            applicationScoreComposition: JSON? = nil
        ) {
            self.applicationConfidenceScore = applicationConfidenceScore
            self.applicationSource = applicationSource
            self.applicationType = applicationType
            self.applicationTypeDescription = applicationTypeDescription
            self.categoryId = categoryId
            self.createdAt = createdAt
            self.genAiScore = genAiScore
            self.hostnames = hostnames
            self.humanId = humanId
            self.id = id
            self.ipSubnets = ipSubnets
            self.name = name
            self.portProtocols = portProtocols
            self.supportDomains = supportDomains
            self.supported = supported
            self.updatedAt = updatedAt
            self.version = version
            self.applicationScoreComposition = applicationScoreComposition
        }
    }
}

extension Cloudflare.AlexandriaApplication.Supported {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GATEWAY": .gateway
            case "ACCESS": .access
            case "CASB": .casb
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gateway: "GATEWAY"
        case .access: "ACCESS"
        case .casb: "CASB"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AlexandriaApplication {
    public enum Supported: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gateway
        case access
        case casb
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AlexandriaCategory: Hashable, Sendable, JSON.Coded {
        public var createdAt: String
        public var description: String
        public var id: Int64
        public var name: String

        public init(createdAt: String, description: String, id: Int64, name: String) {
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsCancelReason: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var other: String?
        public var reasonCode: [String]?
        public var submitted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var subscriptionId: String?

        public init(id: String? = nil, other: String? = nil, reasonCode: [String]? = nil, submitted: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, subscriptionId: String? = nil) {
            self.id = id
            self.other = other
            self.reasonCode = reasonCode
            self.submitted = submitted
            self.subscriptionId = subscriptionId
        }
    }
}

extension Cloudflare {
    public enum Calculations: Hashable, Sendable, JSON.Coded {
        indirect case object(Cloudflare.Calculations.Object)
        indirect case object2(Cloudflare.Calculations.Object2)
        case other(JSON)
    }
}

extension Cloudflare.Calculations.Object.KeyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "number": .number
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Calculations.Object.Operator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "COUNT": .count2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .count2: "COUNT"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Calculations.Object {
    public enum KeyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case other(String)
    }
}

extension Cloudflare.Calculations.Object {
    public enum Operator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case count2
        case other(String)
    }
}

extension Cloudflare.Calculations.Object2.KeyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "number": .number
            case "boolean": .boolean
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .number: "number"
        case .boolean: "boolean"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Calculations.Object2 {
    public enum KeyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case number
        case boolean
        case other(String)
    }
}

extension Cloudflare.Calculations {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["key", "operator"]) { return .object2(try Cloudflare.Calculations.Object2.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["operator"]) { return .object(try Cloudflare.Calculations.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Cloudflare.Calculations.Object.coder.json(value)
                case .object2(let value): try Cloudflare.Calculations.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Calculations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var `operator`: Cloudflare.Calculations.Object.Operator
        public var alias: String?
        public var key: String?
        @Named("keyType")
        public var keyType: Cloudflare.Calculations.Object.KeyType?

        public init(operator: Cloudflare.Calculations.Object.Operator, alias: String? = nil, key: String? = nil, keyType: Cloudflare.Calculations.Object.KeyType? = nil) {
            self.`operator` = `operator`
            self.alias = alias
            self.key = key
            self.keyType = keyType
        }
    }
}

extension Cloudflare.Calculations {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var `operator`: String
        public var alias: String?
        @Named("keyType")
        public var keyType: Cloudflare.Calculations.Object2.KeyType?

        public init(key: String, operator: String, alias: String? = nil, keyType: Cloudflare.Calculations.Object2.KeyType? = nil) {
            self.key = key
            self.`operator` = `operator`
            self.alias = alias
            self.keyType = keyType
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsValidatedAddress: Hashable, Sendable, JSON.Coded {
        public var address: String?
        public var address2: String?
        public var city: String?
        public var country: String?
        public var state: String?
        public var validationCode: String?
        public var zipcode: String?

        public init(address: String? = nil, address2: String? = nil, city: String? = nil, country: String? = nil, state: String? = nil, validationCode: String? = nil, zipcode: String? = nil) {
            self.address = address
            self.address2 = address2
            self.city = city
            self.country = country
            self.state = state
            self.validationCode = validationCode
            self.zipcode = zipcode
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        @Named("dataSource")
        public var dataSource: Cloudflare.Annotations.DataSource
        public var description: String
        @Named("endDate")
        public var endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("eventType")
        public var eventType: Cloudflare.Annotations.EventType
        @Named("isInstantaneous")
        public var isInstantaneous: Bool
        @Named("linkedUrl")
        public var linkedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        @Named("startDate")
        public var startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var tags: [String]?

        public init(
            dataSource: Cloudflare.Annotations.DataSource,
            description: String,
            endDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            eventType: Cloudflare.Annotations.EventType,
            isInstantaneous: Bool,
            linkedUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            startDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            tags: [String]? = nil
        ) {
            self.dataSource = dataSource
            self.description = description
            self.endDate = endDate
            self.eventType = eventType
            self.isInstantaneous = isInstantaneous
            self.linkedUrl = linkedUrl
            self.startDate = startDate
            self.tags = tags
        }
    }
}

extension Cloudflare.Annotations.DataSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALL": .all
            case "AI_BOTS": .aiBots
            case "AI_GATEWAY": .aiGateway
            case "BGP": .bgp
            case "BOTS": .bots
            case "CONNECTION_ANOMALY": .connectionAnomaly
            case "CT": .ct
            case "DNS": .dns
            case "DNS_MAGNITUDE": .dnsMagnitude
            case "DNS_AS112": .dnsAs112
            case "DOS": .dos
            case "EMAIL_ROUTING": .emailRouting
            case "EMAIL_SECURITY": .emailSecurity
            case "FW": .fw
            case "FW_PG": .fwPg
            case "HTTP": .http
            case "HTTP_CONTROL": .httpControl
            case "HTTP_CRAWLER_REFERER": .httpCrawlerReferer
            case "HTTP_ORIGINS": .httpOrigins
            case "IQI": .iqi
            case "LEAKED_CREDENTIALS": .leakedCredentials
            case "NET": .net
            case "ROBOTS_TXT": .robotsTxt
            case "SPEED": .speed
            case "WORKERS_AI": .workersAi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "ALL"
        case .aiBots: "AI_BOTS"
        case .aiGateway: "AI_GATEWAY"
        case .bgp: "BGP"
        case .bots: "BOTS"
        case .connectionAnomaly: "CONNECTION_ANOMALY"
        case .ct: "CT"
        case .dns: "DNS"
        case .dnsMagnitude: "DNS_MAGNITUDE"
        case .dnsAs112: "DNS_AS112"
        case .dos: "DOS"
        case .emailRouting: "EMAIL_ROUTING"
        case .emailSecurity: "EMAIL_SECURITY"
        case .fw: "FW"
        case .fwPg: "FW_PG"
        case .http: "HTTP"
        case .httpControl: "HTTP_CONTROL"
        case .httpCrawlerReferer: "HTTP_CRAWLER_REFERER"
        case .httpOrigins: "HTTP_ORIGINS"
        case .iqi: "IQI"
        case .leakedCredentials: "LEAKED_CREDENTIALS"
        case .net: "NET"
        case .robotsTxt: "ROBOTS_TXT"
        case .speed: "SPEED"
        case .workersAi: "WORKERS_AI"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Annotations.EventType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GENERAL": .general
            case "OUTAGE": .outage
            case "PARTIAL_PROJECTION": .partialProjection
            case "PIPELINE": .pipeline
            case "TRAFFIC_ANOMALY": .trafficAnomaly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .general: "GENERAL"
        case .outage: "OUTAGE"
        case .partialProjection: "PARTIAL_PROJECTION"
        case .pipeline: "PIPELINE"
        case .trafficAnomaly: "TRAFFIC_ANOMALY"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Annotations {
    public enum DataSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case aiBots
        case aiGateway
        case bgp
        case bots
        case connectionAnomaly
        case ct
        case dns
        case dnsMagnitude
        case dnsAs112
        case dos
        case emailRouting
        case emailSecurity
        case fw
        case fwPg
        case http
        case httpControl
        case httpCrawlerReferer
        case httpOrigins
        case iqi
        case leakedCredentials
        case net
        case robotsTxt
        case speed
        case workersAi
        case other(String)
    }
}

extension Cloudflare.Annotations {
    public enum EventType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case general
        case outage
        case partialProjection
        case pipeline
        case trafficAnomaly
        case other(String)
    }
}
