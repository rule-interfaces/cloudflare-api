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
    public struct AigConfigGetLoggingStateReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.AigConfigGetLoggingStateReply.Result
        public var success: Bool

        public init(result: Cloudflare.AigConfigGetLoggingStateReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AigConfigGetLoggingStateReply.Result.Platform {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "legacy": .legacy
            case "workers_observability": .workersObservability
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .legacy: "legacy"
        case .workersObservability: "workers_observability"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigConfigGetLoggingStateReply.Result {
    public enum Platform: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case legacy
        case workersObservability
        case other(String)
    }
}

extension Cloudflare.AigConfigGetLoggingStateReply {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var migrationAvailable: Bool
        public var platform: Cloudflare.AigConfigGetLoggingStateReply.Result.Platform
        public var migratedAt: Int64?

        public init(migrationAvailable: Bool, platform: Cloudflare.AigConfigGetLoggingStateReply.Result.Platform, migratedAt: Int64? = nil) {
            self.migrationAvailable = migrationAvailable
            self.platform = platform
            self.migratedAt = migratedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchStatsReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.AiSearchStatsReply.Result
        public var success: Bool

        public init(result: Cloudflare.AiSearchStatsReply.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AiSearchStatsReply.Result.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2: Hashable, Sendable, JSON.Coded {
        @Named("metadataSizeBytes")
        public var metadataSizeBytes: Int64
        @Named("objectCount")
        public var objectCount: Int64
        @Named("payloadSizeBytes")
        public var payloadSizeBytes: Int64

        public init(metadataSizeBytes: Int64, objectCount: Int64, payloadSizeBytes: Int64) {
            self.metadataSizeBytes = metadataSizeBytes
            self.objectCount = objectCount
            self.payloadSizeBytes = payloadSizeBytes
        }
    }
}

extension Cloudflare.AiSearchStatsReply.Result.Engine {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Vectorize: Hashable, Sendable, JSON.Coded {
        public var dimensions: Int64
        @Named("vectorsCount")
        public var vectorsCount: Int64

        public init(dimensions: Int64, vectorsCount: Int64) {
            self.dimensions = dimensions
            self.vectorsCount = vectorsCount
        }
    }
}

extension Cloudflare.AiSearchStatsReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Engine: Hashable, Sendable, JSON.Coded {
        public var r2: Cloudflare.AiSearchStatsReply.Result.Engine.R2?
        public var vectorize: Cloudflare.AiSearchStatsReply.Result.Engine.Vectorize?

        public init(r2: Cloudflare.AiSearchStatsReply.Result.Engine.R2? = nil, vectorize: Cloudflare.AiSearchStatsReply.Result.Engine.Vectorize? = nil) {
            self.r2 = r2
            self.vectorize = vectorize
        }
    }
}

extension Cloudflare.AiSearchStatsReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var completed: Int64?
        public var degraded: Bool?
        public var engine: Cloudflare.AiSearchStatsReply.Result.Engine?
        public var error: Int64?
        public var fileEmbedErrors: JSON?
        public var indexSourceErrors: JSON?
        public var lastActivity: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var outdated: Int64?
        public var queued: Int64?
        public var running: Int64?
        public var skipped: Int64?

        public init(
            completed: Int64? = nil,
            degraded: Bool? = nil,
            engine: Cloudflare.AiSearchStatsReply.Result.Engine? = nil,
            error: Int64? = nil,
            fileEmbedErrors: JSON? = nil,
            indexSourceErrors: JSON? = nil,
            lastActivity: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            outdated: Int64? = nil,
            queued: Int64? = nil,
            running: Int64? = nil,
            skipped: Int64? = nil
        ) {
            self.completed = completed
            self.degraded = degraded
            self.engine = engine
            self.error = error
            self.fileEmbedErrors = fileEmbedErrors
            self.indexSourceErrors = indexSourceErrors
            self.lastActivity = lastActivity
            self.outdated = outdated
            self.queued = queued
            self.running = running
            self.skipped = skipped
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiSearchMoveInstanceReply: Hashable, Sendable, JSON.Coded {
        public var result: JSON
        public let success: Cloudflare.AiSearchMoveInstanceReply.Success

        public init(result: JSON) {
            self.result = result
            self.success = .`true`
        }

        private init(result: JSON, success: Cloudflare.AiSearchMoveInstanceReply.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.AiSearchMoveInstanceReply.Success {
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

extension Cloudflare.AiSearchMoveInstanceReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChatCompletionsEndpoint2: Hashable, Sendable, JSON.Coded {
        public var disabled: Bool?

        public init(disabled: Bool? = nil) {
            self.disabled = disabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiModelCatalogInputOutputSchema: Hashable, Sendable, JSON.Coded {
        public var input: JSON
        public var output: JSON

        public init(input: JSON, output: JSON) {
            self.input = input
            self.output = output
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiModelCatalogResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var page: Int64
        public var perPage: Int64
        public var totalCount: Int64

        public init(count: Int64, page: Int64, perPage: Int64, totalCount: Int64) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaSensitiveIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaSensitiveIdResponse.Errors]
        public var messages: [Cloudflare.AaaSensitiveIdResponse.Messages]
        public let success: Cloudflare.AaaSensitiveIdResponse.Success
        public var result: Cloudflare.AaaSensitiveIdResponse.Result?

        public init(errors: [Cloudflare.AaaSensitiveIdResponse.Errors], messages: [Cloudflare.AaaSensitiveIdResponse.Messages], result: Cloudflare.AaaSensitiveIdResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.AaaSensitiveIdResponse.Errors],
            messages: [Cloudflare.AaaSensitiveIdResponse.Messages],
            success: Cloudflare.AaaSensitiveIdResponse.Success,
            result: Cloudflare.AaaSensitiveIdResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.AaaSensitiveIdResponse.Success {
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

extension Cloudflare.AaaSensitiveIdResponse.Result: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "id": id.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AaaSensitiveIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.AaaSensitiveIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.AaaSensitiveIdResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.AaaSensitiveIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaApiResponseCommon2: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AaaApiResponseCommon2.Errors]
        public var messages: [Cloudflare.AaaApiResponseCommon2.Messages]
        public let success: Cloudflare.AaaApiResponseCommon2.Success

        public init(errors: [Cloudflare.AaaApiResponseCommon2.Errors], messages: [Cloudflare.AaaApiResponseCommon2.Messages]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.AaaApiResponseCommon2.Errors], messages: [Cloudflare.AaaApiResponseCommon2.Messages], success: Cloudflare.AaaApiResponseCommon2.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.AaaApiResponseCommon2.Success {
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

extension Cloudflare.AaaApiResponseCommon2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.AaaApiResponseCommon2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Messages: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Int64?

        public init(message: String, code: Int64? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.AaaApiResponseCommon2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaWebhookHeaderCreateRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: String
        public var secret: Bool?

        public init(name: String, value: String, secret: Bool? = nil) {
            self.name = name
            self.value = value
            self.secret = secret
        }
    }
}

extension Cloudflare.AaaWebhookHeaderCreateRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "value": "hidden",
                "secret": secret as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaWebhookHeaderUpdateRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var secret: Bool?
        public var value: String?

        public init(name: String, secret: Bool? = nil, value: String? = nil) {
            self.name = name
            self.secret = secret
            self.value = value
        }
    }
}

extension Cloudflare.AaaWebhookHeaderUpdateRequest: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "secret": secret as Any,
                "value": value.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaFilters: Hashable, Sendable, JSON.Coded {
        public var actions: [String]?
        public var affectedAsns: [String]?
        public var affectedComponents: [String]?
        public var affectedLocations: [String]?
        public var airportCode: [String]?
        public var alertTriggerPreferences: [String]?
        public var alertTriggerPreferencesLongWindow: [String]?
        public var alertTriggerPreferencesMinimumThreshold: [String]?
        public var alertTriggerPreferencesOperator: [String]?
        public var alertTriggerPreferencesShortWindow: [String]?
        public var alertTriggerPreferencesValue: [String]?
        public var checkId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var enabled: [String]?
        public var environment: [String]?
        public var event: [String]?
        public var eventSource: [String]?
        public var eventType: [String]?
        public var executionInterval: [String]?
        public var groupBy: [String]?
        public var healthCheckId: [String]?
        public var incidentImpact: [Cloudflare.AaaFilters.IncidentImpact]?
        public var inputId: [String]?
        public var insightClass: [String]?
        public var limit: [String]?
        public var logoTag: [String]?
        public var megabitsPerSecond: [String]?
        public var newHealth: [String]?
        public var newStatus: [String]?
        public var packetsPerSecond: [String]?
        public var poolId: [String]?
        public var popNames: [String]?
        public var product: [String]?
        public var projectId: [String]?
        public var `protocol`: [String]?
        public var queryId: [String]?
        public var queryTag: [String]?
        public var requestsPerSecond: [String]?
        public var selectors: [String]?
        public var services: [String]?
        public var slo: [String]?
        public var source: [Cloudflare.AaaFilters.Source]?
        public var status: [String]?
        public var targetHostname: [String]?
        public var targetIp: [String]?
        public var targetZoneName: [String]?
        public var tokenId: [String]?
        public var totalSpendDollars: [String]?
        public var trafficExclusions: [String]?
        public var tunnelId: [String]?
        public var tunnelName: [String]?
        public var type: [String]?
        public var `where`: [String]?
        public var zones: [String]?

        public init(
            actions: [String]? = nil,
            affectedAsns: [String]? = nil,
            affectedComponents: [String]? = nil,
            affectedLocations: [String]? = nil,
            airportCode: [String]? = nil,
            alertTriggerPreferences: [String]? = nil,
            alertTriggerPreferencesLongWindow: [String]? = nil,
            alertTriggerPreferencesMinimumThreshold: [String]? = nil,
            alertTriggerPreferencesOperator: [String]? = nil,
            alertTriggerPreferencesShortWindow: [String]? = nil,
            alertTriggerPreferencesValue: [String]? = nil,
            checkId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            enabled: [String]? = nil,
            environment: [String]? = nil,
            event: [String]? = nil,
            eventSource: [String]? = nil,
            eventType: [String]? = nil,
            executionInterval: [String]? = nil,
            groupBy: [String]? = nil,
            healthCheckId: [String]? = nil,
            incidentImpact: [Cloudflare.AaaFilters.IncidentImpact]? = nil,
            inputId: [String]? = nil,
            insightClass: [String]? = nil,
            limit: [String]? = nil,
            logoTag: [String]? = nil,
            megabitsPerSecond: [String]? = nil,
            newHealth: [String]? = nil,
            newStatus: [String]? = nil,
            packetsPerSecond: [String]? = nil,
            poolId: [String]? = nil,
            popNames: [String]? = nil,
            product: [String]? = nil,
            projectId: [String]? = nil,
            protocol: [String]? = nil,
            queryId: [String]? = nil,
            queryTag: [String]? = nil,
            requestsPerSecond: [String]? = nil,
            selectors: [String]? = nil,
            services: [String]? = nil,
            slo: [String]? = nil,
            source: [Cloudflare.AaaFilters.Source]? = nil,
            status: [String]? = nil,
            targetHostname: [String]? = nil,
            targetIp: [String]? = nil,
            targetZoneName: [String]? = nil,
            tokenId: [String]? = nil,
            totalSpendDollars: [String]? = nil,
            trafficExclusions: [String]? = nil,
            tunnelId: [String]? = nil,
            tunnelName: [String]? = nil,
            type: [String]? = nil,
            where: [String]? = nil,
            zones: [String]? = nil
        ) {
            self.actions = actions
            self.affectedAsns = affectedAsns
            self.affectedComponents = affectedComponents
            self.affectedLocations = affectedLocations
            self.airportCode = airportCode
            self.alertTriggerPreferences = alertTriggerPreferences
            self.alertTriggerPreferencesLongWindow = alertTriggerPreferencesLongWindow
            self.alertTriggerPreferencesMinimumThreshold = alertTriggerPreferencesMinimumThreshold
            self.alertTriggerPreferencesOperator = alertTriggerPreferencesOperator
            self.alertTriggerPreferencesShortWindow = alertTriggerPreferencesShortWindow
            self.alertTriggerPreferencesValue = alertTriggerPreferencesValue
            self.checkId = checkId
            self.enabled = enabled
            self.environment = environment
            self.event = event
            self.eventSource = eventSource
            self.eventType = eventType
            self.executionInterval = executionInterval
            self.groupBy = groupBy
            self.healthCheckId = healthCheckId
            self.incidentImpact = incidentImpact
            self.inputId = inputId
            self.insightClass = insightClass
            self.limit = limit
            self.logoTag = logoTag
            self.megabitsPerSecond = megabitsPerSecond
            self.newHealth = newHealth
            self.newStatus = newStatus
            self.packetsPerSecond = packetsPerSecond
            self.poolId = poolId
            self.popNames = popNames
            self.product = product
            self.projectId = projectId
            self.`protocol` = `protocol`
            self.queryId = queryId
            self.queryTag = queryTag
            self.requestsPerSecond = requestsPerSecond
            self.selectors = selectors
            self.services = services
            self.slo = slo
            self.source = source
            self.status = status
            self.targetHostname = targetHostname
            self.targetIp = targetIp
            self.targetZoneName = targetZoneName
            self.tokenId = tokenId
            self.totalSpendDollars = totalSpendDollars
            self.trafficExclusions = trafficExclusions
            self.tunnelId = tunnelId
            self.tunnelName = tunnelName
            self.type = type
            self.`where` = `where`
            self.zones = zones
        }
    }
}

extension Cloudflare.AaaFilters.IncidentImpact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INCIDENT_IMPACT_NONE": .incidentImpactNone
            case "INCIDENT_IMPACT_MINOR": .incidentImpactMinor
            case "INCIDENT_IMPACT_MAJOR": .incidentImpactMajor
            case "INCIDENT_IMPACT_CRITICAL": .incidentImpactCritical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .incidentImpactNone: "INCIDENT_IMPACT_NONE"
        case .incidentImpactMinor: "INCIDENT_IMPACT_MINOR"
        case .incidentImpactMajor: "INCIDENT_IMPACT_MAJOR"
        case .incidentImpactCritical: "INCIDENT_IMPACT_CRITICAL"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AaaFilters.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workers_analytics_engine": .workersAnalyticsEngine
            case "sql_api": .sqlApi
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workersAnalyticsEngine: "workers_analytics_engine"
        case .sqlApi: "sql_api"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AaaFilters {
    public enum IncidentImpact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case incidentImpactNone
        case incidentImpactMinor
        case incidentImpactMajor
        case incidentImpactCritical
        case other(String)
    }
}

extension Cloudflare.AaaFilters {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workersAnalyticsEngine
        case sqlApi
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaSilenceCreateRequest: Hashable, Sendable, JSON.Coded {
        public var endTime: String?
        public var policyId: String?
        public var startTime: String?

        public init(endTime: String? = nil, policyId: String? = nil, startTime: String? = nil) {
            self.endTime = endTime
            self.policyId = policyId
            self.startTime = startTime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaSilenceUpdateRequest: Hashable, Sendable, JSON.Coded {
        public var endTime: String?
        public var id: String?
        public var startTime: String?

        public init(endTime: String? = nil, id: String? = nil, startTime: String? = nil) {
            self.endTime = endTime
            self.id = id
            self.startTime = startTime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtFilter: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var op: String
        public var values: [Cloudflare.ArtFilter.Values]

        public init(name: String, op: String, values: [Cloudflare.ArtFilter.Values]) {
            self.name = name
            self.op = op
            self.values = values
        }
    }
}

extension Cloudflare.ArtFilter.Values {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                if json.isNumber {
                    do throws(JSON.Error) {
                        return .integer(try Int64.coder.parse(json: json))
                    } catch {}
                }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ArtFilter {
    public enum Values: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case flag(Bool)
        indirect case integer(Int64)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlLogExplorerQueryResponse: Hashable, Sendable, JSON.Coded {
        public var data: [JSON]
        public var rows: Int64

        public init(data: [JSON], rows: Int64) {
            self.data = data
            self.rows = rows
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableUsageApiV2GroupBy: Hashable, Sendable, JSON.Coded {
        @Named("Key")
        public var key: String
        @Named("Type")
        public var type: Cloudflare.BillableUsageApiV2GroupBy.TypeValue

        public init(key: String, type: Cloudflare.BillableUsageApiV2GroupBy.TypeValue) {
            self.key = key
            self.type = type
        }
    }
}

extension Cloudflare.BillableUsageApiV2GroupBy.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "TAG": .tag
            case "DIMENSION": .dimension
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .tag: "TAG"
        case .dimension: "DIMENSION"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillableUsageApiV2GroupBy {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case tag
        case dimension
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableUsageApiV2TimePeriod: Hashable, Sendable, JSON.Coded {
        @Named("From")
        public var from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("To")
        public var to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(from: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, to: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.from = from
            self.to = to
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandProtectionApiLogoMatch: Hashable, Sendable, JSON.Coded {
        public var matches: [[String: JSON]]?
        public var total: Int64?

        public init(matches: [[String: JSON]]? = nil, total: Int64? = nil) {
            self.matches = matches
            self.total = total
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandProtectionApiLogo: Hashable, Sendable, JSON.Coded {
        public var id: Int64?
        public var tag: String?
        public var uploadPath: String?

        public init(id: Int64? = nil, tag: String? = nil, uploadPath: String? = nil) {
            self.id = id
            self.tag = tag
            self.uploadPath = uploadPath
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandProtectionApiQueryMatch: Hashable, Sendable, JSON.Coded {
        public var matches: [[String: JSON]]?
        public var total: Int64?

        public init(matches: [[String: JSON]]? = nil, total: Int64? = nil) {
            self.matches = matches
            self.total = total
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandProtectionApiURLSubmit: Hashable, Sendable, JSON.Coded {
        public var skippedUrls: [[String: JSON]]?
        public var submittedUrls: [[String: JSON]]?

        public init(skippedUrls: [[String: JSON]]? = nil, submittedUrls: [[String: JSON]]? = nil) {
            self.skippedUrls = skippedUrls
            self.submittedUrls = submittedUrls
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrandProtectionApiURLInfo: Hashable, Sendable, JSON.Coded {
        public var result: [[String: JSON]]?

        public init(result: [[String: JSON]]? = nil) {
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexExtensionEventFilter: Hashable, Sendable, JSON.Coded {
        public var field: Cloudflare.BrexExtensionEventFilter.Field
        public var op: Cloudflare.BrexExtensionEventFilter.Op
        public var value: Cloudflare.BrexExtensionEventFilter.Value

        public init(field: Cloudflare.BrexExtensionEventFilter.Field, op: Cloudflare.BrexExtensionEventFilter.Op, value: Cloudflare.BrexExtensionEventFilter.Value) {
            self.field = field
            self.op = op
            self.value = value
        }
    }
}

extension Cloudflare.BrexExtensionEventFilter.Field {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "timestamp": .timestamp
            case "durationMs": .durationMs
            case "eventName": .eventName
            case "action": .action
            case "userEmail": .userEmail
            case "registrationId": .registrationId
            case "eventId": .eventId
            case "policyId": .policyId
            case "url": .url
            case "matchedDlpProfiles": .matchedDlpProfiles
            case "inventoryExtensionId": .inventoryExtensionId
            case "inventoryExtensionName": .inventoryExtensionName
            case "inventoryExtensionVersion": .inventoryExtensionVersion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .timestamp: "timestamp"
        case .durationMs: "durationMs"
        case .eventName: "eventName"
        case .action: "action"
        case .userEmail: "userEmail"
        case .registrationId: "registrationId"
        case .eventId: "eventId"
        case .policyId: "policyId"
        case .url: "url"
        case .matchedDlpProfiles: "matchedDlpProfiles"
        case .inventoryExtensionId: "inventoryExtensionId"
        case .inventoryExtensionName: "inventoryExtensionName"
        case .inventoryExtensionVersion: "inventoryExtensionVersion"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BrexExtensionEventFilter.Op {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eq": .eq
            case "neq": .neq
            case "in": .`in`
            case "notIn": .notIn
            case "contains": .contains
            case "notContains": .notContains
            case "includes": .includes
            case "notIncludes": .notIncludes
            case "gte": .gte
            case "lte": .lte
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eq: "eq"
        case .neq: "neq"
        case .`in`: "in"
        case .notIn: "notIn"
        case .contains: "contains"
        case .notContains: "notContains"
        case .includes: "includes"
        case .notIncludes: "notIncludes"
        case .gte: "gte"
        case .lte: "lte"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BrexExtensionEventFilter.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .integer(try Int64.coder.parse(json: json)) }
                if json.isArray {
                    do throws(JSON.Error) {
                        return .textList(try JSON.Array(String.coder).parse(json: json))
                    } catch {}
                }
                if json.isArray { return .integerList(try JSON.Array(Int64.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .integer(let value): try Int64.coder.json(value)
                case .textList(let value): try JSON.Array(String.coder).json(value)
                case .integerList(let value): try JSON.Array(Int64.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrexExtensionEventFilter {
    public enum Field: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case timestamp
        case durationMs
        case eventName
        case action
        case userEmail
        case registrationId
        case eventId
        case policyId
        case url
        case matchedDlpProfiles
        case inventoryExtensionId
        case inventoryExtensionName
        case inventoryExtensionVersion
        case other(String)
    }
}

extension Cloudflare.BrexExtensionEventFilter {
    public enum Op: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eq
        case neq
        case `in`
        case notIn
        case contains
        case notContains
        case includes
        case notIncludes
        case gte
        case lte
        case other(String)
    }
}

extension Cloudflare.BrexExtensionEventFilter {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case integer(Int64)
        indirect case textList([String])
        indirect case integerList([Int64])
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddScriptTag: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var id: String?
        public var type: String?
        public var url: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(content: String? = nil, id: String? = nil, type: String? = nil, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.content = content
            self.id = id
            self.type = type
            self.url = url
        }
    }
}
