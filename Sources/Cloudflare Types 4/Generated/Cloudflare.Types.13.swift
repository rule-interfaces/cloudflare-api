public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumAnalyticsQuery: Hashable, Sendable, JSON.Coded {
        public var dimensions: [Cloudflare.SpectrumAnalyticsQuery.Dimensions]?
        public var filters: String?
        public var limit: Int64?
        public var metrics: [Cloudflare.SpectrumAnalyticsQuery.Metrics]?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var sort: [String]?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            dimensions: [Cloudflare.SpectrumAnalyticsQuery.Dimensions]? = nil,
            filters: String? = nil,
            limit: Int64? = nil,
            metrics: [Cloudflare.SpectrumAnalyticsQuery.Metrics]? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            sort: [String]? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.dimensions = dimensions
            self.filters = filters
            self.limit = limit
            self.metrics = metrics
            self.since = since
            self.sort = sort
            self.until = until
        }
    }
}

extension Cloudflare.SpectrumAnalyticsQuery.Dimensions {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "event": .event
            case "appID": .appId
            case "coloName": .coloName
            case "ipVersion": .ipVersion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .event: "event"
        case .appId: "appID"
        case .coloName: "coloName"
        case .ipVersion: "ipVersion"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpectrumAnalyticsQuery.Metrics {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "count": .count
            case "bytesIngress": .bytesIngress
            case "bytesEgress": .bytesEgress
            case "durationAvg": .durationAvg
            case "durationMedian": .durationMedian
            case "duration90th": .duration90th
            case "duration99th": .duration99th
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .count: "count"
        case .bytesIngress: "bytesIngress"
        case .bytesEgress: "bytesEgress"
        case .durationAvg: "durationAvg"
        case .durationMedian: "durationMedian"
        case .duration90th: "duration90th"
        case .duration99th: "duration99th"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpectrumAnalyticsQuery {
    public enum Dimensions: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case event
        case appId
        case coloName
        case ipVersion
        case other(String)
    }
}

extension Cloudflare.SpectrumAnalyticsQuery {
    public enum Metrics: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case count
        case bytesIngress
        case bytesEgress
        case durationAvg
        case durationMedian
        case duration90th
        case duration99th
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumConfigAppProtocol: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var name: String
        public var ports: [Int64]
        public var transport: String

        public init(description: String, name: String, ports: [Int64], transport: String) {
            self.description = description
            self.name = name
            self.ports = ports
            self.transport = transport
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingSetTagsRequestZoneLevelBase: Hashable, Sendable, JSON.Coded {
        public var resourceId: String
        public var resourceType: Cloudflare.ResourceTaggingSetTagsRequestZoneLevelBase.ResourceType
        public var tags: [String: String]?

        public init(resourceId: String, resourceType: Cloudflare.ResourceTaggingSetTagsRequestZoneLevelBase.ResourceType, tags: [String: String]? = nil) {
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.tags = tags
        }
    }
}

extension Cloudflare.ResourceTaggingSetTagsRequestZoneLevelBase.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api_gateway_operation": .apiGatewayOperation
            case "custom_certificate": .customCertificate
            case "custom_hostname": .customHostname
            case "dns_record": .dnsRecord
            case "healthcheck": .healthcheck
            case "load_balancer": .loadBalancer
            case "managed_client_certificate": .managedClientCertificate
            case "worker_route": .workerRoute
            case "zone": .zone
            case "zone_ruleset": .zoneRuleset
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiGatewayOperation: "api_gateway_operation"
        case .customCertificate: "custom_certificate"
        case .customHostname: "custom_hostname"
        case .dnsRecord: "dns_record"
        case .healthcheck: "healthcheck"
        case .loadBalancer: "load_balancer"
        case .managedClientCertificate: "managed_client_certificate"
        case .workerRoute: "worker_route"
        case .zone: "zone"
        case .zoneRuleset: "zone_ruleset"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ResourceTaggingSetTagsRequestZoneLevelBase {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiGatewayOperation
        case customCertificate
        case customHostname
        case dnsRecord
        case healthcheck
        case loadBalancer
        case managedClientCertificate
        case workerRoute
        case zone
        case zoneRuleset
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceTaggingSetTagsRequestZoneLevelAccessApplicationPolicy: Hashable, Sendable, JSON.Coded {
        public var accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var resourceId: String
        public let resourceType: Cloudflare.ResourceTaggingSetTagsRequestZoneLevelAccessApplicationPolicy.ResourceType
        public var tags: [String: String]?

        public init(accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, resourceId: String, tags: [String: String]? = nil) {
            self.accessApplicationId = accessApplicationId
            self.resourceId = resourceId
            self.tags = tags
            self.resourceType = .accessApplicationPolicy
        }

        private init(
            accessApplicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            resourceId: String,
            resourceType: Cloudflare.ResourceTaggingSetTagsRequestZoneLevelAccessApplicationPolicy.ResourceType,
            tags: [String: String]?
        ) {
            self.accessApplicationId = accessApplicationId
            self.resourceId = resourceId
            self.resourceType = resourceType
            self.tags = tags
        }
    }
}

extension Cloudflare.ResourceTaggingSetTagsRequestZoneLevelAccessApplicationPolicy.ResourceType {
    public var description: String { rawValue }
}

extension Cloudflare.ResourceTaggingSetTagsRequestZoneLevelAccessApplicationPolicy {
    public enum ResourceType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessApplicationPolicy = "access_application_policy"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source3: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var nameByIdp: [Cloudflare.Source3.NameByIdp]?

        public init(name: String? = nil, nameByIdp: [Cloudflare.Source3.NameByIdp]? = nil) {
            self.name = name
            self.nameByIdp = nameByIdp
        }
    }
}

extension Cloudflare.Source3 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NameByIdp: Hashable, Sendable, JSON.Coded {
        public var idpId: String?
        public var sourceName: String?

        public init(idpId: String? = nil, sourceName: String? = nil) {
            self.idpId = idpId
            self.sourceName = sourceName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source2: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var nameByIdp: [String: String]?

        public init(name: String? = nil, nameByIdp: [String: String]? = nil) {
            self.name = name
            self.nameByIdp = nameByIdp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshTokenOptions: Hashable, Sendable, JSON.Coded {
        public var lifetime: String?

        public init(lifetime: String? = nil) {
            self.lifetime = lifetime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScimConfig: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var identityUpdateBehavior: Cloudflare.ScimConfig.IdentityUpdateBehavior?
        public var scimBaseUrl: String?
        public var seatDeprovision: Bool?
        public var secret: String?
        public var userDeprovision: Bool?

        public init(
            enabled: Bool? = nil,
            identityUpdateBehavior: Cloudflare.ScimConfig.IdentityUpdateBehavior? = nil,
            scimBaseUrl: String? = nil,
            seatDeprovision: Bool? = nil,
            secret: String? = nil,
            userDeprovision: Bool? = nil
        ) {
            self.enabled = enabled
            self.identityUpdateBehavior = identityUpdateBehavior
            self.scimBaseUrl = scimBaseUrl
            self.seatDeprovision = seatDeprovision
            self.secret = secret
            self.userDeprovision = userDeprovision
        }
    }
}

extension Cloudflare.ScimConfig.IdentityUpdateBehavior {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automatic": .automatic
            case "reauth": .reauth
            case "no_action": .noAction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automatic: "automatic"
        case .reauth: "reauth"
        case .noAction: "no_action"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ScimConfig {
    public enum IdentityUpdateBehavior: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automatic
        case reauth
        case noAction
        case other(String)
    }
}

extension Cloudflare.ScimConfig: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "enabled": enabled as Any,
                "identityUpdateBehavior": identityUpdateBehavior as Any,
                "scimBaseUrl": scimBaseUrl as Any,
                "seatDeprovision": seatDeprovision as Any,
                "secret": secret.map { _ in "hidden" } as Any,
                "userDeprovision": userDeprovision as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesTlsConfigResponse: Hashable, Sendable, JSON.Coded {
        public var tlsSockaddr: String
        public var sha256: String?

        public init(tlsSockaddr: String, sha256: String? = nil) {
            self.tlsSockaddr = tlsSockaddr
            self.sha256 = sha256
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesTargetDexTest: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesExcludeSplitTunnelWithAddress: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var description: String?

        public init(address: String, description: String? = nil) {
            self.address = address
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesExcludeSplitTunnelWithHost: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var description: String?

        public init(host: String, description: String? = nil) {
            self.host = host
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesIncludeSplitTunnelWithAddress: Hashable, Sendable, JSON.Coded {
        public var address: String
        public var description: String?

        public init(address: String, description: String? = nil) {
            self.address = address
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesIncludeSplitTunnelWithHost: Hashable, Sendable, JSON.Coded {
        public var host: String
        public var description: String?

        public init(host: String, description: String? = nil) {
            self.host = host
            self.description = description
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesWorkspaceOneConfigResponse: Hashable, Sendable, JSON.Coded {
        public var apiUrl: String
        public var authUrl: String
        public var clientId: String

        public init(apiUrl: String, authUrl: String, clientId: String) {
            self.apiUrl = apiUrl
            self.authUrl = authUrl
            self.clientId = clientId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesAccount: Hashable, Sendable, JSON.Coded {
        public var accountType: String?
        public var id: String?
        public var name: String?

        public init(accountType: String? = nil, id: String? = nil, name: String? = nil) {
            self.accountType = accountType
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source4: Hashable, Sendable, JSON.Coded {
        public var pointer: String

        public init(pointer: String) {
            self.pointer = pointer
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StartAt: Hashable, Sendable, JSON.Coded {
        public var type: Cloudflare.StartAt.TypeValue

        public init(type: Cloudflare.StartAt.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare.StartAt.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "earliest": .earliest
            case "latest": .latest
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .earliest: "earliest"
        case .latest: "latest"
        case .other(let value): value
        }
    }
}

extension Cloudflare.StartAt {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case earliest
        case latest
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resource2: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var product: String?
        public var request: JSON?
        public var response: JSON?
        public var scope: JSON?
        public var type: String?

        public init(id: String? = nil, product: String? = nil, request: JSON? = nil, response: JSON? = nil, scope: JSON? = nil, type: String? = nil) {
            self.id = id
            self.product = product
            self.request = request
            self.response = response
            self.scope = scope
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamInput: Hashable, Sendable, JSON.Coded {
        public var height: Int64?
        public var width: Int64?

        public init(height: Int64? = nil, width: Int64? = nil) {
            self.height = height
            self.width = width
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamPlayback: Hashable, Sendable, JSON.Coded {
        public var dash: String?
        public var hls: String?

        public init(dash: String? = nil, hls: String? = nil) {
            self.dash = dash
            self.hls = hls
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamMediaStatus: Hashable, Sendable, JSON.Coded {
        @Named("errorReasonCode")
        public var errorReasonCode: String?
        @Named("errorReasonText")
        public var errorReasonText: String?
        @Named("pctComplete")
        public var pctComplete: String?
        public var state: Cloudflare.StreamMediaStatus.State?

        public init(errorReasonCode: String? = nil, errorReasonText: String? = nil, pctComplete: String? = nil, state: Cloudflare.StreamMediaStatus.State? = nil) {
            self.errorReasonCode = errorReasonCode
            self.errorReasonText = errorReasonText
            self.pctComplete = pctComplete
            self.state = state
        }
    }
}

extension Cloudflare.StreamMediaStatus.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pendingupload": .pendingupload
            case "downloading": .downloading
            case "queued": .queued
            case "inprogress": .inprogress
            case "ready": .ready
            case "error": .error
            case "live-inprogress": .liveInprogress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingupload: "pendingupload"
        case .downloading: "downloading"
        case .queued: "queued"
        case .inprogress: "inprogress"
        case .ready: "ready"
        case .error: "error"
        case .liveInprogress: "live-inprogress"
        case .other(let value): value
        }
    }
}

extension Cloudflare.StreamMediaStatus {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingupload
        case downloading
        case queued
        case inprogress
        case ready
        case error
        case liveInprogress
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamLiveInputPlayback: Hashable, Sendable, JSON.Coded {
        public var dash: String
        public var hls: String

        public init(dash: String, hls: String) {
            self.dash = dash
            self.hls = hls
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamInputRtmps: Hashable, Sendable, JSON.Coded {
        @Named("streamKey")
        public var streamKey: String?
        public var url: String?

        public init(streamKey: String? = nil, url: String? = nil) {
            self.streamKey = streamKey
            self.url = url
        }
    }
}

extension Cloudflare.StreamInputRtmps: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "streamKey": streamKey.map { _ in "hidden" } as Any,
                "url": url.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamPlaybackRtmps: Hashable, Sendable, JSON.Coded {
        @Named("streamKey")
        public var streamKey: String?
        public var url: String?

        public init(streamKey: String? = nil, url: String? = nil) {
            self.streamKey = streamKey
            self.url = url
        }
    }
}

extension Cloudflare.StreamPlaybackRtmps: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "streamKey": streamKey.map { _ in "hidden" } as Any,
                "url": url.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamInputSrt: Hashable, Sendable, JSON.Coded {
        public var passphrase: String?
        @Named("streamId")
        public var streamId: String?
        public var url: String?

        public init(passphrase: String? = nil, streamId: String? = nil, url: String? = nil) {
            self.passphrase = passphrase
            self.streamId = streamId
            self.url = url
        }
    }
}

extension Cloudflare.StreamInputSrt: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "passphrase": passphrase.map { _ in "hidden" } as Any,
                "streamId": streamId as Any,
                "url": url.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamPlaybackSrt: Hashable, Sendable, JSON.Coded {
        public var passphrase: String?
        @Named("streamId")
        public var streamId: String?
        public var url: String?

        public init(passphrase: String? = nil, streamId: String? = nil, url: String? = nil) {
            self.passphrase = passphrase
            self.streamId = streamId
            self.url = url
        }
    }
}

extension Cloudflare.StreamPlaybackSrt: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "passphrase": passphrase.map { _ in "hidden" } as Any,
                "streamId": streamId as Any,
                "url": url.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamInputWebrtc: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}

extension Cloudflare.StreamInputWebrtc: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "url": url.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StreamPlaybackWebrtc: Hashable, Sendable, JSON.Coded {
        public var url: String?

        public init(url: String? = nil) {
            self.url = url
        }
    }
}

extension Cloudflare.StreamPlaybackWebrtc: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "url": url.map { _ in "hidden" } as Any
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings2: Hashable, Sendable, JSON.Coded {
        public var batchSize: Int64?
        public var maxConcurrency: Int64?
        public var maxRetries: Int64?
        public var maxWaitTimeMs: Int64?
        public var retryDelay: Int64?

        public init(batchSize: Int64? = nil, maxConcurrency: Int64? = nil, maxRetries: Int64? = nil, maxWaitTimeMs: Int64? = nil, retryDelay: Int64? = nil) {
            self.batchSize = batchSize
            self.maxConcurrency = maxConcurrency
            self.maxRetries = maxRetries
            self.maxWaitTimeMs = maxWaitTimeMs
            self.retryDelay = retryDelay
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        public var batchSize: Int64?
        public var maxRetries: Int64?
        public var retryDelay: Int64?
        public var visibilityTimeoutMs: Int64?

        public init(batchSize: Int64? = nil, maxRetries: Int64? = nil, retryDelay: Int64? = nil, visibilityTimeoutMs: Int64? = nil) {
            self.batchSize = batchSize
            self.maxRetries = maxRetries
            self.retryDelay = retryDelay
            self.visibilityTimeoutMs = visibilityTimeoutMs
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxPricingRegistration: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var renewalCost: String
        public var registrationCost: String

        public init(currency: String, renewalCost: String, registrationCost: String) {
            self.currency = currency
            self.renewalCost = renewalCost
            self.registrationCost = registrationCost
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarSandboxRegistrationContactAddress: Hashable, Sendable, JSON.Coded {
        public var city: String
        public var countryCode: String
        public var postalCode: String
        public var state: String
        public var street: String

        public init(city: String, countryCode: String, postalCode: String, state: String, street: String) {
            self.city = city
            self.countryCode = countryCode
            self.postalCode = postalCode
            self.state = state
            self.street = street
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarPricingRegistration: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var renewalCost: String
        public var registrationCost: String

        public init(currency: String, renewalCost: String, registrationCost: String) {
            self.currency = currency
            self.renewalCost = renewalCost
            self.registrationCost = registrationCost
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarPricingTransfer: Hashable, Sendable, JSON.Coded {
        public var currency: String
        public var renewalCost: String
        public var transferCost: String

        public init(currency: String, renewalCost: String, transferCost: String) {
            self.currency = currency
            self.renewalCost = renewalCost
            self.transferCost = transferCost
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Reasons: Hashable, Sendable, JSON.Coded {
        public var code: Cloudflare.Reasons.Code

        public init(code: Cloudflare.Reasons.Code) {
            self.code = code
        }
    }
}

extension Cloudflare.Reasons.Code {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "extension_not_supported_via_api": .extensionNotSupportedViaApi
            case "extension_not_supported": .extensionNotSupported
            case "domain_premium": .domainPremium
            case "extension_disallows_transfer": .extensionDisallowsTransfer
            case "domain_not_exists": .domainNotExists
            case "domain_on_cloudflare": .domainOnCloudflare
            case "domain_locked": .domainLocked
            case "registry_status": .registryStatus
            case "domain_outside_transfer_window": .domainOutsideTransferWindow
            case "domain_max_term": .domainMaxTerm
            case "invalid_auth_code": .invalidAuthCode
            case "invalid_auth_code_format": .invalidAuthCodeFormat
            case "dnssec_enabled": .dnssecEnabled
            case "zone_not_found": .zoneNotFound
            case "zone_status_invalid": .zoneStatusInvalid
            case "invalid_zone_plan": .invalidZonePlan
            case "domain_unsupported": .domainUnsupported
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .extensionNotSupportedViaApi: "extension_not_supported_via_api"
        case .extensionNotSupported: "extension_not_supported"
        case .domainPremium: "domain_premium"
        case .extensionDisallowsTransfer: "extension_disallows_transfer"
        case .domainNotExists: "domain_not_exists"
        case .domainOnCloudflare: "domain_on_cloudflare"
        case .domainLocked: "domain_locked"
        case .registryStatus: "registry_status"
        case .domainOutsideTransferWindow: "domain_outside_transfer_window"
        case .domainMaxTerm: "domain_max_term"
        case .invalidAuthCode: "invalid_auth_code"
        case .invalidAuthCodeFormat: "invalid_auth_code_format"
        case .dnssecEnabled: "dnssec_enabled"
        case .zoneNotFound: "zone_not_found"
        case .zoneStatusInvalid: "zone_status_invalid"
        case .invalidZonePlan: "invalid_zone_plan"
        case .domainUnsupported: "domain_unsupported"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Reasons {
    public enum Code: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case extensionNotSupportedViaApi
        case extensionNotSupported
        case domainPremium
        case extensionDisallowsTransfer
        case domainNotExists
        case domainOnCloudflare
        case domainLocked
        case registryStatus
        case domainOutsideTransferWindow
        case domainMaxTerm
        case invalidAuthCode
        case invalidAuthCodeFormat
        case dnssecEnabled
        case zoneNotFound
        case zoneStatusInvalid
        case invalidZonePlan
        case domainUnsupported
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RegistrarRegistrationContactAddress: Hashable, Sendable, JSON.Coded {
        public var city: String
        public var countryCode: String
        public var postalCode: String
        public var state: String
        public var street: String

        public init(city: String, countryCode: String, postalCode: String, state: String, street: String) {
            self.city = city
            self.countryCode = countryCode
            self.postalCode = postalCode
            self.state = state
            self.street = street
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsCustomCacheKeyCookie: Hashable, Sendable, JSON.Coded {
        public var checkPresence: [String]?
        public var include: [String]?

        public init(checkPresence: [String]? = nil, include: [String]? = nil) {
            self.checkPresence = checkPresence
            self.include = include
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsCustomCacheKeyHeader: Hashable, Sendable, JSON.Coded {
        public var checkPresence: [String]?
        public var contains: [String: [String]]?
        public var excludeOrigin: Bool?
        public var include: [String]?

        public init(checkPresence: [String]? = nil, contains: [String: [String]]? = nil, excludeOrigin: Bool? = nil, include: [String]? = nil) {
            self.checkPresence = checkPresence
            self.contains = contains
            self.excludeOrigin = excludeOrigin
            self.include = include
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsCustomCacheKeyHost: Hashable, Sendable, JSON.Coded {
        public var resolved: Bool?

        public init(resolved: Bool? = nil) {
            self.resolved = resolved
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsCustomCacheKeyQueryString: Hashable, Sendable, JSON.Coded {
        public var exclude: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyQueryString.Exclude?
        public var include: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyQueryString.Include?

        public init(exclude: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyQueryString.Exclude? = nil, include: Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyQueryString.Include? = nil) {
            self.exclude = exclude
            self.include = include
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyQueryString {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exclude: Hashable, Sendable, JSON.Coded {
        public var all: Bool?
        public var list: [String]?

        public init(all: Bool? = nil, list: [String]? = nil) {
            self.all = all
            self.list = list
        }
    }
}

extension Cloudflare.RulesetsSetCacheSettingsCustomCacheKeyQueryString {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Include: Hashable, Sendable, JSON.Coded {
        public var all: Bool?
        public var list: [String]?

        public init(all: Bool? = nil, list: [String]? = nil) {
            self.all = all
            self.list = list
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RulesetsSetCacheSettingsCustomCacheKeyUser: Hashable, Sendable, JSON.Coded {
        public var deviceType: Bool?
        public var geo: Bool?
        public var lang: Bool?

        public init(deviceType: Bool? = nil, geo: Bool? = nil, lang: Bool? = nil) {
            self.deviceType = deviceType
            self.geo = geo
            self.lang = lang
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecretsStoreUsageQuotaObject: Hashable, Sendable, JSON.Coded {
        public var quota: Double
        public var usage: Double

        public init(quota: Double, usage: Double) {
            self.quota = quota
            self.usage = usage
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct ResourceSharingShareRecipientResourceObject: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var resourceId: String
        public var resourceVersion: Int64?
        public var terminal: Bool?

        public init(error: String, resourceId: String, resourceVersion: Int64? = nil, terminal: Bool? = nil) {
            self.error = error
            self.resourceId = resourceId
            self.resourceVersion = resourceVersion
            self.terminal = terminal
        }
    }
}
