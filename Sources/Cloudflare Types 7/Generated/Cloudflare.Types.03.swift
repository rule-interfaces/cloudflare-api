public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpSensitivityGroup: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var levels: [Cloudflare.DlpSensitivityLevel]
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            levels: [Cloudflare.DlpSensitivityLevel],
            name: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.levels = levels
            self.name = name
            self.updatedAt = updatedAt
            self.description = description
            self.templateId = templateId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDlpSettings: Hashable, Sendable, JSON.Coded {
        public var aiContextAnalysis: Bool
        public var ocr: Bool
        public var payloadLogging: Cloudflare.DlpPayloadLogSetting

        public init(aiContextAnalysis: Bool, ocr: Bool, payloadLogging: Cloudflare.DlpPayloadLogSetting) {
            self.aiContextAnalysis = aiContextAnalysis
            self.ocr = ocr
            self.payloadLogging = payloadLogging
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpProximityWordValidator: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var referencedBy: Cloudflare.DlpProximityWordValidator.ReferencedBy
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var words: [Cloudflare.DlpProximityWord]

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            referencedBy: Cloudflare.DlpProximityWordValidator.ReferencedBy,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            words: [Cloudflare.DlpProximityWord]
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.referencedBy = referencedBy
            self.updatedAt = updatedAt
            self.words = words
        }
    }
}

extension Cloudflare.DlpProximityWordValidator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferencedBy: Hashable, Sendable, JSON.Coded {
        public var entries: [Cloudflare.DlpAttachedEntry]
        public var entryCount: Int32

        public init(entries: [Cloudflare.DlpAttachedEntry], entryCount: Int32) {
            self.entries = entries
            self.entryCount = entryCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpWorkerValidator: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var referencedBy: Cloudflare.DlpWorkerValidator.ReferencedBy
        public var scriptTag: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var `default`: Cloudflare.DlpWorkerDefault?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            referencedBy: Cloudflare.DlpWorkerValidator.ReferencedBy,
            scriptTag: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            default: Cloudflare.DlpWorkerDefault? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.referencedBy = referencedBy
            self.scriptTag = scriptTag
            self.updatedAt = updatedAt
            self.`default` = `default`
        }
    }
}

extension Cloudflare.DlpWorkerValidator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferencedBy: Hashable, Sendable, JSON.Coded {
        public var entries: [Cloudflare.DlpAttachedEntry]
        public var entryCount: Int32

        public init(entries: [Cloudflare.DlpAttachedEntry], entryCount: Int32) {
            self.entries = entries
            self.entryCount = entryCount
        }
    }
}

extension Cloudflare {
    public enum DlpValidator: Hashable, Sendable, JSON.Coded {
        indirect case proximityWordValidator(Cloudflare.DlpValidator.ProximityWordValidator)
        indirect case workerValidator(Cloudflare.DlpValidator.WorkerValidator)
        case other(JSON)
    }
}

extension Cloudflare.DlpValidator.ProximityWordValidator.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.DlpValidator.ProximityWordValidator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferencedBy: Hashable, Sendable, JSON.Coded {
        public var entries: [Cloudflare.DlpAttachedEntry]
        public var entryCount: Int32

        public init(entries: [Cloudflare.DlpAttachedEntry], entryCount: Int32) {
            self.entries = entries
            self.entryCount = entryCount
        }
    }
}

extension Cloudflare.DlpValidator.ProximityWordValidator {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case proximityWords = "proximity_words"
    }
}

extension Cloudflare.DlpValidator.WorkerValidator.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.DlpValidator.WorkerValidator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReferencedBy: Hashable, Sendable, JSON.Coded {
        public var entries: [Cloudflare.DlpAttachedEntry]
        public var entryCount: Int32

        public init(entries: [Cloudflare.DlpAttachedEntry], entryCount: Int32) {
            self.entries = entries
            self.entryCount = entryCount
        }
    }
}

extension Cloudflare.DlpValidator.WorkerValidator {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case worker
    }
}

extension Cloudflare.DlpValidator {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("proximity_words") { return .proximityWordValidator(try Cloudflare.DlpValidator.ProximityWordValidator.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("worker") { return .workerValidator(try Cloudflare.DlpValidator.WorkerValidator.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .proximityWordValidator(let value): try Cloudflare.DlpValidator.ProximityWordValidator.coder.json(value)
                case .workerValidator(let value): try Cloudflare.DlpValidator.WorkerValidator.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.DlpValidator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProximityWordValidator: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var referencedBy: Cloudflare.DlpValidator.ProximityWordValidator.ReferencedBy
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var words: [Cloudflare.DlpProximityWord]
        public let kind: Cloudflare.DlpValidator.ProximityWordValidator.Kind

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            referencedBy: Cloudflare.DlpValidator.ProximityWordValidator.ReferencedBy,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            words: [Cloudflare.DlpProximityWord]
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.referencedBy = referencedBy
            self.updatedAt = updatedAt
            self.words = words
            self.kind = .proximityWords
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            referencedBy: Cloudflare.DlpValidator.ProximityWordValidator.ReferencedBy,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            words: [Cloudflare.DlpProximityWord],
            kind: Cloudflare.DlpValidator.ProximityWordValidator.Kind
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.referencedBy = referencedBy
            self.updatedAt = updatedAt
            self.words = words
            self.kind = kind
        }
    }
}

extension Cloudflare.DlpValidator {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkerValidator: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var referencedBy: Cloudflare.DlpValidator.WorkerValidator.ReferencedBy
        public var scriptTag: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let kind: Cloudflare.DlpValidator.WorkerValidator.Kind
        public var `default`: Cloudflare.DlpWorkerDefault?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            referencedBy: Cloudflare.DlpValidator.WorkerValidator.ReferencedBy,
            scriptTag: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            default: Cloudflare.DlpWorkerDefault? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.referencedBy = referencedBy
            self.scriptTag = scriptTag
            self.updatedAt = updatedAt
            self.`default` = `default`
            self.kind = .worker
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            referencedBy: Cloudflare.DlpValidator.WorkerValidator.ReferencedBy,
            scriptTag: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            kind: Cloudflare.DlpValidator.WorkerValidator.Kind,
            default: Cloudflare.DlpWorkerDefault?
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.referencedBy = referencedBy
            self.scriptTag = scriptTag
            self.updatedAt = updatedAt
            self.kind = kind
            self.`default` = `default`
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlsPrefixBindingPaginatedListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.DlsCodedMessage]
        public var messages: [Cloudflare.DlsCodedMessage]
        public var result: [Cloudflare.DlsPrefixBinding]
        public var resultInfo: Cloudflare.ResultInfo6
        public var success: Bool

        public init(errors: [Cloudflare.DlsCodedMessage], messages: [Cloudflare.DlsCodedMessage], result: [Cloudflare.DlsPrefixBinding], resultInfo: Cloudflare.ResultInfo6, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlsPrefixBindingResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.DlsCodedMessage]
        public var success: Bool
        public var result: Cloudflare.DlsPrefixBinding
        public var errors: [Cloudflare.DlsCodedMessage]?

        public init(messages: [Cloudflare.DlsCodedMessage], success: Bool, result: Cloudflare.DlsPrefixBinding, errors: [Cloudflare.DlsCodedMessage]? = nil) {
            self.messages = messages
            self.success = success
            self.result = result
            self.errors = errors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlsGoodResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.DlsCodedMessage]
        public var success: Bool
        public var errors: [Cloudflare.DlsCodedMessage]?

        public init(messages: [Cloudflare.DlsCodedMessage], success: Bool, errors: [Cloudflare.DlsCodedMessage]? = nil) {
            self.messages = messages
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlsRegionPublicPaginatedListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.DlsCodedMessage]
        public var messages: [Cloudflare.DlsCodedMessage]
        public var result: [Cloudflare.DlsRegionPublic]
        public var resultInfo: Cloudflare.ResultInfo6
        public var success: Bool

        public init(errors: [Cloudflare.DlsCodedMessage], messages: [Cloudflare.DlsCodedMessage], result: [Cloudflare.DlsRegionPublic], resultInfo: Cloudflare.ResultInfo6, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlsFetchPublicRegionResponse: Hashable, Sendable, JSON.Coded {
        public var messages: [Cloudflare.DlsCodedMessage]
        public var success: Bool
        public var result: Cloudflare.DlsRegionPublic
        public var errors: [Cloudflare.DlsCodedMessage]?

        public init(messages: [Cloudflare.DlsCodedMessage], success: Bool, result: Cloudflare.DlsRegionPublic, errors: [Cloudflare.DlsCodedMessage]? = nil) {
            self.messages = messages
            self.success = success
            self.result = result
            self.errors = errors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsAnalyticsReport: Hashable, Sendable, JSON.Coded {
        public var data: [Cloudflare.DnsAnalyticsReport.Data]
        public var dataLag: Double
        public var max: JSON
        public var min: JSON
        public var query: Cloudflare.DnsAnalyticsQuery
        public var rows: Double
        public var totals: JSON

        public init(data: [Cloudflare.DnsAnalyticsReport.Data], dataLag: Double, max: JSON, min: JSON, query: Cloudflare.DnsAnalyticsQuery, rows: Double, totals: JSON) {
            self.data = data
            self.dataLag = dataLag
            self.max = max
            self.min = min
            self.query = query
            self.rows = rows
            self.totals = totals
        }
    }
}

extension Cloudflare.DnsAnalyticsReport {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var metrics: [Double]
        public var dimensions: [String]?

        public init(metrics: [Double], dimensions: [String]? = nil) {
            self.metrics = metrics
            self.dimensions = dimensions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnsSettingsDnsSettingsAccountPatch: Hashable, Sendable, JSON.Coded {
        public var flattenAllCnames: Bool?
        public var internalDns: Cloudflare.DnsSettingsInternalDnsBase?
        public var multiProvider: Bool?
        public var nsTtl: Int64?
        public var secondaryOverrides: Bool?
        public var soa: Cloudflare.DnsSettingsSoaBase?
        public var zoneMode: Cloudflare.DnsSettingsDnsSettingsAccountPatch.ZoneMode?
        public var nameservers: Cloudflare.DnsSettingsDnsSettingsAccountPatch.Nameservers?

        public init(
            flattenAllCnames: Bool? = nil,
            internalDns: Cloudflare.DnsSettingsInternalDnsBase? = nil,
            multiProvider: Bool? = nil,
            nsTtl: Int64? = nil,
            secondaryOverrides: Bool? = nil,
            soa: Cloudflare.DnsSettingsSoaBase? = nil,
            zoneMode: Cloudflare.DnsSettingsDnsSettingsAccountPatch.ZoneMode? = nil,
            nameservers: Cloudflare.DnsSettingsDnsSettingsAccountPatch.Nameservers? = nil
        ) {
            self.flattenAllCnames = flattenAllCnames
            self.internalDns = internalDns
            self.multiProvider = multiProvider
            self.nsTtl = nsTtl
            self.secondaryOverrides = secondaryOverrides
            self.soa = soa
            self.zoneMode = zoneMode
            self.nameservers = nameservers
        }
    }
}

extension Cloudflare.DnsSettingsDnsSettingsAccountPatch.ZoneMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "standard": .standard
            case "cdn_only": .cdnOnly
            case "dns_only": .dnsOnly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "standard"
        case .cdnOnly: "cdn_only"
        case .dnsOnly: "dns_only"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsSettingsDnsSettingsAccountPatch.Nameservers.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cloudflare.standard": .cloudflareStandard
            case "cloudflare.advanced": .cloudflareAdvanced
            case "cloudflare.standard.random": .cloudflareStandardRandom
            case "custom.account": .customAccount
            case "custom.tenant": .customTenant
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cloudflareStandard: "cloudflare.standard"
        case .cloudflareAdvanced: "cloudflare.advanced"
        case .cloudflareStandardRandom: "cloudflare.standard.random"
        case .customAccount: "custom.account"
        case .customTenant: "custom.tenant"
        case .other(let value): value
        }
    }
}

extension Cloudflare.DnsSettingsDnsSettingsAccountPatch.Nameservers {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cloudflareStandard
        case cloudflareAdvanced
        case cloudflareStandardRandom
        case customAccount
        case customTenant
        case other(String)
    }
}

extension Cloudflare.DnsSettingsDnsSettingsAccountPatch {
    public enum ZoneMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case cdnOnly
        case dnsOnly
        case other(String)
    }
}

extension Cloudflare.DnsSettingsDnsSettingsAccountPatch {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Nameservers: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.DnsSettingsDnsSettingsAccountPatch.Nameservers.TypeValue?

        public init(type: Cloudflare.DnsSettingsDnsSettingsAccountPatch.Nameservers.TypeValue? = nil) {
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityBulkJobDetail: Hashable, Sendable, JSON.Coded {
        public var actionParams: Cloudflare.EmailSecurityBulkJobActionParams
        public var actionType: Cloudflare.EmailSecurityBulkJobDetail.ActionType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var messagesCancelled: Int64
        public var messagesFailed: Int64
        public var messagesPending: Int64
        public var messagesSkipped: Int64
        public var messagesSuccessful: Int64
        public var searchParams: Cloudflare.EmailSecurityBulkSearchParams
        public var status: Cloudflare.EmailSecurityBulkJobDetail.Status
        public var totalMessagesDiscovered: Int64
        public var comment: String?
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var statusMessage: String?

        public init(
            actionParams: Cloudflare.EmailSecurityBulkJobActionParams,
            actionType: Cloudflare.EmailSecurityBulkJobDetail.ActionType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            jobId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            messagesCancelled: Int64,
            messagesFailed: Int64,
            messagesPending: Int64,
            messagesSkipped: Int64,
            messagesSuccessful: Int64,
            searchParams: Cloudflare.EmailSecurityBulkSearchParams,
            status: Cloudflare.EmailSecurityBulkJobDetail.Status,
            totalMessagesDiscovered: Int64,
            comment: String? = nil,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            statusMessage: String? = nil
        ) {
            self.actionParams = actionParams
            self.actionType = actionType
            self.createdAt = createdAt
            self.jobId = jobId
            self.messagesCancelled = messagesCancelled
            self.messagesFailed = messagesFailed
            self.messagesPending = messagesPending
            self.messagesSkipped = messagesSkipped
            self.messagesSuccessful = messagesSuccessful
            self.searchParams = searchParams
            self.status = status
            self.totalMessagesDiscovered = totalMessagesDiscovered
            self.comment = comment
            self.completedAt = completedAt
            self.startedAt = startedAt
            self.statusMessage = statusMessage
        }
    }
}

extension Cloudflare.EmailSecurityBulkJobDetail.ActionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MOVE": .move
            case "RELEASE": .release
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .move: "MOVE"
        case .release: "RELEASE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityBulkJobDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "DISCOVERING": .discovering
            case "PROCESSING": .processing
            case "COMPLETED": .completed
            case "FAILED": .failed
            case "CANCELLED": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .discovering: "DISCOVERING"
        case .processing: "PROCESSING"
        case .completed: "COMPLETED"
        case .failed: "FAILED"
        case .cancelled: "CANCELLED"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityBulkJobDetail {
    public enum ActionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case move
        case release
        case other(String)
    }
}

extension Cloudflare.EmailSecurityBulkJobDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case discovering
        case processing
        case completed
        case failed
        case cancelled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailSecurityMessageDetectionDetails: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var attachments: [Cloudflare.EmailSecurityAttachment]
        public var headers: [Cloudflare.EmailSecurityMessageHeader]
        public var links: [Cloudflare.EmailSecurityLink]
        public var senderInfo: Cloudflare.EmailSecurityMessageDetectionDetails.SenderInfo
        public var threatCategories: [Cloudflare.EmailSecurityThreatCategory]
        public var validation: Cloudflare.EmailSecurityValidation
        public var finalDisposition: Cloudflare.EmailSecurityMessageDetectionDetails.FinalDisposition?
        public var findings: [Cloudflare.EmailSecurityFinding]?

        public init(
            action: String,
            attachments: [Cloudflare.EmailSecurityAttachment],
            headers: [Cloudflare.EmailSecurityMessageHeader],
            links: [Cloudflare.EmailSecurityLink],
            senderInfo: Cloudflare.EmailSecurityMessageDetectionDetails.SenderInfo,
            threatCategories: [Cloudflare.EmailSecurityThreatCategory],
            validation: Cloudflare.EmailSecurityValidation,
            finalDisposition: Cloudflare.EmailSecurityMessageDetectionDetails.FinalDisposition? = nil,
            findings: [Cloudflare.EmailSecurityFinding]? = nil
        ) {
            self.action = action
            self.attachments = attachments
            self.headers = headers
            self.links = links
            self.senderInfo = senderInfo
            self.threatCategories = threatCategories
            self.validation = validation
            self.finalDisposition = finalDisposition
            self.findings = findings
        }
    }
}

extension Cloudflare.EmailSecurityMessageDetectionDetails.FinalDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "MALICIOUS": .malicious
            case "MALICIOUS-BEC": .maliciousBec
            case "SUSPICIOUS": .suspicious
            case "SPOOF": .spoof
            case "SPAM": .spam
            case "BULK": .bulk
            case "ENCRYPTED": .encrypted
            case "EXTERNAL": .external
            case "UNKNOWN": .unknown
            case "NONE": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .malicious: "MALICIOUS"
        case .maliciousBec: "MALICIOUS-BEC"
        case .suspicious: "SUSPICIOUS"
        case .spoof: "SPOOF"
        case .spam: "SPAM"
        case .bulk: "BULK"
        case .encrypted: "ENCRYPTED"
        case .external: "EXTERNAL"
        case .unknown: "UNKNOWN"
        case .none: "NONE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.EmailSecurityMessageDetectionDetails {
    public enum FinalDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case malicious
        case maliciousBec
        case suspicious
        case spoof
        case spam
        case bulk
        case encrypted
        case external
        case unknown
        case none
        case other(String)
    }
}

extension Cloudflare.EmailSecurityMessageDetectionDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SenderInfo: Hashable, Sendable, JSON.Coded {
        public var asName: String?
        public var asNumber: Int64?
        public var geo: String?
        public var ip: String?
        public var pld: String?

        public init(asName: String? = nil, asNumber: Int64? = nil, geo: String? = nil, ip: String? = nil, pld: String? = nil) {
            self.asName = asName
            self.asNumber = asNumber
            self.geo = geo
            self.ip = ip
            self.pld = pld
        }
    }
}
