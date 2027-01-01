public import Cloudflare_Namespace
public import Coder
public import Domain
public import IETF_RFC_3339
public import IETF_RFC_6570
public import IETF_RFC_9562
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_6570
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareK2K2SubscriptionIdResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CloudflareK2K2SubscriptionIdResponse.Errors]
        public var messages: [Cloudflare.CloudflareK2K2SubscriptionIdResponse.Messages]
        public var result: Cloudflare.CloudflareK2K2SubscriptionIdResponse.Result
        public var success: Bool

        public init(
            errors: [Cloudflare.CloudflareK2K2SubscriptionIdResponse.Errors],
            messages: [Cloudflare.CloudflareK2K2SubscriptionIdResponse.Messages],
            result: Cloudflare.CloudflareK2K2SubscriptionIdResponse.Result,
            success: Bool
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.CloudflareK2K2SubscriptionIdResponse {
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

extension Cloudflare.CloudflareK2K2SubscriptionIdResponse {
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

extension Cloudflare.CloudflareK2K2SubscriptionIdResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiVersioningReleaseCalendarEntry: Hashable, Sendable, JSON.Coded {
        public var train: String
        public var version: String
        public var versionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>

        public init(train: String, version: String, versionDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>) {
            self.train = train
            self.version = version
            self.versionDate = versionDate
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BuildsTriggerDeployHookResponse: Hashable, Sendable, JSON.Coded {
        public var alreadyExists: Bool?
        public var buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Cloudflare.BuildsTriggerDeployHookResponse.Status?

        public init(
            alreadyExists: Bool? = nil,
            buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Cloudflare.BuildsTriggerDeployHookResponse.Status? = nil
        ) {
            self.alreadyExists = alreadyExists
            self.buildUuid = buildUuid
            self.createdOn = createdOn
            self.status = status
        }
    }
}

extension Cloudflare.BuildsTriggerDeployHookResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "initializing": .initializing
            case "running": .running
            case "stopped": .stopped
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .initializing: "initializing"
        case .running: "running"
        case .stopped: "stopped"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BuildsTriggerDeployHookResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case initializing
        case running
        case stopped
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSettings2: Hashable, Sendable, JSON.Coded {
        public var chinaNetwork: Bool
        public var clientCertificateForwarding: Bool
        public var hostname: String

        public init(chinaNetwork: Bool, clientCertificateForwarding: Bool, hostname: String) {
            self.chinaNetwork = chinaNetwork
            self.clientCertificateForwarding = clientCertificateForwarding
            self.hostname = hostname
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiAuditApiMessage: Hashable, Sendable, JSON.Coded {
        public var code: Int64
        public var message: String

        public init(code: Int64, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldAuthIdCharacteristic: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Cloudflare.ApiShieldAuthIdCharacteristic.TypeValue

        public init(name: String, type: Cloudflare.ApiShieldAuthIdCharacteristic.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.ApiShieldAuthIdCharacteristic.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "header": .header
            case "cookie": .cookie
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .header: "header"
        case .cookie: "cookie"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldAuthIdCharacteristic {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case header
        case cookie
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldAuthIdCharacteristicJwtClaim: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let type: Cloudflare.ApiShieldAuthIdCharacteristicJwtClaim.TypeValue

        public init(name: String) {
            self.name = name
            self.type = .jwt
        }

        private init(name: String, type: Cloudflare.ApiShieldAuthIdCharacteristicJwtClaim.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Cloudflare.ApiShieldAuthIdCharacteristicJwtClaim.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldAuthIdCharacteristicJwtClaim {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwt
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldApiDiscoveryPatchMultipleRequestEntry: Hashable, Sendable, JSON.Coded {
        public var state: Cloudflare.ApiShieldApiDiscoveryPatchMultipleRequestEntry.State?

        public init(state: Cloudflare.ApiShieldApiDiscoveryPatchMultipleRequestEntry.State? = nil) {
            self.state = state
        }
    }
}

extension Cloudflare.ApiShieldApiDiscoveryPatchMultipleRequestEntry.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "review": .review
            case "ignored": .ignored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .review: "review"
        case .ignored: "ignored"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldApiDiscoveryPatchMultipleRequestEntry {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case review
        case ignored
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldResponseExpressionTemplatesFallthrough: Hashable, Sendable, JSON.Coded {
        public var expression: String
        public var title: String

        public init(expression: String, title: String) {
            self.expression = expression
            self.title = title
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOperationIdSelector: Hashable, Sendable, JSON.Coded {
        public var include: Cloudflare.ApiShieldOperationIdSelector.Include

        public init(include: Cloudflare.ApiShieldOperationIdSelector.Include) {
            self.include = include
        }
    }
}

extension Cloudflare.ApiShieldOperationIdSelector {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Include: Hashable, Sendable, JSON.Coded {
        public var operationIds: [String]

        public init(operationIds: [String]) {
            self.operationIds = operationIds
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldFullManagedLabel: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: JSON
        public var name: String
        public var source: String
        public var mappedResources: JSON?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metadata: JSON,
            name: String,
            source: String,
            mappedResources: JSON? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.lastUpdated = lastUpdated
            self.metadata = metadata
            self.name = name
            self.source = source
            self.mappedResources = mappedResources
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldFullLabel: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: JSON
        public var name: String
        public var source: Cloudflare.ApiShieldFullLabel.Source
        public var mappedResources: JSON?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metadata: JSON,
            name: String,
            source: Cloudflare.ApiShieldFullLabel.Source,
            mappedResources: JSON? = nil
        ) {
            self.createdAt = createdAt
            self.description = description
            self.lastUpdated = lastUpdated
            self.metadata = metadata
            self.name = name
            self.source = source
            self.mappedResources = mappedResources
        }
    }
}

extension Cloudflare.ApiShieldFullLabel.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "managed": .managed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .managed: "managed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldFullLabel {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case managed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldLabelRequest: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var metadata: JSON?

        public init(name: String, description: String? = nil, metadata: JSON? = nil) {
            self.name = name
            self.description = description
            self.metadata = metadata
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldLabel: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var metadata: JSON
        public var name: String
        public var source: Cloudflare.ApiShieldLabel.Source

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            metadata: JSON,
            name: String,
            source: Cloudflare.ApiShieldLabel.Source
        ) {
            self.createdAt = createdAt
            self.description = description
            self.lastUpdated = lastUpdated
            self.metadata = metadata
            self.name = name
            self.source = source
        }
    }
}

extension Cloudflare.ApiShieldLabel.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "managed": .managed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .managed: "managed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldLabel {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case managed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOldOperationSchemaValidationSettingsMultipleRequestEntry: Hashable, Sendable, JSON.Coded {
        public var mitigationAction: Cloudflare.ApiShieldOldOperationSchemaValidationSettingsMultipleRequestEntry.MitigationAction?

        public init(mitigationAction: Cloudflare.ApiShieldOldOperationSchemaValidationSettingsMultipleRequestEntry.MitigationAction? = nil) {
            self.mitigationAction = mitigationAction
        }
    }
}

extension Cloudflare.ApiShieldOldOperationSchemaValidationSettingsMultipleRequestEntry.MitigationAction {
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

extension Cloudflare.ApiShieldOldOperationSchemaValidationSettingsMultipleRequestEntry {
    public enum MitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case none
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOldOperationSchemaValidationSettings: Hashable, Sendable, JSON.Coded {
        public var mitigationAction: Cloudflare.ApiShieldOldOperationSchemaValidationSettings.MitigationAction?
        public var operationId: String?

        public init(mitigationAction: Cloudflare.ApiShieldOldOperationSchemaValidationSettings.MitigationAction? = nil, operationId: String? = nil) {
            self.mitigationAction = mitigationAction
            self.operationId = operationId
        }
    }
}

extension Cloudflare.ApiShieldOldOperationSchemaValidationSettings.MitigationAction {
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

extension Cloudflare.ApiShieldOldOperationSchemaValidationSettings {
    public enum MitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case none
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldBasicOperation: Hashable, Sendable, JSON.Coded {
        public var endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>
        public var host: Coder::Coder.Text<Domain::Domain>
        public var method: Cloudflare.ApiShieldBasicOperation.Method

        public init(endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>, host: Coder::Coder.Text<Domain::Domain>, method: Cloudflare.ApiShieldBasicOperation.Method) {
            self.endpoint = endpoint
            self.host = host
            self.method = method
        }
    }
}

extension Cloudflare.ApiShieldBasicOperation.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GET": .get
            case "POST": .post
            case "HEAD": .head
            case "OPTIONS": .options
            case "PUT": .put
            case "DELETE": .delete
            case "CONNECT": .connect
            case "PATCH": .patch
            case "TRACE": .trace
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .get: "GET"
        case .post: "POST"
        case .head: "HEAD"
        case .options: "OPTIONS"
        case .put: "PUT"
        case .delete: "DELETE"
        case .connect: "CONNECT"
        case .patch: "PATCH"
        case .trace: "TRACE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldBasicOperation {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case get
        case post
        case head
        case options
        case put
        case delete
        case connect
        case patch
        case trace
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldObjectWithOperationId: Hashable, Sendable, JSON.Coded {
        public var operationId: String

        public init(operationId: String) {
            self.operationId = operationId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOldZoneSchemaValidationSettings: Hashable, Sendable, JSON.Coded {
        public var validationDefaultMitigationAction: Cloudflare.ApiShieldOldZoneSchemaValidationSettings.ValidationDefaultMitigationAction?
        public var validationOverrideMitigationAction: String?

        public init(
            validationDefaultMitigationAction: Cloudflare.ApiShieldOldZoneSchemaValidationSettings.ValidationDefaultMitigationAction? = nil,
            validationOverrideMitigationAction: String? = nil
        ) {
            self.validationDefaultMitigationAction = validationDefaultMitigationAction
            self.validationOverrideMitigationAction = validationOverrideMitigationAction
        }
    }
}

extension Cloudflare.ApiShieldOldZoneSchemaValidationSettings.ValidationDefaultMitigationAction {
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

extension Cloudflare.ApiShieldOldZoneSchemaValidationSettings {
    public enum ValidationDefaultMitigationAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case log
        case block
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOldResponseUserSchemasHosts: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var hosts: [String]
        public var name: String
        public var schemaId: String

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, hosts: [String], name: String, schemaId: String) {
            self.createdAt = createdAt
            self.hosts = hosts
            self.name = name
            self.schemaId = schemaId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOldPublicSchema: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let kind: Cloudflare.ApiShieldOldPublicSchema.Kind
        public var name: String
        public var schemaId: String
        public var source: String?
        public var validationEnabled: Bool?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, name: String, schemaId: String, source: String? = nil, validationEnabled: Bool? = nil) {
            self.createdAt = createdAt
            self.name = name
            self.schemaId = schemaId
            self.source = source
            self.validationEnabled = validationEnabled
            self.kind = .openapiV3
        }

        private init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            kind: Cloudflare.ApiShieldOldPublicSchema.Kind,
            name: String,
            schemaId: String,
            source: String?,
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

extension Cloudflare.ApiShieldOldPublicSchema.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldOldPublicSchema {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case openapiV3 = "openapi_v3"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsAvailableRatePlan: Hashable, Sendable, JSON.Coded {
        public var canSubscribe: Bool?
        public var currency: String?
        public var externallyManaged: Bool?
        public var frequency: Cloudflare.BillSubsAvailableRatePlan.Frequency?
        public var id: String?
        public var isSubscribed: Bool?
        public var legacyId: String?
        public var name: String?
        public var price: Double?

        public init(
            canSubscribe: Bool? = nil,
            currency: String? = nil,
            externallyManaged: Bool? = nil,
            frequency: Cloudflare.BillSubsAvailableRatePlan.Frequency? = nil,
            id: String? = nil,
            isSubscribed: Bool? = nil,
            legacyId: String? = nil,
            name: String? = nil,
            price: Double? = nil
        ) {
            self.canSubscribe = canSubscribe
            self.currency = currency
            self.externallyManaged = externallyManaged
            self.frequency = frequency
            self.id = id
            self.isSubscribed = isSubscribed
            self.legacyId = legacyId
            self.name = name
            self.price = price
        }
    }
}

extension Cloudflare.BillSubsAvailableRatePlan.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "weekly": .weekly
            case "monthly": .monthly
            case "quarterly": .quarterly
            case "yearly": .yearly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .quarterly: "quarterly"
        case .yearly: "yearly"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillSubsAvailableRatePlan {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case quarterly
        case yearly
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil) {
            self.count = count
            self.page = page
            self.perPage = perPage
            self.totalCount = totalCount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BotManagementMetricRequests: Hashable, Sendable, JSON.Coded {
        public var metric: String
        public var requests: Int64

        public init(metric: String, requests: Int64) {
            self.metric = metric
            self.requests = requests
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginCloudRegionRequest: Hashable, Sendable, JSON.Coded {
        public var ip: String
        public var region: String
        public var vendor: Cloudflare.CacheSettingsOriginCloudRegionRequest.Vendor

        public init(ip: String, region: String, vendor: Cloudflare.CacheSettingsOriginCloudRegionRequest.Vendor) {
            self.ip = ip
            self.region = region
            self.vendor = vendor
        }
    }
}

extension Cloudflare.CacheSettingsOriginCloudRegionRequest.Vendor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "azure": .azure
            case "gcp": .gcp
            case "oci": .oci
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .azure: "azure"
        case .gcp: "gcp"
        case .oci: "oci"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CacheSettingsOriginCloudRegionRequest {
    public enum Vendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case oci
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsVariantsValue: Hashable, Sendable, JSON.Coded {
        public var avif: [String]?
        public var bmp: [String]?
        public var gif: [String]?
        public var jp2: [String]?
        public var jpeg: [String]?
        public var jpg: [String]?
        public var jpg2: [String]?
        public var png: [String]?
        public var tif: [String]?
        public var tiff: [String]?
        public var webp: [String]?

        public init(
            avif: [String]? = nil,
            bmp: [String]? = nil,
            gif: [String]? = nil,
            jp2: [String]? = nil,
            jpeg: [String]? = nil,
            jpg: [String]? = nil,
            jpg2: [String]? = nil,
            png: [String]? = nil,
            tif: [String]? = nil,
            tiff: [String]? = nil,
            webp: [String]? = nil
        ) {
            self.avif = avif
            self.bmp = bmp
            self.gif = gif
            self.jp2 = jp2
            self.jpeg = jpeg
            self.jpg = jpg
            self.jpg2 = jpg2
            self.png = png
            self.tif = tif
            self.tiff = tiff
            self.webp = webp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudConnectorRule: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabled: Bool?
        public var expression: String?
        public var id: String?
        public var parameters: Cloudflare.CloudConnectorRule.Parameters?
        public var provider: Cloudflare.CloudConnectorRule.Provider?

        public init(
            description: String? = nil,
            enabled: Bool? = nil,
            expression: String? = nil,
            id: String? = nil,
            parameters: Cloudflare.CloudConnectorRule.Parameters? = nil,
            provider: Cloudflare.CloudConnectorRule.Provider? = nil
        ) {
            self.description = description
            self.enabled = enabled
            self.expression = expression
            self.id = id
            self.parameters = parameters
            self.provider = provider
        }
    }
}

extension Cloudflare.CloudConnectorRule.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws_s3": .awsS3
            case "cloudflare_r2": .cloudflareR2
            case "gcp_storage": .gcpStorage
            case "azure_storage": .azureStorage
            case "oci_storage": .ociStorage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awsS3: "aws_s3"
        case .cloudflareR2: "cloudflare_r2"
        case .gcpStorage: "gcp_storage"
        case .azureStorage: "azure_storage"
        case .ociStorage: "oci_storage"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudConnectorRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Parameters: Hashable, Sendable, JSON.Coded {
        public var host: String?

        public init(host: String? = nil) {
            self.host = host
        }
    }
}

extension Cloudflare.CloudConnectorRule {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsS3
        case cloudflareR2
        case gcpStorage
        case azureStorage
        case ociStorage
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CachePurgeFlexPurgeByTags: Hashable, Sendable, JSON.Coded {
        public var tags: [String]?

        public init(tags: [String]? = nil) {
            self.tags = tags
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CachePurgeFlexPurgeByHostnames: Hashable, Sendable, JSON.Coded {
        public var hosts: [String]?

        public init(hosts: [String]? = nil) {
            self.hosts = hosts
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CachePurgeFlexPurgeByPrefixes: Hashable, Sendable, JSON.Coded {
        public var prefixes: [String]?

        public init(prefixes: [String]? = nil) {
            self.prefixes = prefixes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CachePurgeEverything: Hashable, Sendable, JSON.Coded {
        public var purgeEverything: Bool?

        public init(purgeEverything: Bool? = nil) {
            self.purgeEverything = purgeEverything
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CachePurgeSingleFile: Hashable, Sendable, JSON.Coded {
        public var files: [String]?

        public init(files: [String]? = nil) {
            self.files = files
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CachePurgeSingleFileWithUrlAndHeaders: Hashable, Sendable, JSON.Coded {
        public var files: [Cloudflare.CachePurgeSingleFileWithUrlAndHeaders.Files]?

        public init(files: [Cloudflare.CachePurgeSingleFileWithUrlAndHeaders.Files]? = nil) {
            self.files = files
        }
    }
}

extension Cloudflare.CachePurgeSingleFileWithUrlAndHeaders {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Files: Hashable, Sendable, JSON.Coded {
        public var headers: [String: String]?
        public var url: String?

        public init(headers: [String: String]? = nil, url: String? = nil) {
            self.headers = headers
            self.url = url
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginCloudRegionV2Request: Hashable, Sendable, JSON.Coded {
        public var originIp: String
        public var region: String
        public var vendor: Cloudflare.CacheSettingsOriginCloudRegionV2Request.Vendor

        public init(originIp: String, region: String, vendor: Cloudflare.CacheSettingsOriginCloudRegionV2Request.Vendor) {
            self.originIp = originIp
            self.region = region
            self.vendor = vendor
        }
    }
}

extension Cloudflare.CacheSettingsOriginCloudRegionV2Request.Vendor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "azure": .azure
            case "gcp": .gcp
            case "oci": .oci
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .azure: "azure"
        case .gcp: "gcp"
        case .oci: "oci"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CacheSettingsOriginCloudRegionV2Request {
    public enum Vendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case oci
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CacheSettingsOriginCloudRegionV2Entry: Hashable, Sendable, JSON.Coded {
        public var originIp: String
        public var region: String
        public var vendor: Cloudflare.CacheSettingsOriginCloudRegionV2Entry.Vendor
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(originIp: String, region: String, vendor: Cloudflare.CacheSettingsOriginCloudRegionV2Entry.Vendor, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.originIp = originIp
            self.region = region
            self.vendor = vendor
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.CacheSettingsOriginCloudRegionV2Entry.Vendor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "azure": .azure
            case "gcp": .gcp
            case "oci": .oci
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .azure: "azure"
        case .gcp: "gcp"
        case .oci: "oci"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CacheSettingsOriginCloudRegionV2Entry {
    public enum Vendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case azure
        case gcp
        case oci
        case other(String)
    }
}
