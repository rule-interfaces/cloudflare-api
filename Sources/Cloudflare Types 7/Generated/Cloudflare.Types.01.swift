public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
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
    public struct Message: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: String?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: String? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors7: Hashable, Sendable, JSON.Coded {
        public var code: Double
        public var message: String
        public var documentationUrl: String?
        public var source: Cloudflare.Source?

        public init(code: Double, message: String, documentationUrl: String? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Guardrails: Hashable, Sendable, JSON.Coded {
        public var prompt: Cloudflare.Prompt
        public var response: Cloudflare.Prompt

        public init(prompt: Cloudflare.Prompt, response: Cloudflare.Prompt) {
            self.prompt = prompt
            self.response = response
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata3: Hashable, Sendable, JSON.Coded {
        public var createdFromAisearchWizard: Bool?
        public var createdFromEmdashPlugin: Cloudflare.CreatedFromEmdashPlugin?
        public var workerDomain: String?

        public init(createdFromAisearchWizard: Bool? = nil, createdFromEmdashPlugin: Cloudflare.CreatedFromEmdashPlugin? = nil, workerDomain: String? = nil) {
            self.createdFromAisearchWizard = createdFromAisearchWizard
            self.createdFromEmdashPlugin = createdFromEmdashPlugin
            self.workerDomain = workerDomain
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors8: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String
        public var documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var source: Cloudflare.Source?

        public init(code: Int64, message: String, documentationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, source: Cloudflare.Source? = nil) {
            self.code = code
            self.message = message
            self.documentationUrl = documentationUrl
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListWatermarksDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result33]
        public let success: Cloudflare.ListWatermarksDeprecatedReply.Success

        public init(result: [Cloudflare.Result33]) {
            self.result = result
            self.success = .`true`
        }

        private init(result: [Cloudflare.Result33], success: Cloudflare.ListWatermarksDeprecatedReply.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.ListWatermarksDeprecatedReply.Success {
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

extension Cloudflare.ListWatermarksDeprecatedReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JsonOptions: Hashable, Sendable, JSON.Coded {
        public var customAi: [Cloudflare.CustomAi]?
        public var prompt: String?
        public var responseFormat: Cloudflare.ResponseFormat2?

        public init(customAi: [Cloudflare.CustomAi]? = nil, prompt: String? = nil, responseFormat: Cloudflare.ResponseFormat2? = nil) {
            self.customAi = customAi
            self.prompt = prompt
            self.responseFormat = responseFormat
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetGetBannersReply: Hashable, Sendable, JSON.Coded {
        public var errors: [String]
        public var messages: [String]
        public var result: Cloudflare.GetGetBannersReply.Result
        public var success: Bool

        public init(errors: [String], messages: [String], result: Cloudflare.GetGetBannersReply.Result, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.GetGetBannersReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("1.1.1.1")
        public var _1111: [Cloudflare.CloudforceOnePortScanApiPort]

        public init(_1111: [Cloudflare.CloudforceOnePortScanApiPort]) {
            self._1111 = _1111
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAttackerListReply: Hashable, Sendable, JSON.Coded {
        public var items: Cloudflare.Items
        public var type: String

        public init(items: Cloudflare.Items, type: String) {
            self.items = items
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Indicators2: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        @Named("indicatorType")
        public var indicatorType: String
        public var sources: [Cloudflare.Indicators2.Sources]
        @Named("updatedAt")
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uuid: String
        public var value: String
        @Named("datasetId")
        public var datasetId: String?
        @Named("relatedEvents")
        public var relatedEvents: [Cloudflare.RelatedEvents]?
        @Named("relatedEventsHasMore")
        public var relatedEventsHasMore: Bool?
        public var tags: [Cloudflare.Tags]?
        public var tlp: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            indicatorType: String,
            sources: [Cloudflare.Indicators2.Sources],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uuid: String,
            value: String,
            datasetId: String? = nil,
            relatedEvents: [Cloudflare.RelatedEvents]? = nil,
            relatedEventsHasMore: Bool? = nil,
            tags: [Cloudflare.Tags]? = nil,
            tlp: String? = nil
        ) {
            self.createdAt = createdAt
            self.indicatorType = indicatorType
            self.sources = sources
            self.updatedAt = updatedAt
            self.uuid = uuid
            self.value = value
            self.datasetId = datasetId
            self.relatedEvents = relatedEvents
            self.relatedEventsHasMore = relatedEventsHasMore
            self.tags = tags
            self.tlp = tlp
        }
    }
}

extension Cloudflare.Indicators2.Sources.ResourceType {
    public var description: String { rawValue }
}

extension Cloudflare.Indicators2.Sources.System {
    public var description: String { rawValue }
}

extension Cloudflare.Indicators2.Sources {
    public enum ResourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case article
    }
}

extension Cloudflare.Indicators2.Sources {
    public enum System: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case threatSignals = "threat-signals"
    }
}

extension Cloudflare.Indicators2 {
    @Coded(keys: .snake)
    public struct Sources: Hashable, Sendable, JSON.Coded {
        @Named("resourceId")
        public var resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        @Named("resourceType")
        public let resourceType: Cloudflare.Indicators2.Sources.ResourceType
        public let system: Cloudflare.Indicators2.Sources.System
        public var title: String?

        public init(resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, title: String? = nil) {
            self.resourceId = resourceId
            self.title = title
            self.resourceType = .article
            self.system = .threatSignals
        }

        private init(resourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, resourceType: Cloudflare.Indicators2.Sources.ResourceType, system: Cloudflare.Indicators2.Sources.System, title: String?) {
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.system = system
            self.title = title
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct GetDatasetPreferencesReadReply: Hashable, Sendable, JSON.Coded {
        public var effective: Cloudflare.GetDatasetPreferencesReadReply.Effective
        public var account: Cloudflare.Account2?
        public var user: Cloudflare.Account2?

        public init(effective: Cloudflare.GetDatasetPreferencesReadReply.Effective, account: Cloudflare.Account2? = nil, user: Cloudflare.Account2? = nil) {
            self.effective = effective
            self.account = account
            self.user = user
        }
    }
}

extension Cloudflare.GetDatasetPreferencesReadReply.Effective.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user_preference": .userPreference
            case "account_preference": .accountPreference
            case "environment": .environment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .userPreference: "user_preference"
        case .accountPreference: "account_preference"
        case .environment: "environment"
        case .other(let value): value
        }
    }
}

extension Cloudflare.GetDatasetPreferencesReadReply.Effective {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userPreference
        case accountPreference
        case environment
        case other(String)
    }
}

extension Cloudflare.GetDatasetPreferencesReadReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Effective: Hashable, Sendable, JSON.Coded {
        @Named("datasetIds")
        public var datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var source: Cloudflare.GetDatasetPreferencesReadReply.Effective.Source

        public init(datasetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>], source: Cloudflare.GetDatasetPreferencesReadReply.Effective.Source) {
            self.datasetIds = datasetIds
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetTagCategoryDetailReply: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var uuid: String
        @Named("createdAt")
        public var createdAt: String?
        public var description: String?
        public var schema: [Cloudflare.CloudforceOneEventsFieldDefinition]?
        @Named("updatedAt")
        public var updatedAt: String?

        public init(name: String, uuid: String, createdAt: String? = nil, description: String? = nil, schema: [Cloudflare.CloudforceOneEventsFieldDefinition]? = nil, updatedAt: String? = nil) {
            self.name = name
            self.uuid = uuid
            self.createdAt = createdAt
            self.description = description
            self.schema = schema
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Headers: Hashable, Sendable, JSON.Coded {
        public var fields: [Cloudflare.Fields]
        public var path: String

        public init(fields: [Cloudflare.Fields], path: String) {
            self.fields = fields
            self.path = path
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetItemQueryReply: Hashable, Sendable, JSON.Coded {
        public var pagination: Cloudflare.GetItemQueryReply.Pagination
        public var result: [Cloudflare.Result35]
        public let success: Cloudflare.GetItemQueryReply.Success

        public init(pagination: Cloudflare.GetItemQueryReply.Pagination, result: [Cloudflare.Result35]) {
            self.pagination = pagination
            self.result = result
            self.success = .`true`
        }

        private init(pagination: Cloudflare.GetItemQueryReply.Pagination, result: [Cloudflare.Result35], success: Cloudflare.GetItemQueryReply.Success) {
            self.pagination = pagination
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.GetItemQueryReply.Pagination {
    @Coded(keys: .snake)
    public struct Cursors: Hashable, Sendable, JSON.Coded {
        public var current: String
        public var first: String
        public var next: String?
        public var prev: String?

        public init(current: String, first: String, next: String? = nil, prev: String? = nil) {
            self.current = current
            self.first = first
            self.next = next
            self.prev = prev
        }
    }
}

extension Cloudflare.GetItemQueryReply.Success {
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

extension Cloudflare.GetItemQueryReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Pagination: Hashable, Sendable, JSON.Coded {
        public var cursors: Cloudflare.GetItemQueryReply.Pagination.Cursors
        public var limit: Int64
        public var page: Int64
        public var total: Double

        public init(cursors: Cloudflare.GetItemQueryReply.Pagination.Cursors, limit: Int64, page: Int64, total: Double) {
            self.cursors = cursors
            self.limit = limit
            self.page = page
            self.total = total
        }
    }
}

extension Cloudflare.GetItemQueryReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetItemGetReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result35
        public var success: Bool

        public init(result: Cloudflare.Result35, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Intent: Hashable, Sendable, JSON.Coded {
        public var clauses: [Cloudflare.Clauses]
        public var indicators: [String]
        public var unsupportedTerms: [String]
        public var exclusions: Cloudflare.Exclusions?

        public init(clauses: [Cloudflare.Clauses], indicators: [String], unsupportedTerms: [String], exclusions: Cloudflare.Exclusions? = nil) {
            self.clauses = clauses
            self.indicators = indicators
            self.unsupportedTerms = unsupportedTerms
            self.exclusions = exclusions
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Fields3: Hashable, Sendable, JSON.Coded {
        public var attacker: Cloudflare.Attacker2?
        public var attackerCountry: Cloudflare.Attacker2?
        public var indicator: Cloudflare.Attacker2?
        public var indicatorType: Cloudflare.Attacker2?
        public var tags: Cloudflare.Attacker2?
        public var targetIndustry: Cloudflare.Attacker2?

        public init(
            attacker: Cloudflare.Attacker2? = nil,
            attackerCountry: Cloudflare.Attacker2? = nil,
            indicator: Cloudflare.Attacker2? = nil,
            indicatorType: Cloudflare.Attacker2? = nil,
            tags: Cloudflare.Attacker2? = nil,
            targetIndustry: Cloudflare.Attacker2? = nil
        ) {
            self.attacker = attacker
            self.attackerCountry = attackerCountry
            self.indicator = indicator
            self.indicatorType = indicatorType
            self.tags = tags
            self.targetIndustry = targetIndustry
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata5: Hashable, Sendable, JSON.Coded {
        @Named("additionalProperties")
        public var additionalProperties: Cloudflare.Items
        public var nullable: Bool
        public var type: String

        public init(additionalProperties: Cloudflare.Items, nullable: Bool, type: String) {
            self.additionalProperties = additionalProperties
            self.nullable = nullable
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetDeviceReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var messages: [Cloudflare.TeamsDevicesV4ResponseMessage]
        public var result: Cloudflare.TeamsDevicesPhysicalDevice
        public var success: Bool

        public init(errors: [Cloudflare.TeamsDevicesV4ResponseMessage], messages: [Cloudflare.TeamsDevicesV4ResponseMessage], result: Cloudflare.TeamsDevicesPhysicalDevice, success: Bool) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringHttpDetailsPercentilesResponse: Hashable, Sendable, JSON.Coded {
        @Named("dnsResponseTimeMs")
        public var dnsResponseTimeMs: Cloudflare.DigitalExperienceMonitoringPercentiles?
        @Named("resourceFetchTimeMs")
        public var resourceFetchTimeMs: Cloudflare.DigitalExperienceMonitoringPercentiles?
        @Named("serverResponseTimeMs")
        public var serverResponseTimeMs: Cloudflare.DigitalExperienceMonitoringPercentiles?

        public init(
            dnsResponseTimeMs: Cloudflare.DigitalExperienceMonitoringPercentiles? = nil,
            resourceFetchTimeMs: Cloudflare.DigitalExperienceMonitoringPercentiles? = nil,
            serverResponseTimeMs: Cloudflare.DigitalExperienceMonitoringPercentiles? = nil
        ) {
            self.dnsResponseTimeMs = dnsResponseTimeMs
            self.resourceFetchTimeMs = resourceFetchTimeMs
            self.serverResponseTimeMs = serverResponseTimeMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringHttpDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var host: String?
        @Named("httpStats")
        public var httpStats: Cloudflare.DigitalExperienceMonitoringHttpDetailsResponse.HttpStats?
        @Named("httpStatsByColo")
        public var httpStatsByColo: [Cloudflare.DigitalExperienceMonitoringHttpDetailsResponse.HttpStatsByColo]?
        public var interval: String?
        public var kind: String?
        public var method: String?
        public var name: String?
        public var targetPolicies: [Cloudflare.TargetPolicies]?
        public var targeted: Bool?

        public init(
            host: String? = nil,
            httpStats: Cloudflare.DigitalExperienceMonitoringHttpDetailsResponse.HttpStats? = nil,
            httpStatsByColo: [Cloudflare.DigitalExperienceMonitoringHttpDetailsResponse.HttpStatsByColo]? = nil,
            interval: String? = nil,
            kind: String? = nil,
            method: String? = nil,
            name: String? = nil,
            targetPolicies: [Cloudflare.TargetPolicies]? = nil,
            targeted: Bool? = nil
        ) {
            self.host = host
            self.httpStats = httpStats
            self.httpStatsByColo = httpStatsByColo
            self.interval = interval
            self.kind = kind
            self.method = method
            self.name = name
            self.targetPolicies = targetPolicies
            self.targeted = targeted
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringHttpDetailsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpStats: Hashable, Sendable, JSON.Coded {
        @Named("availabilityPct")
        public var availabilityPct: Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime
        @Named("dnsResponseTimeMs")
        public var dnsResponseTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime
        @Named("httpStatusCode")
        public var httpStatusCode: [Cloudflare.HttpStatusCode]
        @Named("resourceFetchTimeMs")
        public var resourceFetchTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime
        @Named("serverResponseTimeMs")
        public var serverResponseTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime
        @Named("uniqueDevicesTotal")
        public var uniqueDevicesTotal: Int64

        public init(
            availabilityPct: Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime,
            dnsResponseTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime,
            httpStatusCode: [Cloudflare.HttpStatusCode],
            resourceFetchTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime,
            serverResponseTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime,
            uniqueDevicesTotal: Int64
        ) {
            self.availabilityPct = availabilityPct
            self.dnsResponseTimeMs = dnsResponseTimeMs
            self.httpStatusCode = httpStatusCode
            self.resourceFetchTimeMs = resourceFetchTimeMs
            self.serverResponseTimeMs = serverResponseTimeMs
            self.uniqueDevicesTotal = uniqueDevicesTotal
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringHttpDetailsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpStatsByColo: Hashable, Sendable, JSON.Coded {
        @Named("availabilityPct")
        public var availabilityPct: Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime
        public var colo: String
        @Named("dnsResponseTimeMs")
        public var dnsResponseTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime
        @Named("httpStatusCode")
        public var httpStatusCode: [Cloudflare.HttpStatusCode]
        @Named("resourceFetchTimeMs")
        public var resourceFetchTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime
        @Named("serverResponseTimeMs")
        public var serverResponseTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime
        @Named("uniqueDevicesTotal")
        public var uniqueDevicesTotal: Int64

        public init(
            availabilityPct: Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime,
            colo: String,
            dnsResponseTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime,
            httpStatusCode: [Cloudflare.HttpStatusCode],
            resourceFetchTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime,
            serverResponseTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime,
            uniqueDevicesTotal: Int64
        ) {
            self.availabilityPct = availabilityPct
            self.colo = colo
            self.dnsResponseTimeMs = dnsResponseTimeMs
            self.httpStatusCode = httpStatusCode
            self.resourceFetchTimeMs = resourceFetchTimeMs
            self.serverResponseTimeMs = serverResponseTimeMs
            self.uniqueDevicesTotal = uniqueDevicesTotal
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTracerouteDetailsPercentilesResponse: Hashable, Sendable, JSON.Coded {
        @Named("hopsCount")
        public var hopsCount: Cloudflare.DigitalExperienceMonitoringPercentiles?
        @Named("packetLossPct")
        public var packetLossPct: Cloudflare.DigitalExperienceMonitoringPercentiles?
        @Named("roundTripTimeMs")
        public var roundTripTimeMs: Cloudflare.DigitalExperienceMonitoringPercentiles?

        public init(
            hopsCount: Cloudflare.DigitalExperienceMonitoringPercentiles? = nil,
            packetLossPct: Cloudflare.DigitalExperienceMonitoringPercentiles? = nil,
            roundTripTimeMs: Cloudflare.DigitalExperienceMonitoringPercentiles? = nil
        ) {
            self.hopsCount = hopsCount
            self.packetLossPct = packetLossPct
            self.roundTripTimeMs = roundTripTimeMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringTracerouteDetailsResponse: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var interval: String
        public let kind: Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse.Kind
        public var name: String
        public var targetPolicies: [Cloudflare.TargetPolicies]?
        public var targeted: Bool?
        @Named("tracerouteStats")
        public var tracerouteStats: Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse.TracerouteStats?
        @Named("tracerouteStatsByColo")
        public var tracerouteStatsByColo: [Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse.TracerouteStatsByColo]?

        public init(
            host: String,
            interval: String,
            name: String,
            targetPolicies: [Cloudflare.TargetPolicies]? = nil,
            targeted: Bool? = nil,
            tracerouteStats: Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse.TracerouteStats? = nil,
            tracerouteStatsByColo: [Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse.TracerouteStatsByColo]? = nil
        ) {
            self.host = host
            self.interval = interval
            self.name = name
            self.targetPolicies = targetPolicies
            self.targeted = targeted
            self.tracerouteStats = tracerouteStats
            self.tracerouteStatsByColo = tracerouteStatsByColo
            self.kind = .traceroute
        }

        private init(
            host: String,
            interval: String,
            kind: Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse.Kind,
            name: String,
            targetPolicies: [Cloudflare.TargetPolicies]?,
            targeted: Bool?,
            tracerouteStats: Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse.TracerouteStats?,
            tracerouteStatsByColo: [Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse.TracerouteStatsByColo]?
        ) {
            self.host = host
            self.interval = interval
            self.kind = kind
            self.name = name
            self.targetPolicies = targetPolicies
            self.targeted = targeted
            self.tracerouteStats = tracerouteStats
            self.tracerouteStatsByColo = tracerouteStatsByColo
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case traceroute
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TracerouteStats: Hashable, Sendable, JSON.Coded {
        @Named("availabilityPct")
        public var availabilityPct: Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime
        @Named("hopsCount")
        public var hopsCount: Cloudflare.DigitalExperienceMonitoringTestStatOverTime
        @Named("packetLossPct")
        public var packetLossPct: Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime
        @Named("roundTripTimeMs")
        public var roundTripTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime
        @Named("uniqueDevicesTotal")
        public var uniqueDevicesTotal: Int64

        public init(
            availabilityPct: Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime,
            hopsCount: Cloudflare.DigitalExperienceMonitoringTestStatOverTime,
            packetLossPct: Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime,
            roundTripTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime,
            uniqueDevicesTotal: Int64
        ) {
            self.availabilityPct = availabilityPct
            self.hopsCount = hopsCount
            self.packetLossPct = packetLossPct
            self.roundTripTimeMs = roundTripTimeMs
            self.uniqueDevicesTotal = uniqueDevicesTotal
        }
    }
}

extension Cloudflare.DigitalExperienceMonitoringTracerouteDetailsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TracerouteStatsByColo: Hashable, Sendable, JSON.Coded {
        @Named("availabilityPct")
        public var availabilityPct: Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime
        public var colo: String
        @Named("hopsCount")
        public var hopsCount: Cloudflare.DigitalExperienceMonitoringTestStatOverTime
        @Named("packetLossPct")
        public var packetLossPct: Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime
        @Named("roundTripTimeMs")
        public var roundTripTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime
        @Named("uniqueDevicesTotal")
        public var uniqueDevicesTotal: Int64

        public init(
            availabilityPct: Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime,
            colo: String,
            hopsCount: Cloudflare.DigitalExperienceMonitoringTestStatOverTime,
            packetLossPct: Cloudflare.DigitalExperienceMonitoringTestStatPctOverTime,
            roundTripTimeMs: Cloudflare.DigitalExperienceMonitoringTestStatOverTime,
            uniqueDevicesTotal: Int64
        ) {
            self.availabilityPct = availabilityPct
            self.colo = colo
            self.hopsCount = hopsCount
            self.packetLossPct = packetLossPct
            self.roundTripTimeMs = roundTripTimeMs
            self.uniqueDevicesTotal = uniqueDevicesTotal
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DigitalExperienceMonitoringWarpConfigChangeEvent: Hashable, Sendable, JSON.Coded {
        public var deviceId: String?
        public var deviceRegistration: String?
        public var from: Cloudflare.DigitalExperienceMonitoringWarpConfigDetails?
        public var hostname: String?
        public var registrationId: String?
        public var serialNumber: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var to: Cloudflare.DigitalExperienceMonitoringWarpConfigDetails?
        public var userEmail: String?

        public init(
            deviceId: String? = nil,
            deviceRegistration: String? = nil,
            from: Cloudflare.DigitalExperienceMonitoringWarpConfigDetails? = nil,
            hostname: String? = nil,
            registrationId: String? = nil,
            serialNumber: String? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            to: Cloudflare.DigitalExperienceMonitoringWarpConfigDetails? = nil,
            userEmail: String? = nil
        ) {
            self.deviceId = deviceId
            self.deviceRegistration = deviceRegistration
            self.from = from
            self.hostname = hostname
            self.registrationId = registrationId
            self.serialNumber = serialNumber
            self.timestamp = timestamp
            self.to = to
            self.userEmail = userEmail
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDataClass: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
        public var expression: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dataTags: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
            expression: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            sensitivityLevels: [Cloudflare.DlpSensitivityLevelRef],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.createdAt = createdAt
            self.dataTags = dataTags
            self.expression = expression
            self.id = id
            self.name = name
            self.sensitivityLevels = sensitivityLevels
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDataTagCategory: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var tags: [Cloudflare.DlpDataTag]
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            tags: [Cloudflare.DlpDataTag],
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            templateId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.tags = tags
            self.updatedAt = updatedAt
            self.description = description
            self.templateId = templateId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDataTagCategoryTemplate: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var tags: [Cloudflare.DlpDataTagTemplate]

        public init(description: String, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String, tags: [Cloudflare.DlpDataTagTemplate]) {
            self.description = description
            self.id = id
            self.name = name
            self.tags = tags
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DlpDatasetNewVersion: Hashable, Sendable, JSON.Coded {
        public var encodingVersion: Int32
        public var maxCells: Int64
        public var version: Int64
        public var caseSensitive: Bool?
        public var columns: [Cloudflare.DlpDatasetColumn]?
        public var secret: String?

        public init(encodingVersion: Int32, maxCells: Int64, version: Int64, caseSensitive: Bool? = nil, columns: [Cloudflare.DlpDatasetColumn]? = nil, secret: String? = nil) {
            self.encodingVersion = encodingVersion
            self.maxCells = maxCells
            self.version = version
            self.caseSensitive = caseSensitive
            self.columns = columns
            self.secret = secret
        }
    }
}
