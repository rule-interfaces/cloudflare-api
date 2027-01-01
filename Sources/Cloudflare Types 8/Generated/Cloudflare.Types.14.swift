public import Cloudflare_Namespace
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Coder
import Coder_Macros
public import Domain
import Form_IETF_RFC_3986
import Form_IETF_RFC_4122
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesKeylessCertificate: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var host: Coder::Coder.Text<Domain::Domain>
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var permissions: [String]
        public var port: Int64
        public var status: Cloudflare.TlsCertificatesAndHostnamesKeylessCertificate.Status
        public var tunnel: Cloudflare.TlsCertificatesAndHostnamesKeylessTunnel?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            enabled: Bool,
            host: Coder::Coder.Text<Domain::Domain>,
            id: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            permissions: [String],
            port: Int64,
            status: Cloudflare.TlsCertificatesAndHostnamesKeylessCertificate.Status,
            tunnel: Cloudflare.TlsCertificatesAndHostnamesKeylessTunnel? = nil
        ) {
            self.createdOn = createdOn
            self.enabled = enabled
            self.host = host
            self.id = id
            self.modifiedOn = modifiedOn
            self.name = name
            self.permissions = permissions
            self.port = port
            self.status = status
            self.tunnel = tunnel
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesKeylessCertificate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesKeylessCertificate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleted
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PrecursorPrecursorConfig: Hashable, Sendable, JSON.Coded {
        public var mode: Cloudflare.PrecursorPrecursorConfig.Mode?
        public var rules: [Cloudflare.PrecursorPrecursorRule]?
        public var showInterstitial: Bool?

        public init(mode: Cloudflare.PrecursorPrecursorConfig.Mode? = nil, rules: [Cloudflare.PrecursorPrecursorRule]? = nil, showInterstitial: Bool? = nil) {
            self.mode = mode
            self.rules = rules
            self.showInterstitial = showInterstitial
        }
    }
}

extension Cloudflare.PrecursorPrecursorConfig.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "monitor": .monitor
            case "arm": .arm
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .monitor: "monitor"
        case .arm: "arm"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PrecursorPrecursorConfig {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case monitor
        case arm
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NelConfigNelSetting: Hashable, Sendable, JSON.Coded {
        public var editable: Bool
        public let id: Cloudflare.NelConfigNelSetting.Id
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var value: Cloudflare.NelConfigNelValue

        public init(editable: Bool, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, value: Cloudflare.NelConfigNelValue) {
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.value = value
            self.id = .nel
        }

        private init(editable: Bool, id: Cloudflare.NelConfigNelSetting.Id, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, value: Cloudflare.NelConfigNelValue) {
            self.editable = editable
            self.id = id
            self.modifiedOn = modifiedOn
            self.value = value
        }
    }
}

extension Cloudflare.NelConfigNelSetting.Id {
    public var description: String { rawValue }
}

extension Cloudflare.NelConfigNelSetting {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case nel
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumConfigAppConfig: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dns: Cloudflare.SpectrumConfigDns
        public var `protocol`: String
        public var trafficType: Cloudflare.SpectrumConfigAppConfig.TrafficType
        public var argoSmartRouting: Bool?
        public var edgeAlpnProtocols: [String]?
        public var edgeIps: Cloudflare.SpectrumConfigEdgeIps?
        public var ipFirewall: Bool?
        public var originDirect: [String]?
        public var originDns: Cloudflare.SpectrumConfigOriginDns?
        public var originPort: Cloudflare.SpectrumConfigOriginPort?
        public var originWorkerId: String?
        public var originWorkerName: String?
        public var originWorkerStatus: Cloudflare.SpectrumConfigAppConfig.OriginWorkerStatus?
        public var proxyProtocol: Cloudflare.SpectrumConfigAppConfig.ProxyProtocol?
        public var tls: Cloudflare.SpectrumConfigAppConfig.Tls?
        public var virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dns: Cloudflare.SpectrumConfigDns,
            protocol: String,
            trafficType: Cloudflare.SpectrumConfigAppConfig.TrafficType,
            argoSmartRouting: Bool? = nil,
            edgeAlpnProtocols: [String]? = nil,
            edgeIps: Cloudflare.SpectrumConfigEdgeIps? = nil,
            ipFirewall: Bool? = nil,
            originDirect: [String]? = nil,
            originDns: Cloudflare.SpectrumConfigOriginDns? = nil,
            originPort: Cloudflare.SpectrumConfigOriginPort? = nil,
            originWorkerId: String? = nil,
            originWorkerName: String? = nil,
            originWorkerStatus: Cloudflare.SpectrumConfigAppConfig.OriginWorkerStatus? = nil,
            proxyProtocol: Cloudflare.SpectrumConfigAppConfig.ProxyProtocol? = nil,
            tls: Cloudflare.SpectrumConfigAppConfig.Tls? = nil,
            virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.dns = dns
            self.`protocol` = `protocol`
            self.trafficType = trafficType
            self.argoSmartRouting = argoSmartRouting
            self.edgeAlpnProtocols = edgeAlpnProtocols
            self.edgeIps = edgeIps
            self.ipFirewall = ipFirewall
            self.originDirect = originDirect
            self.originDns = originDns
            self.originPort = originPort
            self.originWorkerId = originWorkerId
            self.originWorkerName = originWorkerName
            self.originWorkerStatus = originWorkerStatus
            self.proxyProtocol = proxyProtocol
            self.tls = tls
            self.virtualNetworkId = virtualNetworkId
        }
    }
}

extension Cloudflare.SpectrumConfigAppConfig.OriginWorkerStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "not_found": .notFound
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .notFound: "not_found"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpectrumConfigAppConfig.ProxyProtocol {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "v1": .v1
            case "v2": .v2
            case "simple": .simple
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .v1: "v1"
        case .v2: "v2"
        case .simple: "simple"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpectrumConfigAppConfig.Tls {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "off": .off
            case "flexible": .flexible
            case "full": .full
            case "strict": .strict
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .off: "off"
        case .flexible: "flexible"
        case .full: "full"
        case .strict: "strict"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpectrumConfigAppConfig.TrafficType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "http": .http
            case "https": .https
            case "worker": .worker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .http: "http"
        case .https: "https"
        case .worker: "worker"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpectrumConfigAppConfig {
    public enum OriginWorkerStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case notFound
        case unknown
        case other(String)
    }
}

extension Cloudflare.SpectrumConfigAppConfig {
    public enum ProxyProtocol: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case v1
        case v2
        case simple
        case other(String)
    }
}

extension Cloudflare.SpectrumConfigAppConfig {
    public enum Tls: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case off
        case flexible
        case full
        case strict
        case other(String)
    }
}

extension Cloudflare.SpectrumConfigAppConfig {
    public enum TrafficType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case http
        case https
        case worker
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpectrumConfigPaygoAppConfig: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dns: Cloudflare.SpectrumConfigDns
        public var `protocol`: String
        public var originDirect: [String]?
        public var originWorkerId: String?
        public var originWorkerName: String?
        public var originWorkerStatus: Cloudflare.SpectrumConfigPaygoAppConfig.OriginWorkerStatus?
        public var trafficType: Cloudflare.SpectrumConfigPaygoAppConfig.TrafficType?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dns: Cloudflare.SpectrumConfigDns,
            protocol: String,
            originDirect: [String]? = nil,
            originWorkerId: String? = nil,
            originWorkerName: String? = nil,
            originWorkerStatus: Cloudflare.SpectrumConfigPaygoAppConfig.OriginWorkerStatus? = nil,
            trafficType: Cloudflare.SpectrumConfigPaygoAppConfig.TrafficType? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.dns = dns
            self.`protocol` = `protocol`
            self.originDirect = originDirect
            self.originWorkerId = originWorkerId
            self.originWorkerName = originWorkerName
            self.originWorkerStatus = originWorkerStatus
            self.trafficType = trafficType
        }
    }
}

extension Cloudflare.SpectrumConfigPaygoAppConfig.OriginWorkerStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "not_found": .notFound
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .notFound: "not_found"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpectrumConfigPaygoAppConfig.TrafficType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "worker": .worker
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .worker: "worker"
        case .other(let value): value
        }
    }
}

extension Cloudflare.SpectrumConfigPaygoAppConfig {
    public enum OriginWorkerStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case notFound
        case unknown
        case other(String)
    }
}

extension Cloudflare.SpectrumConfigPaygoAppConfig {
    public enum TrafficType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case worker
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservatoryPageTest: Hashable, Sendable, JSON.Coded {
        public var date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("desktopReport")
        public var desktopReport: Cloudflare.ObservatoryLighthouseReport?
        public var id: String?
        @Named("mobileReport")
        public var mobileReport: Cloudflare.ObservatoryLighthouseReport?
        public var region: Cloudflare.ObservatoryLabeledRegion?
        @Named("scheduleFrequency")
        public var scheduleFrequency: Cloudflare.ObservatoryPageTest.ScheduleFrequency?
        public var url: String?

        public init(
            date: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            desktopReport: Cloudflare.ObservatoryLighthouseReport? = nil,
            id: String? = nil,
            mobileReport: Cloudflare.ObservatoryLighthouseReport? = nil,
            region: Cloudflare.ObservatoryLabeledRegion? = nil,
            scheduleFrequency: Cloudflare.ObservatoryPageTest.ScheduleFrequency? = nil,
            url: String? = nil
        ) {
            self.date = date
            self.desktopReport = desktopReport
            self.id = id
            self.mobileReport = mobileReport
            self.region = region
            self.scheduleFrequency = scheduleFrequency
            self.url = url
        }
    }
}

extension Cloudflare.ObservatoryPageTest.ScheduleFrequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DAILY": .daily
            case "WEEKLY": .weekly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .daily: "DAILY"
        case .weekly: "WEEKLY"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ObservatoryPageTest {
    public enum ScheduleFrequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case daily
        case weekly
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificatePack: Hashable, Sendable, JSON.Coded {
        public var certificates: [Cloudflare.TlsCertificatesAndHostnamesCertificatePackCertificate]
        public var hosts: [String]
        public var id: String
        public var status: Cloudflare.TlsCertificatesAndHostnamesCertificatePack.Status
        public var type: Cloudflare.TlsCertificatesAndHostnamesCertificatePack.TypeValue
        public var certificateAuthority: Cloudflare.TlsCertificatesAndHostnamesCertificatePack.CertificateAuthority?
        public var cloudflareBranding: Bool?
        public var dcvDelegationRecords: [Cloudflare.TlsCertificatesAndHostnamesValidationRecord]?
        public var primaryCertificate: String?
        public var validationErrors: [Cloudflare.ValidationErrors]?
        public var validationMethod: Cloudflare.TlsCertificatesAndHostnamesCertificatePack.ValidationMethod?
        public var validationRecords: [Cloudflare.TlsCertificatesAndHostnamesValidationRecord]?
        public var validityDays: Int64?

        public init(
            certificates: [Cloudflare.TlsCertificatesAndHostnamesCertificatePackCertificate],
            hosts: [String],
            id: String,
            status: Cloudflare.TlsCertificatesAndHostnamesCertificatePack.Status,
            type: Cloudflare.TlsCertificatesAndHostnamesCertificatePack.TypeValue,
            certificateAuthority: Cloudflare.TlsCertificatesAndHostnamesCertificatePack.CertificateAuthority? = nil,
            cloudflareBranding: Bool? = nil,
            dcvDelegationRecords: [Cloudflare.TlsCertificatesAndHostnamesValidationRecord]? = nil,
            primaryCertificate: String? = nil,
            validationErrors: [Cloudflare.ValidationErrors]? = nil,
            validationMethod: Cloudflare.TlsCertificatesAndHostnamesCertificatePack.ValidationMethod? = nil,
            validationRecords: [Cloudflare.TlsCertificatesAndHostnamesValidationRecord]? = nil,
            validityDays: Int64? = nil
        ) {
            self.certificates = certificates
            self.hosts = hosts
            self.id = id
            self.status = status
            self.type = type
            self.certificateAuthority = certificateAuthority
            self.cloudflareBranding = cloudflareBranding
            self.dcvDelegationRecords = dcvDelegationRecords
            self.primaryCertificate = primaryCertificate
            self.validationErrors = validationErrors
            self.validationMethod = validationMethod
            self.validationRecords = validationRecords
            self.validityDays = validityDays
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePack.CertificateAuthority {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePack.Status {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePack.TypeValue {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePack.ValidationMethod {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePack {
    public enum CertificateAuthority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case google
        case letsEncrypt
        case sslCom
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePack {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePack {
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

extension Cloudflare.TlsCertificatesAndHostnamesCertificatePack {
    public enum ValidationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case txt
        case http
        case email
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureRemediationJobAsset: Hashable, Sendable, JSON.Coded {
        public var category: Cloudflare.PostureRemediationJobAssetCategory
        public var externalId: String
        public var fields: [Cloudflare.PostureRemediationJobAssetField]
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var link: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(
            category: Cloudflare.PostureRemediationJobAssetCategory,
            externalId: String,
            fields: [Cloudflare.PostureRemediationJobAssetField],
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            link: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil
        ) {
            self.category = category
            self.externalId = externalId
            self.fields = fields
            self.id = id
            self.name = name
            self.link = link
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureIntegrationSummary: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastHydrated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var permissions: [String]
        public var policy: Cloudflare.PostureIntegrationPolicy
        public var status: String
        public var updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var upgradable: Bool
        public var vendor: Cloudflare.PostureVendor
        public var ztEnrollments: [Cloudflare.PostureZeroTrustProduct]
        public var credentialHealthStatus: Cloudflare.PostureIntegrationSummary.CredentialHealthStatus?
        public var credentialsExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var isPaused: Bool?
        public var upgradeDismissed: Bool?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastHydrated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            name: String,
            permissions: [String],
            policy: Cloudflare.PostureIntegrationPolicy,
            status: String,
            updated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            upgradable: Bool,
            vendor: Cloudflare.PostureVendor,
            ztEnrollments: [Cloudflare.PostureZeroTrustProduct],
            credentialHealthStatus: Cloudflare.PostureIntegrationSummary.CredentialHealthStatus? = nil,
            credentialsExpiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            isPaused: Bool? = nil,
            upgradeDismissed: Bool? = nil
        ) {
            self.created = created
            self.lastHydrated = lastHydrated
            self.name = name
            self.permissions = permissions
            self.policy = policy
            self.status = status
            self.updated = updated
            self.upgradable = upgradable
            self.vendor = vendor
            self.ztEnrollments = ztEnrollments
            self.credentialHealthStatus = credentialHealthStatus
            self.credentialsExpiry = credentialsExpiry
            self.id = id
            self.isPaused = isPaused
            self.upgradeDismissed = upgradeDismissed
        }
    }
}

extension Cloudflare.PostureIntegrationSummary.CredentialHealthStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Initializing": .initializing
            case "Healthy": .healthy
            case "Unhealthy": .unhealthy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "Initializing"
        case .healthy: "Healthy"
        case .unhealthy: "Unhealthy"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureIntegrationSummary {
    public enum CredentialHealthStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case healthy
        case unhealthy
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PostureFindingType: Hashable, Sendable, JSON.Coded {
        public var category: Cloudflare.PostureFindingType.Category
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var severity: Cloudflare.PostureFindingType.Severity
        public var vendor: String
        public var appliesToAllIntegrations: Bool?
        public var assetClass: String?
        public var assetVendor: Cloudflare.PostureFindingType.AssetVendor?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var expression: String?
        public var integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var matchCount: Int64?
        public var origin: Cloudflare.PostureFindingType.Origin?
        public var quarantined: Bool?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var version: UInt32?
        public var remediation: Cloudflare.PostureFindingRemediation?

        public init(
            category: Cloudflare.PostureFindingType.Category,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            severity: Cloudflare.PostureFindingType.Severity,
            vendor: String,
            appliesToAllIntegrations: Bool? = nil,
            assetClass: String? = nil,
            assetVendor: Cloudflare.PostureFindingType.AssetVendor? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            expression: String? = nil,
            integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            matchCount: Int64? = nil,
            origin: Cloudflare.PostureFindingType.Origin? = nil,
            quarantined: Bool? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            version: UInt32? = nil,
            remediation: Cloudflare.PostureFindingRemediation? = nil
        ) {
            self.category = category
            self.id = id
            self.name = name
            self.severity = severity
            self.vendor = vendor
            self.appliesToAllIntegrations = appliesToAllIntegrations
            self.assetClass = assetClass
            self.assetVendor = assetVendor
            self.createdAt = createdAt
            self.description = description
            self.expression = expression
            self.integrationIds = integrationIds
            self.matchCount = matchCount
            self.origin = origin
            self.quarantined = quarantined
            self.updatedAt = updatedAt
            self.version = version
            self.remediation = remediation
        }
    }
}

extension Cloudflare.PostureFindingType.AssetVendor {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ANTHROPIC": .anthropic
            case "AWS": .aws
            case "BITBUCKET": .bitbucket
            case "BOX": .box
            case "CONFLUENCE": .confluence
            case "DROPBOX": .dropbox
            case "GITHUB": .github
            case "GOOGLE_CLOUD_PLATFORM": .googleCloudPlatform
            case "GOOGLE_WORKSPACE": .googleWorkspace
            case "JIRA": .jira
            case "MICROSOFT": .microsoft
            case "OPENAI": .openai
            case "SALESFORCE": .salesforce
            case "SERVICENOW": .servicenow
            case "SLACK": .slack
            case "ZOOM": .zoom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anthropic: "ANTHROPIC"
        case .aws: "AWS"
        case .bitbucket: "BITBUCKET"
        case .box: "BOX"
        case .confluence: "CONFLUENCE"
        case .dropbox: "DROPBOX"
        case .github: "GITHUB"
        case .googleCloudPlatform: "GOOGLE_CLOUD_PLATFORM"
        case .googleWorkspace: "GOOGLE_WORKSPACE"
        case .jira: "JIRA"
        case .microsoft: "MICROSOFT"
        case .openai: "OPENAI"
        case .salesforce: "SALESFORCE"
        case .servicenow: "SERVICENOW"
        case .slack: "SLACK"
        case .zoom: "ZOOM"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureFindingType.Category.Observation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Issue": .issue
            case "Insight": .insight
            case "Activity": .activity
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .issue: "Issue"
        case .insight: "Insight"
        case .activity: "Activity"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureFindingType.Category.Product {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SaaS": .saaS
            case "Cloud": .cloud
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saaS: "SaaS"
        case .cloud: "Cloud"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureFindingType.Category.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Content": .content
            case "Posture": .posture
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .content: "Content"
        case .posture: "Posture"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureFindingType.Category {
    public enum Observation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case issue
        case insight
        case activity
        case other(String)
    }
}

extension Cloudflare.PostureFindingType.Category {
    public enum Product: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saaS
        case cloud
        case other(String)
    }
}

extension Cloudflare.PostureFindingType.Category {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case content
        case posture
        case other(String)
    }
}

extension Cloudflare.PostureFindingType.Origin {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "custom": .custom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .custom: "custom"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureFindingType.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Critical": .critical
            case "High": .high
            case "Medium": .medium
            case "Low": .low
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .critical: "Critical"
        case .high: "High"
        case .medium: "Medium"
        case .low: "Low"
        case .other(let value): value
        }
    }
}

extension Cloudflare.PostureFindingType {
    public enum AssetVendor: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anthropic
        case aws
        case bitbucket
        case box
        case confluence
        case dropbox
        case github
        case googleCloudPlatform
        case googleWorkspace
        case jira
        case microsoft
        case openai
        case salesforce
        case servicenow
        case slack
        case zoom
        case other(String)
    }
}

extension Cloudflare.PostureFindingType {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Category: Hashable, Sendable, JSON.Coded {
        public var observation: Cloudflare.PostureFindingType.Category.Observation
        public var product: Cloudflare.PostureFindingType.Category.Product
        public var type: Cloudflare.PostureFindingType.Category.TypeValue

        public init(observation: Cloudflare.PostureFindingType.Category.Observation, product: Cloudflare.PostureFindingType.Category.Product, type: Cloudflare.PostureFindingType.Category.TypeValue) {
            self.observation = observation
            self.product = product
            self.type = type
        }
    }
}

extension Cloudflare.PostureFindingType {
    public enum Origin: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case custom
        case other(String)
    }
}

extension Cloudflare.PostureFindingType {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case critical
        case high
        case medium
        case low
        case other(String)
    }
}
