public import Cloudflare_Namespace
public import Coder
public import Domain
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginCloudRegionV2ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64
        public var totalPages: Int64

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64, totalPages: Int64) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginCloudRegionV2DeleteResult: Hashable, Sendable, JSON.Coded {
        public var originIp: String

        public init(originIp: String) {
            self.originIp = originIp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityGetZoneSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var updatedAt: String
        public var useCloudflareReportingEndpoint: Bool
        public var useConnectionUrlPath: Bool

        public init(enabled: Bool, updatedAt: String, useCloudflareReportingEndpoint: Bool, useConnectionUrlPath: Bool) {
            self.enabled = enabled
            self.updatedAt = updatedAt
            self.useCloudflareReportingEndpoint = useCloudflareReportingEndpoint
            self.useConnectionUrlPath = useConnectionUrlPath
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientSideSecurityUpdateZoneSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var updatedAt: String
        public var useCloudflareReportingEndpoint: Bool
        public var useConnectionUrlPath: Bool

        public init(enabled: Bool, updatedAt: String, useCloudflareReportingEndpoint: Bool, useConnectionUrlPath: Bool) {
            self.enabled = enabled
            self.updatedAt = updatedAt
            self.useCloudflareReportingEndpoint = useCloudflareReportingEndpoint
            self.useConnectionUrlPath = useConnectionUrlPath
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSchemaHosts: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var hosts: [String]
        public var name: String
        public var schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, hosts: [String], name: String, schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.createdAt = createdAt
            self.hosts = hosts
            self.name = name
            self.schemaId = schemaId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldPublicSchema: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let kind: Cloudflare.ApiShieldPublicSchema.Kind
        public var name: String
        public var schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var source: String
        public var validationEnabled: Bool?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, source: String, validationEnabled: Bool? = nil) {
            self.createdAt = createdAt
            self.name = name
            self.schemaId = schemaId
            self.source = source
            self.validationEnabled = validationEnabled
            self.kind = .openapiV3
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            kind: Cloudflare.ApiShieldPublicSchema.Kind,
            name: String,
            schemaId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            source: String,
            validationEnabled: Bool?
        ) {
            self.createdAt = createdAt
            self.kind = kind
            self.name = name
            self.schemaId = schemaId
            self.source = source
            self.validationEnabled = validationEnabled
        }
    }
}

extension Cloudflare.ApiShieldPublicSchema.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldPublicSchema {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openapiV3 = "openapi_v3"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSchemaIssueNotification: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var source: Cloudflare.ApiShieldSchemaIssueNotification.Source?

        public init(code: Int64, message: String, source: Cloudflare.ApiShieldSchemaIssueNotification.Source? = nil) {
            self.code = code
            self.message = message
            self.source = source
        }
    }
}

extension Cloudflare.ApiShieldSchemaIssueNotification {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var locations: [String]?

        public init(locations: [String]? = nil) {
            self.locations = locations
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldPerOperationSetting: Hashable, Sendable, JSON.Coded {
        public var mitigationAction: Cloudflare.ApiShieldPerOperationSetting.MitigationAction
        public var operationId: String

        public init(mitigationAction: Cloudflare.ApiShieldPerOperationSetting.MitigationAction, operationId: String) {
            self.mitigationAction = mitigationAction
            self.operationId = operationId
        }
    }
}

extension Cloudflare.ApiShieldPerOperationSetting.MitigationAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "block": .block
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .block: "block"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldPerOperationSetting {
    public enum MitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case none
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldPerOperationSettingChangeBase: Hashable, Sendable, JSON.Coded {
        public var mitigationAction: Cloudflare.ApiShieldPerOperationSettingChangeBase.MitigationAction?

        public init(mitigationAction: Cloudflare.ApiShieldPerOperationSettingChangeBase.MitigationAction? = nil) {
            self.mitigationAction = mitigationAction
        }
    }
}

extension Cloudflare.ApiShieldPerOperationSettingChangeBase.MitigationAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "block": .block
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .block: "block"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldPerOperationSettingChangeBase {
    public enum MitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case none
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldGlobalSettings: Hashable, Sendable, JSON.Coded {
        public var validationDefaultMitigationAction: Cloudflare.ApiShieldGlobalSettings.ValidationDefaultMitigationAction
        public var validationOverrideMitigationAction: String?

        public init(validationDefaultMitigationAction: Cloudflare.ApiShieldGlobalSettings.ValidationDefaultMitigationAction, validationOverrideMitigationAction: String? = nil) {
            self.validationDefaultMitigationAction = validationDefaultMitigationAction
            self.validationOverrideMitigationAction = validationOverrideMitigationAction
        }
    }
}

extension Cloudflare.ApiShieldGlobalSettings.ValidationDefaultMitigationAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "log": .log
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .log: "log"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldGlobalSettings {
    public enum ValidationDefaultMitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case log
        case block
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsAegisValue: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var poolId: String?

        public init(enabled: Bool? = nil, poolId: String? = nil) {
            self.enabled = enabled
            self.poolId = poolId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheReserve2: Hashable, Sendable, JSON.Coded {
        public var value: Cloudflare.CacheReserve2.Value?

        public init(value: Cloudflare.CacheReserve2.Value? = nil) {
            self.value = value
        }
    }
}

extension Cloudflare.CacheReserve2.Value {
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

extension Cloudflare.CacheReserve2 {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSelectorExclude: Hashable, Sendable, JSON.Coded {
        public var operationIds: [String]?

        public init(operationIds: [String]? = nil) {
            self.operationIds = operationIds
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldSelectorInclude: Hashable, Sendable, JSON.Coded {
        public var host: [Coder::Coder.Text<Domain::Domain>]?

        public init(host: [Coder::Coder.Text<Domain::Domain>]? = nil) {
            self.host = host
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64
        public var totalPages: Int64

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64, totalPages: Int64) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
            self.totalPages = totalPages
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsEmailListItem: Hashable, Sendable, JSON.Coded {
        public var body: String
        public var id: String
        public var recipient: String
        public var sentAt: String
        public var subject: String

        public init(body: String, id: String, recipient: String, sentAt: String, subject: String) {
            self.body = body
            self.id = id
            self.recipient = recipient
            self.sentAt = sentAt
            self.subject = subject
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsMitigationSummary: Hashable, Sendable, JSON.Coded {
        public var acceptedUrlCount: Int64
        public var activeCount: Int64
        public var externalHostNotified: Bool
        public var inReviewCount: Int64
        public var pendingCount: Int64

        public init(acceptedUrlCount: Int64, activeCount: Int64, externalHostNotified: Bool, inReviewCount: Int64, pendingCount: Int64) {
            self.acceptedUrlCount = acceptedUrlCount
            self.activeCount = activeCount
            self.externalHostNotified = externalHostNotified
            self.inReviewCount = inReviewCount
            self.pendingCount = pendingCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsSubmitterDetails: Hashable, Sendable, JSON.Coded {
        public var company: String?
        public var email: String?
        public var name: String?
        public var telephone: String?

        public init(company: String? = nil, email: String? = nil, name: String? = nil, telephone: String? = nil) {
            self.company = company
            self.email = email
            self.name = name
            self.telephone = telephone
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsDMCAReport: Hashable, Sendable, JSON.Coded {
        public let act: Cloudflare.AbuseReportsDMCAReport.Act
        public var email: String
        public var email2: String
        public var name: String
        public var urls: String
        public var address1: String
        public var agentName: String
        public var agree: Int64
        public var city: String
        public var country: String
        public let hostNotification: Cloudflare.AbuseReportsDMCAReport.HostNotification
        public var originalWork: String
        public let ownerNotification: Cloudflare.AbuseReportsDMCAReport.OwnerNotification
        public var signature: String
        public var state: String
        public var comments: String?
        public var company: String?
        public var reportedCountry: String?
        public var reportedUserAgent: String?
        public var tele: String?
        public var title: String?

        public init(
            email: String,
            email2: String,
            name: String,
            urls: String,
            address1: String,
            agentName: String,
            agree: Int64,
            city: String,
            country: String,
            originalWork: String,
            signature: String,
            state: String,
            comments: String? = nil,
            company: String? = nil,
            reportedCountry: String? = nil,
            reportedUserAgent: String? = nil,
            tele: String? = nil,
            title: String? = nil
        ) {
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.address1 = address1
            self.agentName = agentName
            self.agree = agree
            self.city = city
            self.country = country
            self.originalWork = originalWork
            self.signature = signature
            self.state = state
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.act = .abuseDmca
            self.hostNotification = .send
            self.ownerNotification = .send
        }

        private init(
            act: Cloudflare.AbuseReportsDMCAReport.Act,
            email: String,
            email2: String,
            name: String,
            urls: String,
            address1: String,
            agentName: String,
            agree: Int64,
            city: String,
            country: String,
            hostNotification: Cloudflare.AbuseReportsDMCAReport.HostNotification,
            originalWork: String,
            ownerNotification: Cloudflare.AbuseReportsDMCAReport.OwnerNotification,
            signature: String,
            state: String,
            comments: String?,
            company: String?,
            reportedCountry: String?,
            reportedUserAgent: String?,
            tele: String?,
            title: String?
        ) {
            self.act = act
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.address1 = address1
            self.agentName = agentName
            self.agree = agree
            self.city = city
            self.country = country
            self.hostNotification = hostNotification
            self.originalWork = originalWork
            self.ownerNotification = ownerNotification
            self.signature = signature
            self.state = state
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
        }
    }
}

extension Cloudflare.AbuseReportsDMCAReport.Act {
    public var description: String { rawValue }
}

extension Cloudflare.AbuseReportsDMCAReport.HostNotification {
    public var description: String { rawValue }
}

extension Cloudflare.AbuseReportsDMCAReport.OwnerNotification {
    public var description: String { rawValue }
}

extension Cloudflare.AbuseReportsDMCAReport {
    public enum Act: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case abuseDmca = "abuse_dmca"
    }
}

extension Cloudflare.AbuseReportsDMCAReport {
    public enum HostNotification: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case send
    }
}

extension Cloudflare.AbuseReportsDMCAReport {
    public enum OwnerNotification: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case send
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsTrademarkReport: Hashable, Sendable, JSON.Coded {
        public let act: Cloudflare.AbuseReportsTrademarkReport.Act
        public var email: String
        public var email2: String
        public var name: String
        public var urls: String
        public let hostNotification: Cloudflare.AbuseReportsTrademarkReport.HostNotification
        public var justification: String
        public let ownerNotification: Cloudflare.AbuseReportsTrademarkReport.OwnerNotification
        public var trademarkNumber: String
        public var trademarkOffice: String
        public var trademarkSymbol: String
        public var comments: String?
        public var company: String?
        public var reportedCountry: String?
        public var reportedUserAgent: String?
        public var tele: String?
        public var title: String?

        public init(
            email: String,
            email2: String,
            name: String,
            urls: String,
            justification: String,
            trademarkNumber: String,
            trademarkOffice: String,
            trademarkSymbol: String,
            comments: String? = nil,
            company: String? = nil,
            reportedCountry: String? = nil,
            reportedUserAgent: String? = nil,
            tele: String? = nil,
            title: String? = nil
        ) {
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.justification = justification
            self.trademarkNumber = trademarkNumber
            self.trademarkOffice = trademarkOffice
            self.trademarkSymbol = trademarkSymbol
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.act = .abuseTrademark
            self.hostNotification = .send
            self.ownerNotification = .send
        }

        private init(
            act: Cloudflare.AbuseReportsTrademarkReport.Act,
            email: String,
            email2: String,
            name: String,
            urls: String,
            hostNotification: Cloudflare.AbuseReportsTrademarkReport.HostNotification,
            justification: String,
            ownerNotification: Cloudflare.AbuseReportsTrademarkReport.OwnerNotification,
            trademarkNumber: String,
            trademarkOffice: String,
            trademarkSymbol: String,
            comments: String?,
            company: String?,
            reportedCountry: String?,
            reportedUserAgent: String?,
            tele: String?,
            title: String?
        ) {
            self.act = act
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.hostNotification = hostNotification
            self.justification = justification
            self.ownerNotification = ownerNotification
            self.trademarkNumber = trademarkNumber
            self.trademarkOffice = trademarkOffice
            self.trademarkSymbol = trademarkSymbol
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
        }
    }
}

extension Cloudflare.AbuseReportsTrademarkReport.Act {
    public var description: String { rawValue }
}

extension Cloudflare.AbuseReportsTrademarkReport.HostNotification {
    public var description: String { rawValue }
}

extension Cloudflare.AbuseReportsTrademarkReport.OwnerNotification {
    public var description: String { rawValue }
}

extension Cloudflare.AbuseReportsTrademarkReport {
    public enum Act: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case abuseTrademark = "abuse_trademark"
    }
}

extension Cloudflare.AbuseReportsTrademarkReport {
    public enum HostNotification: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case send
    }
}

extension Cloudflare.AbuseReportsTrademarkReport {
    public enum OwnerNotification: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case send
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsGeneralReport: Hashable, Sendable, JSON.Coded {
        public let act: Cloudflare.AbuseReportsGeneralReport.Act
        public var email: String
        public var email2: String
        public var name: String
        public var urls: String
        public var hostNotification: Cloudflare.AbuseReportsGeneralReport.HostNotification
        public var justification: String
        public var ownerNotification: Cloudflare.AbuseReportsGeneralReport.OwnerNotification
        public var comments: String?
        public var company: String?
        public var reportedCountry: String?
        public var reportedUserAgent: String?
        public var tele: String?
        public var title: String?
        public var destinationIps: String?
        public var portsProtocols: String?
        public var sourceIps: String?

        public init(
            email: String,
            email2: String,
            name: String,
            urls: String,
            hostNotification: Cloudflare.AbuseReportsGeneralReport.HostNotification,
            justification: String,
            ownerNotification: Cloudflare.AbuseReportsGeneralReport.OwnerNotification,
            comments: String? = nil,
            company: String? = nil,
            reportedCountry: String? = nil,
            reportedUserAgent: String? = nil,
            tele: String? = nil,
            title: String? = nil,
            destinationIps: String? = nil,
            portsProtocols: String? = nil,
            sourceIps: String? = nil
        ) {
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.hostNotification = hostNotification
            self.justification = justification
            self.ownerNotification = ownerNotification
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.destinationIps = destinationIps
            self.portsProtocols = portsProtocols
            self.sourceIps = sourceIps
            self.act = .abuseGeneral
        }

        private init(
            act: Cloudflare.AbuseReportsGeneralReport.Act,
            email: String,
            email2: String,
            name: String,
            urls: String,
            hostNotification: Cloudflare.AbuseReportsGeneralReport.HostNotification,
            justification: String,
            ownerNotification: Cloudflare.AbuseReportsGeneralReport.OwnerNotification,
            comments: String?,
            company: String?,
            reportedCountry: String?,
            reportedUserAgent: String?,
            tele: String?,
            title: String?,
            destinationIps: String?,
            portsProtocols: String?,
            sourceIps: String?
        ) {
            self.act = act
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.hostNotification = hostNotification
            self.justification = justification
            self.ownerNotification = ownerNotification
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.destinationIps = destinationIps
            self.portsProtocols = portsProtocols
            self.sourceIps = sourceIps
        }
    }
}

extension Cloudflare.AbuseReportsGeneralReport.Act {
    public var description: String { rawValue }
}

extension Cloudflare.AbuseReportsGeneralReport.HostNotification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "send-anon": .sendAnon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .sendAnon: "send-anon"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsGeneralReport.OwnerNotification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "send-anon": .sendAnon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .sendAnon: "send-anon"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsGeneralReport {
    public enum Act: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case abuseGeneral = "abuse_general"
    }
}

extension Cloudflare.AbuseReportsGeneralReport {
    public enum HostNotification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case sendAnon
        case other(String)
    }
}

extension Cloudflare.AbuseReportsGeneralReport {
    public enum OwnerNotification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case sendAnon
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsPhishingReport: Hashable, Sendable, JSON.Coded {
        public let act: Cloudflare.AbuseReportsPhishingReport.Act
        public var email: String
        public var email2: String
        public var name: String
        public var urls: String
        public var hostNotification: Cloudflare.AbuseReportsPhishingReport.HostNotification
        public var justification: String
        public var ownerNotification: Cloudflare.AbuseReportsPhishingReport.OwnerNotification
        public var comments: String?
        public var company: String?
        public var reportedCountry: String?
        public var reportedUserAgent: String?
        public var tele: String?
        public var title: String?
        public var originalWork: String?

        public init(
            email: String,
            email2: String,
            name: String,
            urls: String,
            hostNotification: Cloudflare.AbuseReportsPhishingReport.HostNotification,
            justification: String,
            ownerNotification: Cloudflare.AbuseReportsPhishingReport.OwnerNotification,
            comments: String? = nil,
            company: String? = nil,
            reportedCountry: String? = nil,
            reportedUserAgent: String? = nil,
            tele: String? = nil,
            title: String? = nil,
            originalWork: String? = nil
        ) {
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.hostNotification = hostNotification
            self.justification = justification
            self.ownerNotification = ownerNotification
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.originalWork = originalWork
            self.act = .abusePhishing
        }

        private init(
            act: Cloudflare.AbuseReportsPhishingReport.Act,
            email: String,
            email2: String,
            name: String,
            urls: String,
            hostNotification: Cloudflare.AbuseReportsPhishingReport.HostNotification,
            justification: String,
            ownerNotification: Cloudflare.AbuseReportsPhishingReport.OwnerNotification,
            comments: String?,
            company: String?,
            reportedCountry: String?,
            reportedUserAgent: String?,
            tele: String?,
            title: String?,
            originalWork: String?
        ) {
            self.act = act
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.hostNotification = hostNotification
            self.justification = justification
            self.ownerNotification = ownerNotification
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.originalWork = originalWork
        }
    }
}

extension Cloudflare.AbuseReportsPhishingReport.Act {
    public var description: String { rawValue }
}

extension Cloudflare.AbuseReportsPhishingReport.HostNotification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "send-anon": .sendAnon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .sendAnon: "send-anon"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsPhishingReport.OwnerNotification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "send-anon": .sendAnon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .sendAnon: "send-anon"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsPhishingReport {
    public enum Act: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case abusePhishing = "abuse_phishing"
    }
}

extension Cloudflare.AbuseReportsPhishingReport {
    public enum HostNotification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case sendAnon
        case other(String)
    }
}

extension Cloudflare.AbuseReportsPhishingReport {
    public enum OwnerNotification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case sendAnon
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsCSAMReport: Hashable, Sendable, JSON.Coded {
        public let act: Cloudflare.AbuseReportsCSAMReport.Act
        public var email: String
        public var email2: String
        public var name: String
        public var urls: String
        public var hostNotification: Cloudflare.AbuseReportsCSAMReport.HostNotification
        public var justification: String
        public var ncmecNotification: Cloudflare.AbuseReportsCSAMReport.NcmecNotification
        public var ownerNotification: Cloudflare.AbuseReportsCSAMReport.OwnerNotification
        public var comments: String?
        public var company: String?
        public var reportedCountry: String?
        public var reportedUserAgent: String?
        public var tele: String?
        public var title: String?
        public var country: String?

        public init(
            email: String,
            email2: String,
            name: String,
            urls: String,
            hostNotification: Cloudflare.AbuseReportsCSAMReport.HostNotification,
            justification: String,
            ncmecNotification: Cloudflare.AbuseReportsCSAMReport.NcmecNotification,
            ownerNotification: Cloudflare.AbuseReportsCSAMReport.OwnerNotification,
            comments: String? = nil,
            company: String? = nil,
            reportedCountry: String? = nil,
            reportedUserAgent: String? = nil,
            tele: String? = nil,
            title: String? = nil,
            country: String? = nil
        ) {
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.hostNotification = hostNotification
            self.justification = justification
            self.ncmecNotification = ncmecNotification
            self.ownerNotification = ownerNotification
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.country = country
            self.act = .abuseChildren
        }

        private init(
            act: Cloudflare.AbuseReportsCSAMReport.Act,
            email: String,
            email2: String,
            name: String,
            urls: String,
            hostNotification: Cloudflare.AbuseReportsCSAMReport.HostNotification,
            justification: String,
            ncmecNotification: Cloudflare.AbuseReportsCSAMReport.NcmecNotification,
            ownerNotification: Cloudflare.AbuseReportsCSAMReport.OwnerNotification,
            comments: String?,
            company: String?,
            reportedCountry: String?,
            reportedUserAgent: String?,
            tele: String?,
            title: String?,
            country: String?
        ) {
            self.act = act
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.hostNotification = hostNotification
            self.justification = justification
            self.ncmecNotification = ncmecNotification
            self.ownerNotification = ownerNotification
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.country = country
        }
    }
}

extension Cloudflare.AbuseReportsCSAMReport.Act {
    public var description: String { rawValue }
}

extension Cloudflare.AbuseReportsCSAMReport.HostNotification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "send-anon": .sendAnon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .sendAnon: "send-anon"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsCSAMReport.NcmecNotification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "send-anon": .sendAnon
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .sendAnon: "send-anon"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsCSAMReport.OwnerNotification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "send-anon": .sendAnon
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .sendAnon: "send-anon"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsCSAMReport {
    public enum Act: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case abuseChildren = "abuse_children"
    }
}

extension Cloudflare.AbuseReportsCSAMReport {
    public enum HostNotification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case sendAnon
        case other(String)
    }
}

extension Cloudflare.AbuseReportsCSAMReport {
    public enum NcmecNotification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case sendAnon
        case other(String)
    }
}

extension Cloudflare.AbuseReportsCSAMReport {
    public enum OwnerNotification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case sendAnon
        case none
        case other(String)
    }
}
