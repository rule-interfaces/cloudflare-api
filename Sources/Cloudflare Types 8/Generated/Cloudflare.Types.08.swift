public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_3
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
    public struct SmartshieldSmartShieldSettingsGetResponse: Hashable, Sendable, JSON.Coded {
        public var cacheReserve: Cloudflare.CacheReserve
        public var regionalTieredCache: Cloudflare.CacheReserve
        public var smartRouting: Cloudflare.CacheReserve
        public var smartTieredCache: Cloudflare.SmartTieredCache
        public var healthchecksCount: Int64

        public init(
            cacheReserve: Cloudflare.CacheReserve,
            regionalTieredCache: Cloudflare.CacheReserve,
            smartRouting: Cloudflare.CacheReserve,
            smartTieredCache: Cloudflare.SmartTieredCache,
            healthchecksCount: Int64
        ) {
            self.cacheReserve = cacheReserve
            self.regionalTieredCache = regionalTieredCache
            self.smartRouting = smartRouting
            self.smartTieredCache = smartTieredCache
            self.healthchecksCount = healthchecksCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmartshieldSmartShieldSettingsPatchResponse: Hashable, Sendable, JSON.Coded {
        public var cacheReserve: Cloudflare.CacheReserve
        public var regionalTieredCache: Cloudflare.CacheReserve
        public var smartRouting: Cloudflare.CacheReserve
        public var smartTieredCache: Cloudflare.SmartTieredCache

        public init(cacheReserve: Cloudflare.CacheReserve, regionalTieredCache: Cloudflare.CacheReserve, smartRouting: Cloudflare.CacheReserve, smartTieredCache: Cloudflare.SmartTieredCache) {
            self.cacheReserve = cacheReserve
            self.regionalTieredCache = regionalTieredCache
            self.smartRouting = smartRouting
            self.smartTieredCache = smartTieredCache
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryCountResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.ObservatoryCountResponse.Result?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.ObservatoryCountResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ObservatoryCountResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var count: Int64?

        public init(count: Int64? = nil) {
            self.count = count
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryTrendResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.ObservatoryTrend?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.ObservatoryTrend? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryScheduleResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]
        public var messages: [Cloudflare.ImagesMessages2]
        public var success: Bool
        public var result: Cloudflare.ObservatorySchedule?

        public init(errors: [Cloudflare.ImagesMessages2], messages: [Cloudflare.ImagesMessages2], success: Bool, result: Cloudflare.ObservatorySchedule? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    public enum ResourceTaggingSetTagsRequestZoneLevel: Hashable, Sendable, JSON.Coded {
        indirect case resourceTaggingSetTagsRequestZoneLevelBase(Cloudflare.ResourceTaggingSetTagsRequestZoneLevelBase)
        indirect case resourceTaggingSetTagsRequestZoneLevelAccessApplicationPolicy(Cloudflare.ResourceTaggingSetTagsRequestZoneLevelAccessApplicationPolicy)
        case other(JSON)
    }
}

extension Cloudflare.ResourceTaggingSetTagsRequestZoneLevel {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["resource_type"] == .string("access_application_policy") {
                    return .resourceTaggingSetTagsRequestZoneLevelAccessApplicationPolicy(try Cloudflare.ResourceTaggingSetTagsRequestZoneLevelAccessApplicationPolicy.coder.parse(json: json))
                }
                if json.isObject
                    && (json["resource_type"] == .string("api_gateway_operation")
                        || json["resource_type"] == .string("custom_certificate")
                        || json["resource_type"] == .string("custom_hostname")
                        || json["resource_type"] == .string("dns_record")
                        || json["resource_type"] == .string("healthcheck")
                        || json["resource_type"] == .string("load_balancer")
                        || json["resource_type"] == .string("managed_client_certificate")
                        || json["resource_type"] == .string("worker_route")
                        || json["resource_type"] == .string("zone")
                        || json["resource_type"] == .string("zone_ruleset"))
                {
                    return .resourceTaggingSetTagsRequestZoneLevelBase(try Cloudflare.ResourceTaggingSetTagsRequestZoneLevelBase.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .resourceTaggingSetTagsRequestZoneLevelBase(let value): try Cloudflare.ResourceTaggingSetTagsRequestZoneLevelBase.coder.json(value)
                case .resourceTaggingSetTagsRequestZoneLevelAccessApplicationPolicy(let value): try Cloudflare.ResourceTaggingSetTagsRequestZoneLevelAccessApplicationPolicy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Outputs: Hashable, Sendable, JSON.Coded {
        public var next: Cloudflare.Next

        public init(next: Cloudflare.Next) {
            self.next = next
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Outputs2: Hashable, Sendable, JSON.Coded {
        public var `false`: Cloudflare.Next
        public var `true`: Cloudflare.Next

        public init(false: Cloudflare.Next, true: Cloudflare.Next) {
            self.`false` = `false`
            self.`true` = `true`
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Outputs3: Hashable, Sendable, JSON.Coded {
        public var fallback: Cloudflare.Next
        public var success: Cloudflare.Next

        public init(fallback: Cloudflare.Next, success: Cloudflare.Next) {
            self.fallback = fallback
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogMaintenanceRunRecord: Hashable, Sendable, JSON.Coded {
        public var configurationType: Cloudflare.R2DataCatalogMaintenanceRunRecord.ConfigurationType
        public var operationResults: [Cloudflare.R2DataCatalogMaintenanceRunOperation]
        public var runId: Int64
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Cloudflare.R2DataCatalogMaintenanceRunRecord.Status
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customerMessage: String?
        public var durationMs: Int64?
        public var outcome: String?
        public var primaryErrorCode: Int32?
        public var requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            configurationType: Cloudflare.R2DataCatalogMaintenanceRunRecord.ConfigurationType,
            operationResults: [Cloudflare.R2DataCatalogMaintenanceRunOperation],
            runId: Int64,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Cloudflare.R2DataCatalogMaintenanceRunRecord.Status,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customerMessage: String? = nil,
            durationMs: Int64? = nil,
            outcome: String? = nil,
            primaryErrorCode: Int32? = nil,
            requestId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.configurationType = configurationType
            self.operationResults = operationResults
            self.runId = runId
            self.startedAt = startedAt
            self.status = status
            self.completedAt = completedAt
            self.customerMessage = customerMessage
            self.durationMs = durationMs
            self.outcome = outcome
            self.primaryErrorCode = primaryErrorCode
            self.requestId = requestId
        }
    }
}

extension Cloudflare.R2DataCatalogMaintenanceRunRecord.ConfigurationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "compaction": .compaction
            case "snapshot_expiration": .snapshotExpiration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compaction: "compaction"
        case .snapshotExpiration: "snapshot_expiration"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogMaintenanceRunRecord.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "succeeded": .succeeded
            case "failed": .failed
            case "interrupted": .interrupted
            case "timed_out": .timedOut
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .succeeded: "succeeded"
        case .failed: "failed"
        case .interrupted: "interrupted"
        case .timedOut: "timed_out"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.R2DataCatalogMaintenanceRunRecord {
    public enum ConfigurationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compaction
        case snapshotExpiration
        case other(String)
    }
}

extension Cloudflare.R2DataCatalogMaintenanceRunRecord {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case succeeded
        case failed
        case interrupted
        case timedOut
        case cancelled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct R2DataCatalogTableDetails: Hashable, Sendable, JSON.Coded {
        public var identifier: Cloudflare.R2DataCatalogTableIdentifier
        public var tableUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var location: String?
        public var metadataLocation: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            identifier: Cloudflare.R2DataCatalogTableIdentifier,
            tableUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            location: String? = nil,
            metadataLocation: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.identifier = identifier
            self.tableUuid = tableUuid
            self.createdAt = createdAt
            self.location = location
            self.metadataLocation = metadataLocation
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Scrape: Hashable, Sendable, JSON.Coded {
        public var results: [Cloudflare.Scrape.Results]
        public var selector: String

        public init(results: [Cloudflare.Scrape.Results], selector: String) {
            self.results = results
            self.selector = selector
        }
    }
}

extension Cloudflare.Scrape {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var attributes: [Cloudflare.Attributes]
        public var html: String
        public var left: Double
        public var top: Double
        public var height: Double?
        public var text: String?
        public var width: Double?

        public init(attributes: [Cloudflare.Attributes], html: String, left: Double, top: Double, height: Double? = nil, text: String? = nil, width: Double? = nil) {
            self.attributes = attributes
            self.html = html
            self.left = left
            self.top = top
            self.height = height
            self.text = text
            self.width = width
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NscInterconnectPhysicalBody: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: String
        public var facility: Cloudflare.NscFacilityInfo
        public var site: String
        public var slotId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var speed: String
        public var virtualPortReservationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var ccrDeviceName: String?

        public init(
            name: String,
            type: String,
            facility: Cloudflare.NscFacilityInfo,
            site: String,
            slotId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            speed: String,
            virtualPortReservationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            ccrDeviceName: String? = nil
        ) {
            self.name = name
            self.type = type
            self.facility = facility
            self.site = site
            self.slotId = slotId
            self.speed = speed
            self.virtualPortReservationId = virtualPortReservationId
            self.ccrDeviceName = ccrDeviceName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureAssetSchemaVendorGroup: Hashable, Sendable, JSON.Coded {
        public var assetClasses: [Cloudflare.PostureAssetSchemaSummary]
        public var vendor: String

        public init(assetClasses: [Cloudflare.PostureAssetSchemaSummary], vendor: String) {
            self.assetClasses = assetClasses
            self.vendor = vendor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureValidateFindingTypeResult: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.PostureFindingTypeValidationError]
        public var valid: Bool

        public init(errors: [Cloudflare.PostureFindingTypeValidationError], valid: Bool) {
            self.errors = errors
            self.valid = valid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePolicyActionsResponse: Hashable, Sendable, JSON.Coded {
        public var remediationTypes: [Cloudflare.PosturePolicyRemediationTypeResponse]
        public var webhookConfigs: [Cloudflare.PosturePolicyWebhookConfigResponse]

        public init(remediationTypes: [Cloudflare.PosturePolicyRemediationTypeResponse], webhookConfigs: [Cloudflare.PosturePolicyWebhookConfigResponse]) {
            self.remediationTypes = remediationTypes
            self.webhookConfigs = webhookConfigs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PosturePolicyLogActionsResponse: Hashable, Sendable, JSON.Coded {
        public var remediations: [Cloudflare.PosturePolicyLogRemediationResponse]
        public var webhooks: [Cloudflare.PosturePolicyLogWebhookResponse]

        public init(remediations: [Cloudflare.PosturePolicyLogRemediationResponse], webhooks: [Cloudflare.PosturePolicyLogWebhookResponse]) {
            self.remediations = remediations
            self.webhooks = webhooks
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureWebhookJob: Hashable, Sendable, JSON.Coded {
        public var assetData: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var parameters: Cloudflare.PostureWebhookJobParameters
        public var status: Cloudflare.PostureWebhookJob.Status
        public var triggeredByActor: Cloudflare.PostureWebhookJob.TriggeredByActor
        public var triggeredById: String
        public var webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var failureDetails: JSON?
        public var failureReason: Cloudflare.PostureWebhookJob.FailureReason?

        public init(
            assetData: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            lastUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            parameters: Cloudflare.PostureWebhookJobParameters,
            status: Cloudflare.PostureWebhookJob.Status,
            triggeredByActor: Cloudflare.PostureWebhookJob.TriggeredByActor,
            triggeredById: String,
            webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            failureDetails: JSON? = nil,
            failureReason: Cloudflare.PostureWebhookJob.FailureReason? = nil
        ) {
            self.assetData = assetData
            self.createdAt = createdAt
            self.id = id
            self.integrationId = integrationId
            self.lastUpdatedAt = lastUpdatedAt
            self.parameters = parameters
            self.status = status
            self.triggeredByActor = triggeredByActor
            self.triggeredById = triggeredById
            self.webhookId = webhookId
            self.failureDetails = failureDetails
            self.failureReason = failureReason
        }
    }
}

extension Cloudflare.PostureWebhookJob.FailureReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Permission Denied": .permissionDenied
            case "Integration Unavailable": .integrationUnavailable
            case "Service Temporarily Unavailable": .serviceTemporarilyUnavailable
            case "System Error": .systemError
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .permissionDenied: "Permission Denied"
        case .integrationUnavailable: "Integration Unavailable"
        case .serviceTemporarilyUnavailable: "Service Temporarily Unavailable"
        case .systemError: "System Error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureWebhookJob.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "processing": .processing
            case "completed": .completed
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .processing: "processing"
        case .completed: "completed"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureWebhookJob.TriggeredByActor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "account_token": .accountToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .accountToken: "account_token"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureWebhookJob {
    public enum FailureReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case permissionDenied
        case integrationUnavailable
        case serviceTemporarilyUnavailable
        case systemError
        case other(String)
    }
}

extension Cloudflare.PostureWebhookJob {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case processing
        case completed
        case failed
        case other(String)
    }
}

extension Cloudflare.PostureWebhookJob {
    public enum TriggeredByActor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case accountToken
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDeviceManagedNetworks: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.TeamsDevicesTlsConfigResponse?
        public var name: String?
        public var networkId: String?
        public var type: String?

        public init(config: Cloudflare.TeamsDevicesTlsConfigResponse? = nil, name: String? = nil, networkId: String? = nil, type: String? = nil) {
            self.config = config
            self.name = name
            self.networkId = networkId
            self.type = type
        }
    }
}

extension Cloudflare {
    public enum TeamsDevicesSplitTunnel: Hashable, Sendable, JSON.Coded {
        indirect case teamsDevicesExcludeSplitTunnelWithAddress(Cloudflare.TeamsDevicesExcludeSplitTunnelWithAddress)
        indirect case teamsDevicesExcludeSplitTunnelWithHost(Cloudflare.TeamsDevicesExcludeSplitTunnelWithHost)
        case other(JSON)
    }
}

extension Cloudflare.TeamsDevicesSplitTunnel {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["address"]) {
                    return .teamsDevicesExcludeSplitTunnelWithAddress(try Cloudflare.TeamsDevicesExcludeSplitTunnelWithAddress.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["host"]) { return .teamsDevicesExcludeSplitTunnelWithHost(try Cloudflare.TeamsDevicesExcludeSplitTunnelWithHost.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamsDevicesExcludeSplitTunnelWithAddress(let value): try Cloudflare.TeamsDevicesExcludeSplitTunnelWithAddress.coder.json(value)
                case .teamsDevicesExcludeSplitTunnelWithHost(let value): try Cloudflare.TeamsDevicesExcludeSplitTunnelWithHost.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    public enum TeamsDevicesSplitTunnelInclude: Hashable, Sendable, JSON.Coded {
        indirect case teamsDevicesIncludeSplitTunnelWithAddress(Cloudflare.TeamsDevicesIncludeSplitTunnelWithAddress)
        indirect case teamsDevicesIncludeSplitTunnelWithHost(Cloudflare.TeamsDevicesIncludeSplitTunnelWithHost)
        case other(JSON)
    }
}

extension Cloudflare.TeamsDevicesSplitTunnelInclude {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["address"]) {
                    return .teamsDevicesIncludeSplitTunnelWithAddress(try Cloudflare.TeamsDevicesIncludeSplitTunnelWithAddress.coder.parse(json: json))
                }
                if json.isObject && Cloudflare.has(json, ["host"]) { return .teamsDevicesIncludeSplitTunnelWithHost(try Cloudflare.TeamsDevicesIncludeSplitTunnelWithHost.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .teamsDevicesIncludeSplitTunnelWithAddress(let value): try Cloudflare.TeamsDevicesIncludeSplitTunnelWithAddress.coder.json(value)
                case .teamsDevicesIncludeSplitTunnelWithHost(let value): try Cloudflare.TeamsDevicesIncludeSplitTunnelWithHost.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDevicePostureIntegrations: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.TeamsDevicesWorkspaceOneConfigResponse?
        public var id: String?
        public var interval: String?
        public var name: String?
        public var type: Cloudflare.TeamsDevicesDevicePostureIntegrations.TypeValue?

        public init(
            config: Cloudflare.TeamsDevicesWorkspaceOneConfigResponse? = nil,
            id: String? = nil,
            interval: String? = nil,
            name: String? = nil,
            type: Cloudflare.TeamsDevicesDevicePostureIntegrations.TypeValue? = nil
        ) {
            self.config = config
            self.id = id
            self.interval = interval
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.TeamsDevicesDevicePostureIntegrations.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workspace_one": .workspaceOne
            case "crowdstrike_s2s": .crowdstrikeS2s
            case "uptycs": .uptycs
            case "intune": .intune
            case "kolide": .kolide
            case "tanium_s2s": .taniumS2s
            case "sentinelone_s2s": .sentineloneS2s
            case "custom_s2s": .customS2s
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workspaceOne: "workspace_one"
        case .crowdstrikeS2s: "crowdstrike_s2s"
        case .uptycs: "uptycs"
        case .intune: "intune"
        case .kolide: "kolide"
        case .taniumS2s: "tanium_s2s"
        case .sentineloneS2s: "sentinelone_s2s"
        case .customS2s: "custom_s2s"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesDevicePostureIntegrations {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workspaceOne
        case crowdstrikeS2s
        case uptycs
        case intune
        case kolide
        case taniumS2s
        case sentineloneS2s
        case customS2s
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDevices: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deleted: Bool?
        public var deviceType: Cloudflare.TeamsDevicesDevices.DeviceType?
        public var id: String?
        public var ip: String?
        public var key: String?
        public var lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var macAddress: String?
        public var manufacturer: String?
        public var model: String?
        public var name: String?
        public var osDistroName: String?
        public var osDistroRevision: String?
        public var osVersion: String?
        public var osVersionExtra: String?
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var serialNumber: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var user: Cloudflare.TeamsDevicesUser?
        public var version: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deleted: Bool? = nil,
            deviceType: Cloudflare.TeamsDevicesDevices.DeviceType? = nil,
            id: String? = nil,
            ip: String? = nil,
            key: String? = nil,
            lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            macAddress: String? = nil,
            manufacturer: String? = nil,
            model: String? = nil,
            name: String? = nil,
            osDistroName: String? = nil,
            osDistroRevision: String? = nil,
            osVersion: String? = nil,
            osVersionExtra: String? = nil,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            serialNumber: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            user: Cloudflare.TeamsDevicesUser? = nil,
            version: String? = nil
        ) {
            self.created = created
            self.deleted = deleted
            self.deviceType = deviceType
            self.id = id
            self.ip = ip
            self.key = key
            self.lastSeen = lastSeen
            self.macAddress = macAddress
            self.manufacturer = manufacturer
            self.model = model
            self.name = name
            self.osDistroName = osDistroName
            self.osDistroRevision = osDistroRevision
            self.osVersion = osVersion
            self.osVersionExtra = osVersionExtra
            self.revokedAt = revokedAt
            self.serialNumber = serialNumber
            self.updated = updated
            self.user = user
            self.version = version
        }
    }
}

extension Cloudflare.TeamsDevicesDevices.DeviceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "windows": .windows
            case "mac": .mac
            case "linux": .linux
            case "android": .android
            case "ios": .ios
            case "chromeos": .chromeos
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .windows: "windows"
        case .mac: "mac"
        case .linux: "linux"
        case .android: "android"
        case .ios: "ios"
        case .chromeos: "chromeos"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesDevices {
    public enum DeviceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case windows
        case mac
        case linux
        case android
        case ios
        case chromeos
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesDevice: Hashable, Sendable, JSON.Coded {
        public var account: Cloudflare.TeamsDevicesAccount?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deleted: Bool?
        public var deviceType: String?
        public var gatewayDeviceId: String?
        public var id: String?
        public var ip: String?
        public var key: String?
        public var keyType: String?
        public var lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var macAddress: String?
        public var model: String?
        public var name: String?
        public var osVersion: String?
        public var serialNumber: String?
        public var tunnelType: String?
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var user: Cloudflare.TeamsDevicesUser?
        public var version: String?

        public init(
            account: Cloudflare.TeamsDevicesAccount? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deleted: Bool? = nil,
            deviceType: String? = nil,
            gatewayDeviceId: String? = nil,
            id: String? = nil,
            ip: String? = nil,
            key: String? = nil,
            keyType: String? = nil,
            lastSeen: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            macAddress: String? = nil,
            model: String? = nil,
            name: String? = nil,
            osVersion: String? = nil,
            serialNumber: String? = nil,
            tunnelType: String? = nil,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            user: Cloudflare.TeamsDevicesUser? = nil,
            version: String? = nil
        ) {
            self.account = account
            self.created = created
            self.deleted = deleted
            self.deviceType = deviceType
            self.gatewayDeviceId = gatewayDeviceId
            self.id = id
            self.ip = ip
            self.key = key
            self.keyType = keyType
            self.lastSeen = lastSeen
            self.macAddress = macAddress
            self.model = model
            self.name = name
            self.osVersion = osVersion
            self.serialNumber = serialNumber
            self.tunnelType = tunnelType
            self.updated = updated
            self.user = user
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result5: Hashable, Sendable, JSON.Coded {
        public var images: [Cloudflare.ImagesImage]?

        public init(images: [Cloudflare.ImagesImage]? = nil) {
            self.images = images
        }
    }
}
