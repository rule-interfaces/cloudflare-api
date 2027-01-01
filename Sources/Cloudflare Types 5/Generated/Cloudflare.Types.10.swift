public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomCookieAttributes: Hashable, Sendable, JSON.Coded {
        public var samesite: Cloudflare.WaitingroomCookieAttributes.Samesite?
        public var secure: Cloudflare.WaitingroomCookieAttributes.Secure?

        public init(samesite: Cloudflare.WaitingroomCookieAttributes.Samesite? = nil, secure: Cloudflare.WaitingroomCookieAttributes.Secure? = nil) {
            self.samesite = samesite
            self.secure = secure
        }
    }
}

extension Cloudflare.WaitingroomCookieAttributes.Samesite {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "lax": .lax
            case "none": .none
            case "strict": .strict
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .lax: "lax"
        case .none: "none"
        case .strict: "strict"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WaitingroomCookieAttributes.Secure {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "always": .always
            case "never": .never
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .always: "always"
        case .never: "never"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WaitingroomCookieAttributes {
    public enum Samesite: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case lax
        case none
        case strict
        case other(String)
    }
}

extension Cloudflare.WaitingroomCookieAttributes {
    public enum Secure: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case always
        case never
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Web3ContentListEntry: Hashable, Sendable, JSON.Coded {
        public var content: String?
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: Cloudflare.Web3ContentListEntry.TypeValue?

        public init(
            content: String? = nil,
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: Cloudflare.Web3ContentListEntry.TypeValue? = nil
        ) {
            self.content = content
            self.createdOn = createdOn
            self.description = description
            self.id = id
            self.modifiedOn = modifiedOn
            self.type = type
        }
    }
}

extension Cloudflare.Web3ContentListEntry.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cid": .cid
            case "content_path": .contentPath
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .cid: "cid"
        case .contentPath: "content_path"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Web3ContentListEntry {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case cid
        case contentPath
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersRoute: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var pattern: String
        public var script: String?

        public init(id: String, pattern: String, script: String? = nil) {
            self.id = id
            self.pattern = pattern
            self.script = script
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var page: Int64?
        public var perPage: Int64?
        public var totalCount: Int64?
        public var totalPages: Int64?

        public init(count: Int64? = nil, page: Int64? = nil, perPage: Int64? = nil, totalCount: Int64? = nil, totalPages: Int64? = nil) {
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
    public struct TenantUnit: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdatedPrompts: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var enabled: Bool?
        public var portalAlias: String?
        public var portalDescription: String?
        public var portalEnabled: Bool?
        public var serverAlias: String?
        public var serverDescription: String?
        public var serverEnabled: Bool?

        public init(
            name: String,
            enabled: Bool? = nil,
            portalAlias: String? = nil,
            portalDescription: String? = nil,
            portalEnabled: Bool? = nil,
            serverAlias: String? = nil,
            serverDescription: String? = nil,
            serverEnabled: Bool? = nil
        ) {
            self.name = name
            self.enabled = enabled
            self.portalAlias = portalAlias
            self.portalDescription = portalDescription
            self.portalEnabled = portalEnabled
            self.serverAlias = serverAlias
            self.serverDescription = serverDescription
            self.serverEnabled = serverEnabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogs: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.AaaAuditLogs.Action?
        public var actor: Cloudflare.AaaAuditLogs.Actor?
        public var id: String?
        public var interface: String?
        public var metadata: JSON?
        @Named("newValue")
        public var newValue: String?
        @Named("oldValue")
        public var oldValue: String?
        public var owner: Cloudflare.AaaAuditLogs.Owner?
        public var resource: Cloudflare.Resource?
        public var when: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            action: Cloudflare.AaaAuditLogs.Action? = nil,
            actor: Cloudflare.AaaAuditLogs.Actor? = nil,
            id: String? = nil,
            interface: String? = nil,
            metadata: JSON? = nil,
            newValue: String? = nil,
            oldValue: String? = nil,
            owner: Cloudflare.AaaAuditLogs.Owner? = nil,
            resource: Cloudflare.Resource? = nil,
            when: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.action = action
            self.actor = actor
            self.id = id
            self.interface = interface
            self.metadata = metadata
            self.newValue = newValue
            self.oldValue = oldValue
            self.owner = owner
            self.resource = resource
            self.when = when
        }
    }
}

extension Cloudflare.AaaAuditLogs.Actor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "admin": .admin
            case "Cloudflare": .cloudflare
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .admin: "admin"
        case .cloudflare: "Cloudflare"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AaaAuditLogs.Actor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case admin
        case cloudflare
        case other(String)
    }
}

extension Cloudflare.AaaAuditLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Action: Hashable, Sendable, JSON.Coded {
        public var result: Bool?
        public var type: String?

        public init(result: Bool? = nil, type: String? = nil) {
            self.result = result
            self.type = type
        }
    }
}

extension Cloudflare.AaaAuditLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var id: String?
        public var ip: String?
        public var type: Cloudflare.AaaAuditLogs.Actor.TypeValue?

        public init(email: Coder::Coder.Text<Email::Email.Address>? = nil, id: String? = nil, ip: String? = nil, type: Cloudflare.AaaAuditLogs.Actor.TypeValue? = nil) {
            self.email = email
            self.id = id
            self.ip = ip
            self.type = type
        }
    }
}

extension Cloudflare.AaaAuditLogs {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaApiResponseCommon: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.AaaApiResponseCommon.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage]) {
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Cloudflare.AaaApiResponseCommon.Success) {
            self.errors = errors
            self.messages = messages
            self.success = success
        }
    }
}

extension Cloudflare.AaaApiResponseCommon.Success {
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

extension Cloudflare.AaaApiResponseCommon {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageAnalyticsApiError: Hashable, Sendable, JSON.Coded {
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
    public struct UsageAnalyticsApiMessage: Hashable, Sendable, JSON.Coded {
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
    public struct UsageAnalyticsBillingUsageDataPoint: Hashable, Sendable, JSON.Coded {
        @Named("argoAcceleratedBytes")
        public var argoAcceleratedBytes: Int64?
        @Named("imageResizingRequests")
        public var imageResizingRequests: Int64?
        @Named("loadBalancingQueries")
        public var loadBalancingQueries: Int64?
        @Named("mediaUniqueTransformations")
        public var mediaUniqueTransformations: Int64?
        @Named("rateLimitingRequestsAllowed")
        public var rateLimitingRequestsAllowed: Int64?
        @Named("spectrumBytesTransferred")
        public var spectrumBytesTransferred: Int64?
        @Named("streamMinutesViewed")
        public var streamMinutesViewed: Int64?
        public var ts: Int64?
        @Named("workersKVReads")
        public var workersKvReads: Int64?
        @Named("workersRequests")
        public var workersRequests: Int64?

        public init(
            argoAcceleratedBytes: Int64? = nil,
            imageResizingRequests: Int64? = nil,
            loadBalancingQueries: Int64? = nil,
            mediaUniqueTransformations: Int64? = nil,
            rateLimitingRequestsAllowed: Int64? = nil,
            spectrumBytesTransferred: Int64? = nil,
            streamMinutesViewed: Int64? = nil,
            ts: Int64? = nil,
            workersKvReads: Int64? = nil,
            workersRequests: Int64? = nil
        ) {
            self.argoAcceleratedBytes = argoAcceleratedBytes
            self.imageResizingRequests = imageResizingRequests
            self.loadBalancingQueries = loadBalancingQueries
            self.mediaUniqueTransformations = mediaUniqueTransformations
            self.rateLimitingRequestsAllowed = rateLimitingRequestsAllowed
            self.spectrumBytesTransferred = spectrumBytesTransferred
            self.streamMinutesViewed = streamMinutesViewed
            self.ts = ts
            self.workersKvReads = workersKvReads
            self.workersRequests = workersRequests
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct TlsCertificatesAndHostnamesCustomCsr2: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var keyType: Cloudflare.TlsCertificatesAndHostnamesCustomCsr2.KeyType
        public var accountTag: String?
        public var commonName: String?
        public var country: String?
        public var csr: String?
        public var description: String?
        public var locality: String?
        public var name: String?
        public var organization: String?
        public var organizationalUnit: String?
        public var sans: [String]?
        public var state: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            keyType: Cloudflare.TlsCertificatesAndHostnamesCustomCsr2.KeyType,
            accountTag: String? = nil,
            commonName: String? = nil,
            country: String? = nil,
            csr: String? = nil,
            description: String? = nil,
            locality: String? = nil,
            name: String? = nil,
            organization: String? = nil,
            organizationalUnit: String? = nil,
            sans: [String]? = nil,
            state: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.keyType = keyType
            self.accountTag = accountTag
            self.commonName = commonName
            self.country = country
            self.csr = csr
            self.description = description
            self.locality = locality
            self.name = name
            self.organization = organization
            self.organizationalUnit = organizationalUnit
            self.sans = sans
            self.state = state
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomCsr2.KeyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rsa2048": .rsa2048
            case "p256v1": .p256v1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa2048: "rsa2048"
        case .p256v1: "p256v1"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomCsr2 {
    public enum KeyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case p256v1
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesWorkspaceOneInputRequest: Hashable, Sendable, JSON.Coded {
        public var complianceStatus: Cloudflare.TeamsDevicesWorkspaceOneInputRequest.ComplianceStatus
        public var connectionId: String

        public init(complianceStatus: Cloudflare.TeamsDevicesWorkspaceOneInputRequest.ComplianceStatus, connectionId: String) {
            self.complianceStatus = complianceStatus
            self.connectionId = connectionId
        }
    }
}

extension Cloudflare.TeamsDevicesWorkspaceOneInputRequest.ComplianceStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "compliant": .compliant
            case "noncompliant": .noncompliant
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compliant: "compliant"
        case .noncompliant: "noncompliant"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TeamsDevicesWorkspaceOneInputRequest {
    public enum ComplianceStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compliant
        case noncompliant
        case unknown
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsDevicesZeroTrustAccountDeviceSettings: Hashable, Sendable, JSON.Coded {
        public var disableForTime: Int64?
        public var externalEmergencySignalEnabled: Bool?
        public var externalEmergencySignalFingerprint: String?
        public var externalEmergencySignalInterval: String?
        public var externalEmergencySignalUrl: String?
        public var gatewayProxyEnabled: Bool?
        public var gatewayUdpProxyEnabled: Bool?
        public var rootCertificateInstallationEnabled: Bool?
        public var useZtVirtualIp: Bool?

        public init(
            disableForTime: Int64? = nil,
            externalEmergencySignalEnabled: Bool? = nil,
            externalEmergencySignalFingerprint: String? = nil,
            externalEmergencySignalInterval: String? = nil,
            externalEmergencySignalUrl: String? = nil,
            gatewayProxyEnabled: Bool? = nil,
            gatewayUdpProxyEnabled: Bool? = nil,
            rootCertificateInstallationEnabled: Bool? = nil,
            useZtVirtualIp: Bool? = nil
        ) {
            self.disableForTime = disableForTime
            self.externalEmergencySignalEnabled = externalEmergencySignalEnabled
            self.externalEmergencySignalFingerprint = externalEmergencySignalFingerprint
            self.externalEmergencySignalInterval = externalEmergencySignalInterval
            self.externalEmergencySignalUrl = externalEmergencySignalUrl
            self.gatewayProxyEnabled = gatewayProxyEnabled
            self.gatewayUdpProxyEnabled = gatewayUdpProxyEnabled
            self.rootCertificateInstallationEnabled = rootCertificateInstallationEnabled
            self.useZtVirtualIp = useZtVirtualIp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct ZeroTrustGatewayApplicationsReviewStatusResponseContent: Hashable, Sendable, JSON.Coded {
        public var approvedApps: [Int64]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var inReviewApps: [Int64]?
        public var unapprovedApps: [Int64]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            approvedApps: [Int64]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            inReviewApps: [Int64]? = nil,
            unapprovedApps: [Int64]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.approvedApps = approvedApps
            self.createdAt = createdAt
            self.inReviewApps = inReviewApps
            self.unapprovedApps = unapprovedApps
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewaySettings: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var publicKey: String?
        public var seedId: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, publicKey: String? = nil, seedId: String? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.createdAt = createdAt
            self.publicKey = publicKey
            self.seedId = seedId
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayCertificates: Hashable, Sendable, JSON.Coded {
        public var bindingStatus: Cloudflare.ZeroTrustGatewayCertificates.BindingStatus?
        public var certificate: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fingerprint: String?
        public var id: String?
        public var inUse: Bool?
        public var issuerOrg: String?
        public var issuerRaw: String?
        public var keyType: Cloudflare.ZeroTrustGatewayCertificates.KeyType?
        public var region: String?
        public var type: Cloudflare.ZeroTrustGatewayCertificates.TypeValue?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            bindingStatus: Cloudflare.ZeroTrustGatewayCertificates.BindingStatus? = nil,
            certificate: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fingerprint: String? = nil,
            id: String? = nil,
            inUse: Bool? = nil,
            issuerOrg: String? = nil,
            issuerRaw: String? = nil,
            keyType: Cloudflare.ZeroTrustGatewayCertificates.KeyType? = nil,
            region: String? = nil,
            type: Cloudflare.ZeroTrustGatewayCertificates.TypeValue? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.bindingStatus = bindingStatus
            self.certificate = certificate
            self.createdAt = createdAt
            self.expiresOn = expiresOn
            self.fingerprint = fingerprint
            self.id = id
            self.inUse = inUse
            self.issuerOrg = issuerOrg
            self.issuerRaw = issuerRaw
            self.keyType = keyType
            self.region = region
            self.type = type
            self.updatedAt = updatedAt
            self.uploadedOn = uploadedOn
        }
    }
}

extension Cloudflare.ZeroTrustGatewayCertificates.BindingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending_deployment": .pendingDeployment
            case "available": .available
            case "pending_deletion": .pendingDeletion
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pendingDeployment: "pending_deployment"
        case .available: "available"
        case .pendingDeletion: "pending_deletion"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayCertificates.KeyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rsa": .rsa
            case "ecdsa": .ecdsa
            case "mldsa": .mldsa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rsa: "rsa"
        case .ecdsa: "ecdsa"
        case .mldsa: "mldsa"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayCertificates.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "gateway_managed": .gatewayManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .gatewayManaged: "gateway_managed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayCertificates {
    public enum BindingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pendingDeployment
        case available
        case pendingDeletion
        case inactive
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayCertificates {
    public enum KeyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa
        case ecdsa
        case mldsa
        case other(String)
    }
}

extension Cloudflare.ZeroTrustGatewayCertificates {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case gatewayManaged
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayNotificationSettings: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var includeContext: Bool?
        public var msg: String?
        public var supportUrl: String?

        public init(enabled: Bool? = nil, includeContext: Bool? = nil, msg: String? = nil, supportUrl: String? = nil) {
            self.enabled = enabled
            self.includeContext = includeContext
            self.msg = msg
            self.supportUrl = supportUrl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayDnsDestinationIpPair: Hashable, Sendable, JSON.Coded {
        public var backupIp: String
        public var id: String
        public var pairType: Cloudflare.ZeroTrustGatewayDnsDestinationIpPair.PairType
        public var primaryIp: String

        public init(backupIp: String, id: String, pairType: Cloudflare.ZeroTrustGatewayDnsDestinationIpPair.PairType, primaryIp: String) {
            self.backupIp = backupIp
            self.id = id
            self.pairType = pairType
            self.primaryIp = primaryIp
        }
    }
}

extension Cloudflare.ZeroTrustGatewayDnsDestinationIpPair.PairType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "shared": .shared
            case "dedicated": .dedicated
            case "byoip": .byoip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shared: "shared"
        case .dedicated: "dedicated"
        case .byoip: "byoip"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayDnsDestinationIpPair {
    public enum PairType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shared
        case dedicated
        case byoip
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayGatewayAccountEgressCidr: Hashable, Sendable, JSON.Coded {
        public var geolocation: Cloudflare.ZeroTrustGatewayGatewayAccountEgressCidr.Geolocation
        public var ipv4: String
        public var ipv4ColoName: String
        public var ipv6Cidr: String

        public init(geolocation: Cloudflare.ZeroTrustGatewayGatewayAccountEgressCidr.Geolocation, ipv4: String, ipv4ColoName: String, ipv6Cidr: String) {
            self.geolocation = geolocation
            self.ipv4 = ipv4
            self.ipv4ColoName = ipv4ColoName
            self.ipv6Cidr = ipv6Cidr
        }
    }
}

extension Cloudflare.ZeroTrustGatewayGatewayAccountEgressCidr {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Geolocation: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?

        public init(city: String? = nil, country: String? = nil) {
            self.city = city
            self.country = country
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayLists: Hashable, Sendable, JSON.Coded {
        public var count: Double?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var items: [Cloudflare.ZeroTrustGatewayLists.Items]?
        public var name: String?
        public var type: Cloudflare.ZeroTrustGatewayLists.TypeValue?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            count: Double? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            items: [Cloudflare.ZeroTrustGatewayLists.Items]? = nil,
            name: String? = nil,
            type: Cloudflare.ZeroTrustGatewayLists.TypeValue? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.count = count
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.items = items
            self.name = name
            self.type = type
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.ZeroTrustGatewayLists.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SERIAL": .serial
            case "URL": .url
            case "DOMAIN": .domain
            case "EMAIL": .email
            case "IP": .ip
            case "CATEGORY": .category
            case "LOCATION": .location
            case "DEVICE": .device
            case "AAGUID": .aaguid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .serial: "SERIAL"
        case .url: "URL"
        case .domain: "DOMAIN"
        case .email: "EMAIL"
        case .ip: "IP"
        case .category: "CATEGORY"
        case .location: "LOCATION"
        case .device: "DEVICE"
        case .aaguid: "AAGUID"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayLists {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Items: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var value: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, description: String? = nil, value: String? = nil) {
            self.createdAt = createdAt
            self.description = description
            self.value = value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayLists {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case serial
        case url
        case domain
        case email
        case ip
        case category
        case location
        case device
        case aaguid
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayIpv4Endpoint: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayOperation: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var data: JSON?
        public var id: String?
        public var operationType: String?
        public var processingError: String?
        public var result: String?
        public var status: Cloudflare.ZeroTrustGatewayOperation.Status?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            data: JSON? = nil,
            id: String? = nil,
            operationType: String? = nil,
            processingError: String? = nil,
            result: String? = nil,
            status: Cloudflare.ZeroTrustGatewayOperation.Status? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.data = data
            self.id = id
            self.operationType = operationType
            self.processingError = processingError
            self.result = result
            self.status = status
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.ZeroTrustGatewayOperation.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "active": .active
            case "failed": .failed
            case "complete": .complete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .active: "active"
        case .failed: "failed"
        case .complete: "complete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewayOperation {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case failed
        case complete
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayPacfile: Hashable, Sendable, JSON.Coded {
        public var contents: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: String?
        public var name: String?
        public var slug: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var url: String?

        public init(
            contents: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            id: String? = nil,
            name: String? = nil,
            slug: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            url: String? = nil
        ) {
            self.contents = contents
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.name = name
            self.slug = slug
            self.updatedAt = updatedAt
            self.url = url
        }
    }
}
