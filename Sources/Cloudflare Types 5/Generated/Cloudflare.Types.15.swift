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
    public struct ZonesAutomaticPlatformOptimization: Hashable, Sendable, JSON.Coded {
        public var cacheByDeviceType: Bool
        public var cf: Bool
        public var enabled: Bool
        public var hostnames: [Coder::Coder.Text<Domain::Domain>]
        public var wordpress: Bool
        public var wpPlugin: Bool

        public init(cacheByDeviceType: Bool, cf: Bool, enabled: Bool, hostnames: [Coder::Coder.Text<Domain::Domain>], wordpress: Bool, wpPlugin: Bool) {
            self.cacheByDeviceType = cacheByDeviceType
            self.cf = cf
            self.enabled = enabled
            self.hostnames = hostnames
            self.wordpress = wordpress
            self.wpPlugin = wpPlugin
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesSecurityHeaderValue: Hashable, Sendable, JSON.Coded {
        public var strictTransportSecurity: Cloudflare.ZonesSecurityHeaderValue.StrictTransportSecurity?

        public init(strictTransportSecurity: Cloudflare.ZonesSecurityHeaderValue.StrictTransportSecurity? = nil) {
            self.strictTransportSecurity = strictTransportSecurity
        }
    }
}

extension Cloudflare.ZonesSecurityHeaderValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StrictTransportSecurity: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var includeSubdomains: Bool?
        public var maxAge: Int64?
        public var nosniff: Bool?
        public var preload: Bool?

        public init(enabled: Bool? = nil, includeSubdomains: Bool? = nil, maxAge: Int64? = nil, nosniff: Bool? = nil, preload: Bool? = nil) {
            self.enabled = enabled
            self.includeSubdomains = includeSubdomains
            self.maxAge = maxAge
            self.nosniff = nosniff
            self.preload = preload
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificatePackOrder: Hashable, Sendable, JSON.Coded {
        public var hosts: [String]
        public var id: String
        public var status: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder.Status
        public var type: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder.TypeValue
        public var certificateAuthority: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder.CertificateAuthority?
        public var validationMethod: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder.ValidationMethod?
        public var validityDays: Int64?

        public init(
            hosts: [String],
            id: String,
            status: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder.Status,
            type: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder.TypeValue,
            certificateAuthority: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder.CertificateAuthority? = nil,
            validationMethod: Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder.ValidationMethod? = nil,
            validityDays: Int64? = nil
        ) {
            self.hosts = hosts
            self.id = id
            self.status = status
            self.type = type
            self.certificateAuthority = certificateAuthority
            self.validationMethod = validationMethod
            self.validityDays = validityDays
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder.CertificateAuthority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "google": .google
            case "lets_encrypt": .letsEncrypt
            case "ssl_com": .sslCom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .google: "google"
        case .letsEncrypt: "lets_encrypt"
        case .sslCom: "ssl_com"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_validation": .pendingValidation
            case "deleted": .deleted
            case "pending_issuance": .pendingIssuance
            case "pending_deployment": .pendingDeployment
            case "pending_deletion": .pendingDeletion
            case "pending_expiration": .pendingExpiration
            case "expired": .expired
            case "active": .active
            case "initializing_timed_out": .initializingTimedOut
            case "validation_timed_out": .validationTimedOut
            case "issuance_timed_out": .issuanceTimedOut
            case "deployment_timed_out": .deploymentTimedOut
            case "deletion_timed_out": .deletionTimedOut
            case "pending_cleanup": .pendingCleanup
            case "staging_deployment": .stagingDeployment
            case "staging_active": .stagingActive
            case "deactivating": .deactivating
            case "inactive": .inactive
            case "backup_issued": .backupIssued
            case "holding_deployment": .holdingDeployment
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingValidation: "pending_validation"
        case .deleted: "deleted"
        case .pendingIssuance: "pending_issuance"
        case .pendingDeployment: "pending_deployment"
        case .pendingDeletion: "pending_deletion"
        case .pendingExpiration: "pending_expiration"
        case .expired: "expired"
        case .active: "active"
        case .initializingTimedOut: "initializing_timed_out"
        case .validationTimedOut: "validation_timed_out"
        case .issuanceTimedOut: "issuance_timed_out"
        case .deploymentTimedOut: "deployment_timed_out"
        case .deletionTimedOut: "deletion_timed_out"
        case .pendingCleanup: "pending_cleanup"
        case .stagingDeployment: "staging_deployment"
        case .stagingActive: "staging_active"
        case .deactivating: "deactivating"
        case .inactive: "inactive"
        case .backupIssued: "backup_issued"
        case .holdingDeployment: "holding_deployment"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mh_custom": .mhCustom
            case "managed_hostname": .managedHostname
            case "sni_custom": .sniCustom
            case "universal": .universal
            case "advanced": .advanced
            case "total_tls": .totalTls
            case "keyless": .keyless
            case "legacy_custom": .legacyCustom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mhCustom: "mh_custom"
        case .managedHostname: "managed_hostname"
        case .sniCustom: "sni_custom"
        case .universal: "universal"
        case .advanced: "advanced"
        case .totalTls: "total_tls"
        case .keyless: "keyless"
        case .legacyCustom: "legacy_custom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder.ValidationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "txt": .txt
            case "http": .http
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .txt: "txt"
        case .http: "http"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder {
    public enum CertificateAuthority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case google
        case letsEncrypt
        case sslCom
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingValidation
        case deleted
        case pendingIssuance
        case pendingDeployment
        case pendingDeletion
        case pendingExpiration
        case expired
        case active
        case initializingTimedOut
        case validationTimedOut
        case issuanceTimedOut
        case deploymentTimedOut
        case deletionTimedOut
        case pendingCleanup
        case stagingDeployment
        case stagingActive
        case deactivating
        case inactive
        case backupIssued
        case holdingDeployment
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mhCustom
        case managedHostname
        case sniCustom
        case universal
        case advanced
        case totalTls
        case keyless
        case legacyCustom
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePackOrder {
    public enum ValidationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case txt
        case http
        case email
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesQuota: Hashable, Sendable, JSON.Coded {
        public var allocated: Int64?
        public var used: Int64?

        public init(allocated: Int64? = nil, used: Int64? = nil) {
            self.allocated = allocated
            self.used = used
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesUniversal: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomEventDetailsResult: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customPageHtml: String?
        public var description: String?
        public var disableSessionRenewal: Bool?
        public var eventEndTime: String?
        public var eventStartTime: String?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var newUsersPerMinute: Int64?
        public var prequeueStartTime: String?
        public var queueingMethod: String?
        public var sessionDuration: Int64?
        public var shuffleAtEventStart: Bool?
        public var suspended: Bool?
        public var totalActiveUsers: Int64?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customPageHtml: String? = nil,
            description: String? = nil,
            disableSessionRenewal: Bool? = nil,
            eventEndTime: String? = nil,
            eventStartTime: String? = nil,
            id: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            newUsersPerMinute: Int64? = nil,
            prequeueStartTime: String? = nil,
            queueingMethod: String? = nil,
            sessionDuration: Int64? = nil,
            shuffleAtEventStart: Bool? = nil,
            suspended: Bool? = nil,
            totalActiveUsers: Int64? = nil
        ) {
            self.createdOn = createdOn
            self.customPageHtml = customPageHtml
            self.description = description
            self.disableSessionRenewal = disableSessionRenewal
            self.eventEndTime = eventEndTime
            self.eventStartTime = eventStartTime
            self.id = id
            self.modifiedOn = modifiedOn
            self.name = name
            self.newUsersPerMinute = newUsersPerMinute
            self.prequeueStartTime = prequeueStartTime
            self.queueingMethod = queueingMethod
            self.sessionDuration = sessionDuration
            self.shuffleAtEventStart = shuffleAtEventStart
            self.suspended = suspended
            self.totalActiveUsers = totalActiveUsers
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomEventResult: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customPageHtml: String?
        public var description: String?
        public var disableSessionRenewal: Bool?
        public var eventEndTime: String?
        public var eventStartTime: String?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var newUsersPerMinute: Int64?
        public var prequeueStartTime: String?
        public var queueingMethod: String?
        public var sessionDuration: Int64?
        public var shuffleAtEventStart: Bool?
        public var suspended: Bool?
        public var totalActiveUsers: Int64?
        public var turnstileAction: Cloudflare.WaitingroomEventResult.TurnstileAction?
        public var turnstileMode: Cloudflare.WaitingroomEventResult.TurnstileMode?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customPageHtml: String? = nil,
            description: String? = nil,
            disableSessionRenewal: Bool? = nil,
            eventEndTime: String? = nil,
            eventStartTime: String? = nil,
            id: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            newUsersPerMinute: Int64? = nil,
            prequeueStartTime: String? = nil,
            queueingMethod: String? = nil,
            sessionDuration: Int64? = nil,
            shuffleAtEventStart: Bool? = nil,
            suspended: Bool? = nil,
            totalActiveUsers: Int64? = nil,
            turnstileAction: Cloudflare.WaitingroomEventResult.TurnstileAction? = nil,
            turnstileMode: Cloudflare.WaitingroomEventResult.TurnstileMode? = nil
        ) {
            self.createdOn = createdOn
            self.customPageHtml = customPageHtml
            self.description = description
            self.disableSessionRenewal = disableSessionRenewal
            self.eventEndTime = eventEndTime
            self.eventStartTime = eventStartTime
            self.id = id
            self.modifiedOn = modifiedOn
            self.name = name
            self.newUsersPerMinute = newUsersPerMinute
            self.prequeueStartTime = prequeueStartTime
            self.queueingMethod = queueingMethod
            self.sessionDuration = sessionDuration
            self.shuffleAtEventStart = shuffleAtEventStart
            self.suspended = suspended
            self.totalActiveUsers = totalActiveUsers
            self.turnstileAction = turnstileAction
            self.turnstileMode = turnstileMode
        }
    }
}

extension Cloudflare.WaitingroomEventResult.TurnstileAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "infinite_queue": .infiniteQueue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .infiniteQueue: "infinite_queue"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WaitingroomEventResult.TurnstileMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "invisible": .invisible
            case "visible_non_interactive": .visibleNonInteractive
            case "visible_managed": .visibleManaged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .invisible: "invisible"
        case .visibleNonInteractive: "visible_non_interactive"
        case .visibleManaged: "visible_managed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WaitingroomEventResult {
    public enum TurnstileAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case infiniteQueue
        case other(String)
    }
}

extension Cloudflare.WaitingroomEventResult {
    public enum TurnstileMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case invisible
        case visibleNonInteractive
        case visibleManaged
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitingroomRuleResult: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var description: String?
        public var enabled: Bool?
        public var expression: String?
        public var id: String?
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: String?

        public init(
            action: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            expression: String? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: String? = nil
        ) {
            self.action = action
            self.description = description
            self.enabled = enabled
            self.expression = expression
            self.id = id
            self.lastUpdated = lastUpdated
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Web3ContentListDetails: Hashable, Sendable, JSON.Coded {
        public var action: String?

        public init(action: String? = nil) {
            self.action = action
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Web3Web3Hostname: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var dnslink: String?
        public var id: String?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var status: Cloudflare.Web3Web3Hostname.Status?
        public var target: Cloudflare.Web3Web3Hostname.Target?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            dnslink: String? = nil,
            id: String? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            status: Cloudflare.Web3Web3Hostname.Status? = nil,
            target: Cloudflare.Web3Web3Hostname.Target? = nil
        ) {
            self.createdOn = createdOn
            self.description = description
            self.dnslink = dnslink
            self.id = id
            self.modifiedOn = modifiedOn
            self.name = name
            self.status = status
            self.target = target
        }
    }
}

extension Cloudflare.Web3Web3Hostname.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "deleting": .deleting
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .deleting: "deleting"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Web3Web3Hostname.Target {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ethereum": .ethereum
            case "ipfs": .ipfs
            case "ipfs_universal_path": .ipfsUniversalPath
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ethereum: "ethereum"
        case .ipfs: "ipfs"
        case .ipfsUniversalPath: "ipfs_universal_path"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Web3Web3Hostname {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case deleting
        case error
        case other(String)
    }
}

extension Cloudflare.Web3Web3Hostname {
    public enum Target: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ethereum
        case ipfs
        case ipfsUniversalPath
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Web3ResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct TunnelSchemasConnection: Hashable, Sendable, JSON.Coded {
        public var clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var clientVersion: String?
        public var coloName: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isPendingReconnect: Bool?
        public var openedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var originIp: String?
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            clientVersion: String? = nil,
            coloName: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isPendingReconnect: Bool? = nil,
            openedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            originIp: String? = nil,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.clientId = clientId
            self.clientVersion = clientVersion
            self.coloName = coloName
            self.id = id
            self.isPendingReconnect = isPendingReconnect
            self.openedAt = openedAt
            self.originIp = originIp
            self.uuid = uuid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayApplication: Hashable, Sendable, JSON.Coded {
        public var applicationTypeId: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Int64?
        public var name: String?

        public init(applicationTypeId: Int64? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, id: Int64? = nil, name: String? = nil) {
            self.applicationTypeId = applicationTypeId
            self.createdAt = createdAt
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayApplicationType: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var id: Int64?
        public var name: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, description: String? = nil, id: Int64? = nil, name: String? = nil) {
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewaySubcategory: Hashable, Sendable, JSON.Coded {
        public var beta: Bool?
        public var `class`: Cloudflare.ZeroTrustGatewaySubcategory.Class?
        public var description: String?
        public var id: Int64?
        public var name: String?

        public init(beta: Bool? = nil, class: Cloudflare.ZeroTrustGatewaySubcategory.Class? = nil, description: String? = nil, id: Int64? = nil, name: String? = nil) {
            self.beta = beta
            self.`class` = `class`
            self.description = description
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.ZeroTrustGatewaySubcategory.Class {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "free": .free
            case "premium": .premium
            case "blocked": .blocked
            case "removalPending": .removalPending
            case "noBlock": .noBlock
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .free: "free"
        case .premium: "premium"
        case .blocked: "blocked"
        case .removalPending: "removalPending"
        case .noBlock: "noBlock"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZeroTrustGatewaySubcategory {
    public enum Class: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case free
        case premium
        case blocked
        case removalPending
        case noBlock
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayCsvOperationData: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var listType: Cloudflare.ZeroTrustGatewayCsvOperationData.ListType?
        public var name: String?

        public init(description: String? = nil, listType: Cloudflare.ZeroTrustGatewayCsvOperationData.ListType? = nil, name: String? = nil) {
            self.description = description
            self.listType = listType
            self.name = name
        }
    }
}

extension Cloudflare.ZeroTrustGatewayCsvOperationData.ListType {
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

extension Cloudflare.ZeroTrustGatewayCsvOperationData {
    public enum ListType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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
    public struct ZeroTrustGatewayIpNetwork: Hashable, Sendable, JSON.Coded {
        public var network: String

        public init(network: String) {
            self.network = network
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayIpv6Network: Hashable, Sendable, JSON.Coded {
        public var network: String

        public init(network: String) {
            self.network = network
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayReferencingCount: Hashable, Sendable, JSON.Coded {
        public var rules: Int64

        public init(rules: Int64) {
            self.rules = rules
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayProxyEndpointIp: Hashable, Sendable, JSON.Coded {
        public var ips: [String]
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var kind: String?
        public var subdomain: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            ips: [String],
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            kind: String? = nil,
            subdomain: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.ips = ips
            self.name = name
            self.createdAt = createdAt
            self.id = id
            self.kind = kind
            self.subdomain = subdomain
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZeroTrustGatewayProxyEndpointIdentity: Hashable, Sendable, JSON.Coded {
        public let kind: Cloudflare.ZeroTrustGatewayProxyEndpointIdentity.Kind
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var subdomain: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            subdomain: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.createdAt = createdAt
            self.id = id
            self.subdomain = subdomain
            self.updatedAt = updatedAt
            self.kind = .identity
        }

        private init(
            kind: Cloudflare.ZeroTrustGatewayProxyEndpointIdentity.Kind,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            id: String?,
            subdomain: String?,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.kind = kind
            self.name = name
            self.createdAt = createdAt
            self.id = id
            self.subdomain = subdomain
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.ZeroTrustGatewayProxyEndpointIdentity.Kind {
    public var description: String { rawValue }
}

extension Cloudflare.ZeroTrustGatewayProxyEndpointIdentity {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case identity
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VulnScannerBolaReportSummary: Hashable, Sendable, JSON.Coded {
        public var verdict: Cloudflare.VulnScannerBolaReportSummary.Verdict

        public init(verdict: Cloudflare.VulnScannerBolaReportSummary.Verdict) {
            self.verdict = verdict
        }
    }
}

extension Cloudflare.VulnScannerBolaReportSummary.Verdict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ok": .ok
            case "warning": .warning
            case "inconclusive": .inconclusive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ok: "ok"
        case .warning: "warning"
        case .inconclusive: "inconclusive"
        case .other(let value): value
        }
    }
}

extension Cloudflare.VulnScannerBolaReportSummary {
    public enum Verdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ok
        case warning
        case inconclusive
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TunnelSchemasWarpConnectorConnection: Hashable, Sendable, JSON.Coded {
        public var clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var clientVersion: String?
        public var coloName: String?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var openedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var originIp: String?

        public init(
            clientId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            clientVersion: String? = nil,
            coloName: String? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            openedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            originIp: String? = nil
        ) {
            self.clientId = clientId
            self.clientVersion = clientVersion
            self.coloName = coloName
            self.id = id
            self.openedAt = openedAt
            self.originIp = originIp
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindFederatedCredentialAws: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let provider: Cloudflare.WorkersBindingKindFederatedCredentialAws.Provider
        public var region: String
        public var roleArn: String
        public let type: Cloudflare.WorkersBindingKindFederatedCredentialAws.TypeValue
        public var audience: String?

        public init(name: String, region: String, roleArn: String, audience: String? = nil) {
            self.name = name
            self.region = region
            self.roleArn = roleArn
            self.audience = audience
            self.provider = .aws
            self.type = .federatedCredential
        }

        private init(
            name: String,
            provider: Cloudflare.WorkersBindingKindFederatedCredentialAws.Provider,
            region: String,
            roleArn: String,
            type: Cloudflare.WorkersBindingKindFederatedCredentialAws.TypeValue,
            audience: String?
        ) {
            self.name = name
            self.provider = provider
            self.region = region
            self.roleArn = roleArn
            self.type = type
            self.audience = audience
        }
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialAws.Provider {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialAws.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialAws {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aws
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialAws {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case federatedCredential = "federated_credential"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WorkersBindingKindFederatedCredentialAnthropic: Hashable, Sendable, JSON.Coded {
        public var federationRuleId: String
        public var name: String
        public var organizationId: String
        public let provider: Cloudflare.WorkersBindingKindFederatedCredentialAnthropic.Provider
        public let type: Cloudflare.WorkersBindingKindFederatedCredentialAnthropic.TypeValue
        public var audience: String?
        public var serviceAccountId: String?
        public var workspaceId: String?

        public init(federationRuleId: String, name: String, organizationId: String, audience: String? = nil, serviceAccountId: String? = nil, workspaceId: String? = nil) {
            self.federationRuleId = federationRuleId
            self.name = name
            self.organizationId = organizationId
            self.audience = audience
            self.serviceAccountId = serviceAccountId
            self.workspaceId = workspaceId
            self.provider = .anthropic
            self.type = .federatedCredential
        }

        private init(
            federationRuleId: String,
            name: String,
            organizationId: String,
            provider: Cloudflare.WorkersBindingKindFederatedCredentialAnthropic.Provider,
            type: Cloudflare.WorkersBindingKindFederatedCredentialAnthropic.TypeValue,
            audience: String?,
            serviceAccountId: String?,
            workspaceId: String?
        ) {
            self.federationRuleId = federationRuleId
            self.name = name
            self.organizationId = organizationId
            self.provider = provider
            self.type = type
            self.audience = audience
            self.serviceAccountId = serviceAccountId
            self.workspaceId = workspaceId
        }
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialAnthropic.Provider {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialAnthropic.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialAnthropic {
    public enum Provider: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case anthropic
    }
}

extension Cloudflare.WorkersBindingKindFederatedCredentialAnthropic {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case federatedCredential = "federated_credential"
    }
}
