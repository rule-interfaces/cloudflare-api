public import Cloudflare_Namespace
public import Cloudflare_Types_1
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
    public struct HealthchecksHttpConfig: Hashable, Sendable, JSON.Coded {
        public var allowInsecure: Bool?
        public var expectedBody: String?
        public var expectedCodes: [String]?
        public var followRedirects: Bool?
        public var header: [String: [String]]?
        public var method: Cloudflare.HealthchecksHttpConfig.Method?
        public var path: String?
        public var port: Int64?

        public init(
            allowInsecure: Bool? = nil,
            expectedBody: String? = nil,
            expectedCodes: [String]? = nil,
            followRedirects: Bool? = nil,
            header: [String: [String]]? = nil,
            method: Cloudflare.HealthchecksHttpConfig.Method? = nil,
            path: String? = nil,
            port: Int64? = nil
        ) {
            self.allowInsecure = allowInsecure
            self.expectedBody = expectedBody
            self.expectedCodes = expectedCodes
            self.followRedirects = followRedirects
            self.header = header
            self.method = method
            self.path = path
            self.port = port
        }
    }
}

extension Cloudflare.HealthchecksHttpConfig.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "HEAD": .head
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .head: "HEAD"
        case .other(let value): value
        }
    }
}

extension Cloudflare.HealthchecksHttpConfig {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case head
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HealthchecksTcpConfig: Hashable, Sendable, JSON.Coded {
        @Absent(Cloudflare.HealthchecksTcpConfig.Method.connectionEstablished)
        public let method: Cloudflare.HealthchecksTcpConfig.Method
        public var port: Int64?

        public init(port: Int64? = nil) {
            self.port = port
            self.method = .connectionEstablished
        }

        private init(method: Cloudflare.HealthchecksTcpConfig.Method, port: Int64?) {
            self.method = method
            self.port = port
        }
    }
}

extension Cloudflare.HealthchecksTcpConfig.Method {
    public var description: String { rawValue }
}

extension Cloudflare.HealthchecksTcpConfig {
    public enum Method: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionEstablished = "connection_established"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsamConfigServiceCsamScannerThirdPartyUpdateValue: Hashable, Sendable, JSON.Coded {
        public var email: String?
        public var enabled: Bool?
        public var resendEmail: Bool?
        public var sources: [String: Bool]?

        public init(email: String? = nil, enabled: Bool? = nil, resendEmail: Bool? = nil, sources: [String: Bool]? = nil) {
            self.email = email
            self.enabled = enabled
            self.resendEmail = resendEmail
            self.sources = sources
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleTagGatewayGoogleTagGatewayConfigResponse: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var endpoint: String
        @Named("hideOriginalIp")
        public var hideOriginalIp: Bool
        @Named("measurementId")
        public var measurementId: String
        @Named("forwardClientIpHeaders")
        public var forwardClientIpHeaders: Bool?
        @Named("setUpTag")
        public var setUpTag: Bool?

        public init(enabled: Bool, endpoint: String, hideOriginalIp: Bool, measurementId: String, forwardClientIpHeaders: Bool? = nil, setUpTag: Bool? = nil) {
            self.enabled = enabled
            self.endpoint = endpoint
            self.hideOriginalIp = hideOriginalIp
            self.measurementId = measurementId
            self.forwardClientIpHeaders = forwardClientIpHeaders
            self.setUpTag = setUpTag
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatedFromEmdashPlugin: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.CreatedFromEmdashPlugin.TypeValue
        public var version: String
        @Rest
        public var additional: [String: JSON]

        public init(type: Cloudflare.CreatedFromEmdashPlugin.TypeValue, version: String, additional: [String: JSON] = [:]) {
            self.type = type
            self.version = version
            self.additional = additional
        }
    }
}

extension Cloudflare.CreatedFromEmdashPlugin.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "native": .native
            case "rest": .rest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .native: "native"
        case .rest: "rest"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CreatedFromEmdashPlugin {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case native
        case rest
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct D1: Hashable, Sendable, JSON.Coded {
        public var query: String
        public var template: Cloudflare.D1.Template?

        public init(query: String, template: Cloudflare.D1.Template? = nil) {
            self.query = query
            self.template = template
        }
    }
}

extension Cloudflare.D1.Template {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "labelled": .labelled
            case "content_only": .contentOnly
            case "key_value": .keyValue
            case "json": .json
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .labelled: "labelled"
        case .contentOnly: "content_only"
        case .keyValue: "key_value"
        case .json: "json"
        case .other(let value): value
        }
    }
}

extension Cloudflare.D1 {
    public enum Template: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case labelled
        case contentOnly
        case keyValue
        case json
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOnePortScanApiPort: Hashable, Sendable, JSON.Coded {
        public var number: Double?
        public var proto: String?
        public var status: String?

        public init(number: Double? = nil, proto: String? = nil, status: String? = nil) {
            self.number = number
            self.proto = proto
            self.status = status
        }
    }
}

extension Cloudflare {
    public enum CloudforceOneApprovalProposedChanges: Hashable, Sendable, JSON.Coded {
        indirect case create(Cloudflare.CloudforceOneApprovalProposedChanges.Create)
        indirect case update(Cloudflare.CloudforceOneApprovalProposedChanges.Update)
        indirect case delete(Cloudflare.CloudforceOneApprovalProposedChanges.Delete)
        case other(JSON)
    }
}

extension Cloudflare.CloudforceOneApprovalProposedChanges.Create.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneApprovalProposedChanges.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case create
    }
}

extension Cloudflare.CloudforceOneApprovalProposedChanges.Update.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneApprovalProposedChanges.Update {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case update
    }
}

extension Cloudflare.CloudforceOneApprovalProposedChanges.Delete.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.CloudforceOneApprovalProposedChanges.Delete {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case delete
    }
}

extension Cloudflare.CloudforceOneApprovalProposedChanges {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("create") { return .create(try Cloudflare.CloudforceOneApprovalProposedChanges.Create.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("delete") { return .delete(try Cloudflare.CloudforceOneApprovalProposedChanges.Delete.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("update") { return .update(try Cloudflare.CloudforceOneApprovalProposedChanges.Update.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .create(let value): try Cloudflare.CloudforceOneApprovalProposedChanges.Create.coder.json(value)
                case .update(let value): try Cloudflare.CloudforceOneApprovalProposedChanges.Update.coder.json(value)
                case .delete(let value): try Cloudflare.CloudforceOneApprovalProposedChanges.Delete.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneApprovalProposedChanges {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var createdAt: Double
        public var createdBy: String
        public var description: String
        public var enabled: Bool
        public var id: String
        public var isPublic: Bool
        public var name: String
        public var namespaces: [String]
        public var path: String
        public let type: Cloudflare.CloudforceOneApprovalProposedChanges.Create.TypeValue
        public var content: String?
        public var structuredSource: String?
        public var syncMessage: String?
        public var syncSource: String?

        public init(
            createdAt: Double,
            createdBy: String,
            description: String,
            enabled: Bool,
            id: String,
            isPublic: Bool,
            name: String,
            namespaces: [String],
            path: String,
            content: String? = nil,
            structuredSource: String? = nil,
            syncMessage: String? = nil,
            syncSource: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.enabled = enabled
            self.id = id
            self.isPublic = isPublic
            self.name = name
            self.namespaces = namespaces
            self.path = path
            self.content = content
            self.structuredSource = structuredSource
            self.syncMessage = syncMessage
            self.syncSource = syncSource
            self.type = .create
        }

        private init(
            createdAt: Double,
            createdBy: String,
            description: String,
            enabled: Bool,
            id: String,
            isPublic: Bool,
            name: String,
            namespaces: [String],
            path: String,
            type: Cloudflare.CloudforceOneApprovalProposedChanges.Create.TypeValue,
            content: String?,
            structuredSource: String?,
            syncMessage: String?,
            syncSource: String?
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.description = description
            self.enabled = enabled
            self.id = id
            self.isPublic = isPublic
            self.name = name
            self.namespaces = namespaces
            self.path = path
            self.type = type
            self.content = content
            self.structuredSource = structuredSource
            self.syncMessage = syncMessage
            self.syncSource = syncSource
        }
    }
}

extension Cloudflare.CloudforceOneApprovalProposedChanges {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.CloudforceOneApprovalProposedChanges.Update.TypeValue
        public var content: String?
        public var description: String?
        public var enabled: Bool?
        public var isPublic: Bool?
        public var name: String?
        public var namespaces: [String]?
        public var path: String?
        public var structuredSource: String?
        public var syncMessage: String?
        public var syncSource: String?

        public init(
            content: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            isPublic: Bool? = nil,
            name: String? = nil,
            namespaces: [String]? = nil,
            path: String? = nil,
            structuredSource: String? = nil,
            syncMessage: String? = nil,
            syncSource: String? = nil
        ) {
            self.content = content
            self.description = description
            self.enabled = enabled
            self.isPublic = isPublic
            self.name = name
            self.namespaces = namespaces
            self.path = path
            self.structuredSource = structuredSource
            self.syncMessage = syncMessage
            self.syncSource = syncSource
            self.type = .update
        }

        private init(
            type: Cloudflare.CloudforceOneApprovalProposedChanges.Update.TypeValue,
            content: String?,
            description: String?,
            enabled: Bool?,
            isPublic: Bool?,
            name: String?,
            namespaces: [String]?,
            path: String?,
            structuredSource: String?,
            syncMessage: String?,
            syncSource: String?
        ) {
            self.type = type
            self.content = content
            self.description = description
            self.enabled = enabled
            self.isPublic = isPublic
            self.name = name
            self.namespaces = namespaces
            self.path = path
            self.structuredSource = structuredSource
            self.syncMessage = syncMessage
            self.syncSource = syncSource
        }
    }
}

extension Cloudflare.CloudforceOneApprovalProposedChanges {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public let type: Cloudflare.CloudforceOneApprovalProposedChanges.Delete.TypeValue
        public var syncMessage: String?
        public var syncSource: String?

        public init(id: String, name: String, syncMessage: String? = nil, syncSource: String? = nil) {
            self.id = id
            self.name = name
            self.syncMessage = syncMessage
            self.syncSource = syncSource
            self.type = .delete
        }

        private init(id: String, name: String, type: Cloudflare.CloudforceOneApprovalProposedChanges.Delete.TypeValue, syncMessage: String?, syncSource: String?) {
            self.id = id
            self.name = name
            self.type = type
            self.syncMessage = syncMessage
            self.syncSource = syncSource
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneCompilerWarning: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var text: String
        public var title: String
        public var column: Int64?
        public var footers: [Cloudflare.CloudforceOneCompilerWarning.Footers]?
        public var labels: [Cloudflare.CloudforceOneCompilerWarning.Labels]?
        public var line: Int64?

        public init(
            code: String,
            text: String,
            title: String,
            column: Int64? = nil,
            footers: [Cloudflare.CloudforceOneCompilerWarning.Footers]? = nil,
            labels: [Cloudflare.CloudforceOneCompilerWarning.Labels]? = nil,
            line: Int64? = nil
        ) {
            self.code = code
            self.text = text
            self.title = title
            self.column = column
            self.footers = footers
            self.labels = labels
            self.line = line
        }
    }
}

extension Cloudflare.CloudforceOneCompilerWarning.Labels {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Span: Hashable, Sendable, JSON.Coded {
        public var end: Int64
        public var start: Int64

        public init(end: Int64, start: Int64) {
            self.end = end
            self.start = start
        }
    }
}

extension Cloudflare.CloudforceOneCompilerWarning {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Footers: Hashable, Sendable, JSON.Coded {
        public var level: String
        public var text: String

        public init(level: String, text: String) {
            self.level = level
            self.text = text
        }
    }
}

extension Cloudflare.CloudforceOneCompilerWarning {
    @Coded(keys: .snake)
    public struct Labels: Hashable, Sendable, JSON.Coded {
        public var column: Int64
        public var level: String
        public var line: Int64
        public var span: Cloudflare.CloudforceOneCompilerWarning.Labels.Span
        public var text: String
        public var codeOrigin: String?

        public init(column: Int64, level: String, line: Int64, span: Cloudflare.CloudforceOneCompilerWarning.Labels.Span, text: String, codeOrigin: String? = nil) {
            self.column = column
            self.level = level
            self.line = line
            self.span = span
            self.text = text
            self.codeOrigin = codeOrigin
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneRuleMetaEntry: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var type: Cloudflare.CloudforceOneRuleMetaEntry.TypeValue
        public var value: Cloudflare.CloudforceOneRuleMetaEntry.Value

        public init(key: String, type: Cloudflare.CloudforceOneRuleMetaEntry.TypeValue, value: Cloudflare.CloudforceOneRuleMetaEntry.Value) {
            self.key = key
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.CloudforceOneRuleMetaEntry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "string": .string
            case "bool": .bool
            case "int": .int
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .string: "string"
        case .bool: "bool"
        case .int: "int"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneRuleMetaEntry.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.CloudforceOneRuleMetaEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case string
        case bool
        case int
        case other(String)
    }
}

extension Cloudflare.CloudforceOneRuleMetaEntry {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOnePendingRuleChange: Hashable, Sendable, JSON.Coded {
        public var approvalId: Double
        public var requestedAt: Double
        public var requestedBy: String
        public var type: Cloudflare.CloudforceOnePendingRuleChange.TypeValue

        public init(approvalId: Double, requestedAt: Double, requestedBy: String, type: Cloudflare.CloudforceOnePendingRuleChange.TypeValue) {
            self.approvalId = approvalId
            self.requestedAt = requestedAt
            self.requestedBy = requestedBy
            self.type = type
        }
    }
}

extension Cloudflare.CloudforceOnePendingRuleChange.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "update": .update
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .update: "update"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOnePendingRuleChange {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case update
        case delete
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneTreeNode: Hashable, Sendable, JSON.Coded {
        public var children: [Cloudflare.CloudforceOneTreeNode]
        public var count: Int64
        public var name: String
        public var path: String

        public init(children: [Cloudflare.CloudforceOneTreeNode], count: Int64, name: String, path: String) {
            self.children = children
            self.count = count
            self.name = name
            self.path = path
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEventsPirOrganizationReference: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var domains: [String]?

        public init(name: String, domains: [String]? = nil) {
            self.name = name
            self.domains = domains
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudforceOneEventsPirRelevanceCriterion: Hashable, Sendable, JSON.Coded {
        public var band: Cloudflare.CloudforceOneEventsPirRelevanceCriterion.Band
        public var id: String
        public var text: String

        public init(band: Cloudflare.CloudforceOneEventsPirRelevanceCriterion.Band, id: String, text: String) {
            self.band = band
            self.id = id
            self.text = text
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirRelevanceCriterion.Band {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "highly": .highly
            case "somewhat": .somewhat
            case "not": .not
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .highly: "highly"
        case .somewhat: "somewhat"
        case .not: "not"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudforceOneEventsPirRelevanceCriterion {
    public enum Band: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case highly
        case somewhat
        case not
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPagesCustomAsset: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var sizeBytes: Int64?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            description: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            sizeBytes: Int64? = nil,
            url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.description = description
            self.lastUpdated = lastUpdated
            self.name = name
            self.sizeBytes = sizeBytes
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomPagesPreviewToken: Hashable, Sendable, JSON.Coded {
        public var cepJwt: String

        public init(cepJwt: String) {
            self.cepJwt = cepJwt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsBasicAuthSecretResponse: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.createdAt = createdAt
            self.id = id
            self.expiresAt = expiresAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var perPage: Int64
        public var totalCount: Int64
        public var cursor: String?

        public init(count: Int64, perPage: Int64, totalCount: Int64, cursor: String? = nil) {
            self.count = count
            self.perPage = perPage
            self.totalCount = totalCount
            self.cursor = cursor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsDeletedResult: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsBasicAuthCredential: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var username: String

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, username: String) {
            self.createdAt = createdAt
            self.id = id
            self.updatedAt = updatedAt
            self.username = username
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsDeployment: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var defaultMode: Cloudflare.CwsDeployment.DefaultMode
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var onErrorAction: Cloudflare.CwsDeployment.OnErrorAction
        public var regoRaiseError: Bool
        public var tags: [String: String]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var basicAuthCredentialIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var description: String?
        public var domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var policySetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            defaultMode: Cloudflare.CwsDeployment.DefaultMode,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            onErrorAction: Cloudflare.CwsDeployment.OnErrorAction,
            regoRaiseError: Bool,
            tags: [String: String],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            basicAuthCredentialIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            description: String? = nil,
            domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            policySetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
        ) {
            self.createdAt = createdAt
            self.defaultMode = defaultMode
            self.id = id
            self.name = name
            self.onErrorAction = onErrorAction
            self.regoRaiseError = regoRaiseError
            self.tags = tags
            self.updatedAt = updatedAt
            self.basicAuthCredentialIds = basicAuthCredentialIds
            self.description = description
            self.domainAclId = domainAclId
            self.policySetIds = policySetIds
        }
    }
}

extension Cloudflare.CwsDeployment.DefaultMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CwsDeployment.OnErrorAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCK": .block
            case "SKIP": .skip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "BLOCK"
        case .skip: "SKIP"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CwsDeployment {
    public enum DefaultMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension Cloudflare.CwsDeployment {
    public enum OnErrorAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case skip
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsPolicy: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var entrypoint: String
        public var filter: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var packagePath: String
        public var regoSource: String
        public var tags: [String: String]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            entrypoint: String,
            filter: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            packagePath: String,
            regoSource: String,
            tags: [String: String],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.createdAt = createdAt
            self.entrypoint = entrypoint
            self.filter = filter
            self.id = id
            self.name = name
            self.packagePath = packagePath
            self.regoSource = regoSource
            self.tags = tags
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsRegoModule: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var packagePath: String
        public var regoSource: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            packagePath: String,
            regoSource: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.packagePath = packagePath
            self.regoSource = regoSource
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsTenantStructureNode: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var nativeId: String
        public var nodeKind: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String?
        public var parent: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            nativeId: String,
            nodeKind: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String? = nil,
            parent: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.nativeId = nativeId
            self.nodeKind = nodeKind
            self.updatedAt = updatedAt
            self.name = name
            self.parent = parent
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CwsTenantStructure: Hashable, Sendable, JSON.Coded {
        public var application: Cloudflare.CwsTenantStructure.Application
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var importPath: String?

        public init(
            application: Cloudflare.CwsTenantStructure.Application,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            importPath: String? = nil
        ) {
            self.application = application
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
            self.importPath = importPath
        }
    }
}

extension Cloudflare.CwsTenantStructure.Application {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "cloudflare": .cloudflare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .cloudflare: "cloudflare"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CwsTenantStructure {
    public enum Application: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case cloudflare
        case other(String)
    }
}
