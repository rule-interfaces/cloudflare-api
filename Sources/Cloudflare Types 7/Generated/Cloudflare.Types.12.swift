public import Cloudflare_Namespace
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicIpsecTunnelAppliedPsk: Hashable, Sendable, JSON.Coded {
        public var ipsecId: String
        public var ipsecTunnelId: String
        public var psk: String
        public var pskMetadata: Cloudflare.MagicPskMetadata

        public init(ipsecId: String, ipsecTunnelId: String, psk: String, pskMetadata: Cloudflare.MagicPskMetadata) {
            self.ipsecId = ipsecId
            self.ipsecTunnelId = ipsecTunnelId
            self.psk = psk
            self.pskMetadata = pskMetadata
        }
    }
}

extension Cloudflare.MagicIpsecTunnelAppliedPsk: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "ipsecId": ipsecId as Any,
                "ipsecTunnelId": ipsecTunnelId as Any,
                "psk": "hidden",
                "pskMetadata": pskMetadata as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRedundancyGroupWithMembers: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var memberData: [Cloudflare.MagicRedundancyMemberData]?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            memberData: [Cloudflare.MagicRedundancyMemberData]? = nil
        ) {
            self.createdOn = createdOn
            self.description = description
            self.id = id
            self.modifiedOn = modifiedOn
            self.name = name
            self.memberData = memberData
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicRoute: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var nexthop: String
        public var prefix: String
        public var priority: Int64
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scope: Cloudflare.MagicScope?
        public var weight: Int64?

        public init(
            id: String,
            nexthop: String,
            prefix: String,
            priority: Int64,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scope: Cloudflare.MagicScope? = nil,
            weight: Int64? = nil
        ) {
            self.id = id
            self.nexthop = nexthop
            self.prefix = prefix
            self.priority = priority
            self.createdOn = createdOn
            self.description = description
            self.modifiedOn = modifiedOn
            self.scope = scope
            self.weight = weight
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicLanDhcpServer: Hashable, Sendable, JSON.Coded {
        public var dhcpOptions: [Cloudflare.MagicDhcpOption]?
        public var dhcpPoolEnd: String?
        public var dhcpPoolStart: String?
        public var dnsServer: String?
        public var dnsServers: [String]?
        public var reservations: [String: String]?

        public init(
            dhcpOptions: [Cloudflare.MagicDhcpOption]? = nil,
            dhcpPoolEnd: String? = nil,
            dhcpPoolStart: String? = nil,
            dnsServer: String? = nil,
            dnsServers: [String]? = nil,
            reservations: [String: String]? = nil
        ) {
            self.dhcpOptions = dhcpOptions
            self.dhcpPoolEnd = dhcpPoolEnd
            self.dhcpPoolStart = dhcpPoolStart
            self.dnsServer = dnsServer
            self.dnsServers = dnsServers
            self.reservations = reservations
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicWan: Hashable, Sendable, JSON.Coded {
        public var healthCheckRate: Cloudflare.MagicWan.HealthCheckRate?
        public var id: String?
        public var loadBalanceInnerFlows: Bool?
        public var name: String?
        public var physport: Int64?
        public var priority: Int64?
        public var provisionedDownloadKbps: Int64?
        public var provisionedUploadKbps: Int64?
        public var siteId: String?
        public var staticAddressing: Cloudflare.MagicWanStaticAddressing?
        public var vlanTag: Int64?

        public init(
            healthCheckRate: Cloudflare.MagicWan.HealthCheckRate? = nil,
            id: String? = nil,
            loadBalanceInnerFlows: Bool? = nil,
            name: String? = nil,
            physport: Int64? = nil,
            priority: Int64? = nil,
            provisionedDownloadKbps: Int64? = nil,
            provisionedUploadKbps: Int64? = nil,
            siteId: String? = nil,
            staticAddressing: Cloudflare.MagicWanStaticAddressing? = nil,
            vlanTag: Int64? = nil
        ) {
            self.healthCheckRate = healthCheckRate
            self.id = id
            self.loadBalanceInnerFlows = loadBalanceInnerFlows
            self.name = name
            self.physport = physport
            self.priority = priority
            self.provisionedDownloadKbps = provisionedDownloadKbps
            self.provisionedUploadKbps = provisionedUploadKbps
            self.siteId = siteId
            self.staticAddressing = staticAddressing
            self.vlanTag = vlanTag
        }
    }
}

extension Cloudflare.MagicWan.HealthCheckRate {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "mid": .mid
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .mid: "mid"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicWan {
    public enum HealthCheckRate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case mid
        case high
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicSite: Hashable, Sendable, JSON.Coded {
        public var connectorId: String?
        public var description: String?
        public var haMode: Bool?
        public var id: String?
        public var location: Cloudflare.MagicSiteLocation?
        public var name: String?
        public var secondaryConnectorId: String?

        public init(
            connectorId: String? = nil,
            description: String? = nil,
            haMode: Bool? = nil,
            id: String? = nil,
            location: Cloudflare.MagicSiteLocation? = nil,
            name: String? = nil,
            secondaryConnectorId: String? = nil
        ) {
            self.connectorId = connectorId
            self.description = description
            self.haMode = haMode
            self.id = id
            self.location = location
            self.name = name
            self.secondaryConnectorId = secondaryConnectorId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryRepository: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var readiness: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository.Readiness
        public var source: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository.Source
        public var importError: Cloudflare.ImportError?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            readiness: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository.Readiness,
            source: Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository.Source,
            importError: Cloudflare.ImportError? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.readiness = readiness
            self.source = source
            self.importError = importError
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository.Readiness {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "awaiting_source": .awaitingSource
            case "processing": .processing
            case "ready": .ready
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awaitingSource: "awaiting_source"
        case .processing: "processing"
        case .ready: "ready"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "upload": .upload
            case "worker": .worker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .upload: "upload"
        case .worker: "worker"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository {
    public enum Readiness: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awaitingSource
        case processing
        case ready
        case failed
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryRepository {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case upload
        case worker
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedDefenseVulnerabilityDiscoveryScan: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var initiatedBy: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan.InitiatedBy
        public var repositories: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository]
        public var status: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan.Status
        public var submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var message: String?
        public var phase: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan.Phase?
        public var startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var supersededBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var telemetryWindow: Cloudflare.ManagedDefenseVulnerabilityDiscoveryTelemetryWindow?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            initiatedBy: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan.InitiatedBy,
            repositories: [Cloudflare.ManagedDefenseVulnerabilityDiscoveryScanRepository],
            status: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan.Status,
            submittedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            completedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            message: String? = nil,
            phase: Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan.Phase? = nil,
            startedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            supersededBy: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            telemetryWindow: Cloudflare.ManagedDefenseVulnerabilityDiscoveryTelemetryWindow? = nil
        ) {
            self.id = id
            self.initiatedBy = initiatedBy
            self.repositories = repositories
            self.status = status
            self.submittedAt = submittedAt
            self.completedAt = completedAt
            self.message = message
            self.phase = phase
            self.startedAt = startedAt
            self.supersededBy = supersededBy
            self.telemetryWindow = telemetryWindow
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan.InitiatedBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "customer": .customer
            case "operator": .`operator`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .customer: "customer"
        case .`operator`: "operator"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan.Phase {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "provisioning": .provisioning
            case "indexing": .indexing
            case "analyzing": .analyzing
            case "reporting": .reporting
            case "finalizing": .finalizing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioning: "provisioning"
        case .indexing: "indexing"
        case .analyzing: "analyzing"
        case .reporting: "reporting"
        case .finalizing: "finalizing"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "requested": .requested
            case "accepted": .accepted
            case "running": .running
            case "completed": .completed
            case "failed": .failed
            case "rejected": .rejected
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requested: "requested"
        case .accepted: "accepted"
        case .running: "running"
        case .completed: "completed"
        case .failed: "failed"
        case .rejected: "rejected"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan {
    public enum InitiatedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case customer
        case `operator`
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan {
    public enum Phase: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case indexing
        case analyzing
        case reporting
        case finalizing
        case other(String)
    }
}

extension Cloudflare.ManagedDefenseVulnerabilityDiscoveryScan {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requested
        case accepted
        case running
        case completed
        case failed
        case rejected
        case cancelled
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamCreateMemberPolicy: Hashable, Sendable, JSON.Coded {
        public var access: Cloudflare.IamCreateMemberPolicy.Access
        public var id: String
        public var permissionGroups: [Cloudflare.IamMemberPermissionGroup]
        public var resourceGroups: [Cloudflare.IamMemberResourceGroup]

        public init(access: Cloudflare.IamCreateMemberPolicy.Access, id: String, permissionGroups: [Cloudflare.IamMemberPermissionGroup], resourceGroups: [Cloudflare.IamMemberResourceGroup]) {
            self.access = access
            self.id = id
            self.permissionGroups = permissionGroups
            self.resourceGroups = resourceGroups
        }
    }
}

extension Cloudflare.IamCreateMemberPolicy.Access {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "deny": .deny
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .deny: "deny"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamCreateMemberPolicy {
    public enum Access: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case deny
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamRole: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var name: String
        public var permissions: Cloudflare.IamRole.Permissions

        public init(description: String, id: String, name: String, permissions: Cloudflare.IamRole.Permissions) {
            self.description = description
            self.id = id
            self.name = name
            self.permissions = permissions
        }
    }
}

extension Cloudflare.IamRole {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var analytics: Cloudflare.IamGrants?
        public var billing: Cloudflare.IamGrants?
        public var cachePurge: Cloudflare.IamGrants?
        public var dns: Cloudflare.IamGrants?
        public var dnsRecords: Cloudflare.IamGrants?
        public var lb: Cloudflare.IamGrants?
        public var logs: Cloudflare.IamGrants?
        public var organization: Cloudflare.IamGrants?
        public var ssl: Cloudflare.IamGrants?
        public var waf: Cloudflare.IamGrants?
        public var zoneSettings: Cloudflare.IamGrants?
        public var zones: Cloudflare.IamGrants?

        public init(
            analytics: Cloudflare.IamGrants? = nil,
            billing: Cloudflare.IamGrants? = nil,
            cachePurge: Cloudflare.IamGrants? = nil,
            dns: Cloudflare.IamGrants? = nil,
            dnsRecords: Cloudflare.IamGrants? = nil,
            lb: Cloudflare.IamGrants? = nil,
            logs: Cloudflare.IamGrants? = nil,
            organization: Cloudflare.IamGrants? = nil,
            ssl: Cloudflare.IamGrants? = nil,
            waf: Cloudflare.IamGrants? = nil,
            zoneSettings: Cloudflare.IamGrants? = nil,
            zones: Cloudflare.IamGrants? = nil
        ) {
            self.analytics = analytics
            self.billing = billing
            self.cachePurge = cachePurge
            self.dns = dns
            self.dnsRecords = dnsRecords
            self.lb = lb
            self.logs = logs
            self.organization = organization
            self.ssl = ssl
            self.waf = waf
            self.zoneSettings = zoneSettings
            self.zones = zones
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityMnmMnmConfig: Hashable, Sendable, JSON.Coded {
        public var defaultSampling: Double
        public var name: String
        public var routerIps: [String]
        public var warpDevices: [Cloudflare.MagicVisibilityMnmMnmConfigWarpDevice]

        public init(defaultSampling: Double, name: String, routerIps: [String], warpDevices: [Cloudflare.MagicVisibilityMnmMnmConfigWarpDevice]) {
            self.defaultSampling = defaultSampling
            self.name = name
            self.routerIps = routerIps
            self.warpDevices = warpDevices
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamOauthClient: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var visibility: Cloudflare.IamOauthClient.Visibility
        public var allowedCorsOrigins: [String]?
        public var clientName: String?
        public var clientUri: String?
        public var grantTypes: [Cloudflare.IamOauthClient.GrantTypes]?
        public var logoUri: String?
        public var optionalScopes: [String]?
        public var policyUri: String?
        public var postLogoutRedirectUris: [String]?
        public var redirectUris: [String]?
        public var responseTypes: [Cloudflare.IamOauthClient.ResponseTypes]?
        public var scopes: [String]?
        public var tokenEndpointAuthMethod: Cloudflare.IamOauthClient.TokenEndpointAuthMethod?
        public var tosUri: String?
        public var clientUriVerification: Cloudflare.IamOauthClientUriVerification?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hasRotatedSecret: Bool?
        public var promotedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            clientId: String,
            visibility: Cloudflare.IamOauthClient.Visibility,
            allowedCorsOrigins: [String]? = nil,
            clientName: String? = nil,
            clientUri: String? = nil,
            grantTypes: [Cloudflare.IamOauthClient.GrantTypes]? = nil,
            logoUri: String? = nil,
            optionalScopes: [String]? = nil,
            policyUri: String? = nil,
            postLogoutRedirectUris: [String]? = nil,
            redirectUris: [String]? = nil,
            responseTypes: [Cloudflare.IamOauthClient.ResponseTypes]? = nil,
            scopes: [String]? = nil,
            tokenEndpointAuthMethod: Cloudflare.IamOauthClient.TokenEndpointAuthMethod? = nil,
            tosUri: String? = nil,
            clientUriVerification: Cloudflare.IamOauthClientUriVerification? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hasRotatedSecret: Bool? = nil,
            promotedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.clientId = clientId
            self.visibility = visibility
            self.allowedCorsOrigins = allowedCorsOrigins
            self.clientName = clientName
            self.clientUri = clientUri
            self.grantTypes = grantTypes
            self.logoUri = logoUri
            self.optionalScopes = optionalScopes
            self.policyUri = policyUri
            self.postLogoutRedirectUris = postLogoutRedirectUris
            self.redirectUris = redirectUris
            self.responseTypes = responseTypes
            self.scopes = scopes
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.tosUri = tosUri
            self.clientUriVerification = clientUriVerification
            self.createdAt = createdAt
            self.hasRotatedSecret = hasRotatedSecret
            self.promotedAt = promotedAt
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.IamOauthClient.GrantTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization_code": .authorizationCode
            case "refresh_token": .refreshToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationCode: "authorization_code"
        case .refreshToken: "refresh_token"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamOauthClient.ResponseTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "token": .token
            case "id_token": .idToken
            case "code": .code
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .token: "token"
        case .idToken: "id_token"
        case .code: "code"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamOauthClient.TokenEndpointAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "client_secret_basic": .clientSecretBasic
            case "client_secret_post": .clientSecretPost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .clientSecretBasic: "client_secret_basic"
        case .clientSecretPost: "client_secret_post"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamOauthClient.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamOauthClient {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case refreshToken
        case other(String)
    }
}

extension Cloudflare.IamOauthClient {
    public enum ResponseTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case token
        case idToken
        case code
        case other(String)
    }
}

extension Cloudflare.IamOauthClient {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}

extension Cloudflare.IamOauthClient {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IamOauthClientWithSecret: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var visibility: Cloudflare.IamOauthClientWithSecret.Visibility
        public var allowedCorsOrigins: [String]?
        public var clientName: String?
        public var clientUri: String?
        public var grantTypes: [Cloudflare.IamOauthClientWithSecret.GrantTypes]?
        public var logoUri: String?
        public var optionalScopes: [String]?
        public var policyUri: String?
        public var postLogoutRedirectUris: [String]?
        public var redirectUris: [String]?
        public var responseTypes: [Cloudflare.IamOauthClientWithSecret.ResponseTypes]?
        public var scopes: [String]?
        public var tokenEndpointAuthMethod: Cloudflare.IamOauthClientWithSecret.TokenEndpointAuthMethod?
        public var tosUri: String?
        public var clientUriVerification: Cloudflare.IamOauthClientUriVerification?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hasRotatedSecret: Bool?
        public var promotedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var clientSecret: String?

        public init(
            clientId: String,
            visibility: Cloudflare.IamOauthClientWithSecret.Visibility,
            allowedCorsOrigins: [String]? = nil,
            clientName: String? = nil,
            clientUri: String? = nil,
            grantTypes: [Cloudflare.IamOauthClientWithSecret.GrantTypes]? = nil,
            logoUri: String? = nil,
            optionalScopes: [String]? = nil,
            policyUri: String? = nil,
            postLogoutRedirectUris: [String]? = nil,
            redirectUris: [String]? = nil,
            responseTypes: [Cloudflare.IamOauthClientWithSecret.ResponseTypes]? = nil,
            scopes: [String]? = nil,
            tokenEndpointAuthMethod: Cloudflare.IamOauthClientWithSecret.TokenEndpointAuthMethod? = nil,
            tosUri: String? = nil,
            clientUriVerification: Cloudflare.IamOauthClientUriVerification? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hasRotatedSecret: Bool? = nil,
            promotedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            clientSecret: String? = nil
        ) {
            self.clientId = clientId
            self.visibility = visibility
            self.allowedCorsOrigins = allowedCorsOrigins
            self.clientName = clientName
            self.clientUri = clientUri
            self.grantTypes = grantTypes
            self.logoUri = logoUri
            self.optionalScopes = optionalScopes
            self.policyUri = policyUri
            self.postLogoutRedirectUris = postLogoutRedirectUris
            self.redirectUris = redirectUris
            self.responseTypes = responseTypes
            self.scopes = scopes
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.tosUri = tosUri
            self.clientUriVerification = clientUriVerification
            self.createdAt = createdAt
            self.hasRotatedSecret = hasRotatedSecret
            self.promotedAt = promotedAt
            self.updatedAt = updatedAt
            self.clientSecret = clientSecret
        }
    }
}

extension Cloudflare.IamOauthClientWithSecret.GrantTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization_code": .authorizationCode
            case "refresh_token": .refreshToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationCode: "authorization_code"
        case .refreshToken: "refresh_token"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamOauthClientWithSecret.ResponseTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "token": .token
            case "id_token": .idToken
            case "code": .code
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .token: "token"
        case .idToken: "id_token"
        case .code: "code"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamOauthClientWithSecret.TokenEndpointAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "client_secret_basic": .clientSecretBasic
            case "client_secret_post": .clientSecretPost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .clientSecretBasic: "client_secret_basic"
        case .clientSecretPost: "client_secret_post"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamOauthClientWithSecret.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "public": .`public`
            case "private": .`private`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`public`: "public"
        case .`private`: "private"
        case .other(let value): value
        }
    }
}

extension Cloudflare.IamOauthClientWithSecret {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case refreshToken
        case other(String)
    }
}

extension Cloudflare.IamOauthClientWithSecret {
    public enum ResponseTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case token
        case idToken
        case code
        case other(String)
    }
}

extension Cloudflare.IamOauthClientWithSecret {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}

extension Cloudflare.IamOauthClientWithSecret {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `public`
        case `private`
        case other(String)
    }
}

extension Cloudflare.IamOauthClientWithSecret: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "visibility": visibility as Any,
                "allowedCorsOrigins": allowedCorsOrigins as Any,
                "clientName": clientName as Any,
                "clientUri": clientUri as Any,
                "grantTypes": grantTypes as Any,
                "logoUri": logoUri as Any,
                "optionalScopes": optionalScopes as Any,
                "policyUri": policyUri as Any,
                "postLogoutRedirectUris": postLogoutRedirectUris as Any,
                "redirectUris": redirectUris as Any,
                "responseTypes": responseTypes as Any,
                "scopes": scopes as Any,
                "tokenEndpointAuthMethod": tokenEndpointAuthMethod as Any,
                "tosUri": tosUri as Any,
                "clientUriVerification": clientUriVerification as Any,
                "createdAt": createdAt as Any,
                "hasRotatedSecret": hasRotatedSecret as Any,
                "promotedAt": promotedAt as Any,
                "updatedAt": updatedAt as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: Int64?
        public var documentationUrl: String?
        public var errorChain: [Cloudflare.Error]?
        public var message: String?
        public var meta: JSON?
        public var source: Cloudflare.PayPerCrawlSource?

        public init(
            code: Int64? = nil,
            documentationUrl: String? = nil,
            errorChain: [Cloudflare.Error]? = nil,
            message: String? = nil,
            meta: JSON? = nil,
            source: Cloudflare.PayPerCrawlSource? = nil
        ) {
            self.code = code
            self.documentationUrl = documentationUrl
            self.errorChain = errorChain
            self.message = message
            self.meta = meta
            self.source = source
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicVisibilityPcapsPcapsResponseSimple: Hashable, Sendable, JSON.Coded {
        public var filterV1: Cloudflare.MagicVisibilityPcapsPcapsFilterV1?
        public var id: String?
        public var offsetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var status: Cloudflare.MagicVisibilityPcapsPcapsResponseSimple.Status?
        public var submitted: String?
        public var system: String?
        public var timeLimit: Int64?
        public var type: Cloudflare.MagicVisibilityPcapsPcapsResponseSimple.TypeValue?

        public init(
            filterV1: Cloudflare.MagicVisibilityPcapsPcapsFilterV1? = nil,
            id: String? = nil,
            offsetTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            status: Cloudflare.MagicVisibilityPcapsPcapsResponseSimple.Status? = nil,
            submitted: String? = nil,
            system: String? = nil,
            timeLimit: Int64? = nil,
            type: Cloudflare.MagicVisibilityPcapsPcapsResponseSimple.TypeValue? = nil
        ) {
            self.filterV1 = filterV1
            self.id = id
            self.offsetTime = offsetTime
            self.status = status
            self.submitted = submitted
            self.system = system
            self.timeLimit = timeLimit
            self.type = type
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsResponseSimple.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unknown": .unknown
            case "success": .success
            case "pending": .pending
            case "running": .running
            case "conversion_pending": .conversionPending
            case "conversion_running": .conversionRunning
            case "complete": .complete
            case "failed": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "unknown"
        case .success: "success"
        case .pending: "pending"
        case .running: "running"
        case .conversionPending: "conversion_pending"
        case .conversionRunning: "conversion_running"
        case .complete: "complete"
        case .failed: "failed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsResponseSimple.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "simple": .simple
            case "full": .full
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .simple: "simple"
        case .full: "full"
        case .other(let value): value
        }
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsResponseSimple {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case success
        case pending
        case running
        case conversionPending
        case conversionRunning
        case complete
        case failed
        case other(String)
    }
}

extension Cloudflare.MagicVisibilityPcapsPcapsResponseSimple {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case simple
        case full
        case other(String)
    }
}
