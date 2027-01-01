public import Cloudflare_Namespace
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomCsr: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var keyType: Cloudflare.TlsCertificatesAndHostnamesCustomCsr.KeyType
        public var commonName: String?
        public var country: String?
        public var csr: String?
        public var locality: String?
        public var organization: String?
        public var organizationalUnit: String?
        public var sans: [String]?
        public var state: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            keyType: Cloudflare.TlsCertificatesAndHostnamesCustomCsr.KeyType,
            commonName: String? = nil,
            country: String? = nil,
            csr: String? = nil,
            locality: String? = nil,
            organization: String? = nil,
            organizationalUnit: String? = nil,
            sans: [String]? = nil,
            state: String? = nil
        ) {
            self.createdAt = createdAt
            self.id = id
            self.keyType = keyType
            self.commonName = commonName
            self.country = country
            self.csr = csr
            self.locality = locality
            self.organization = organization
            self.organizationalUnit = organizationalUnit
            self.sans = sans
            self.state = state
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomCsr.KeyType {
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

extension Cloudflare.TlsCertificatesAndHostnamesCustomCsr {
    public enum KeyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rsa2048
        case p256v1
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesFallbackorigin: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var errors: [String]?
        public var origin: String?
        public var status: Cloudflare.TlsCertificatesAndHostnamesFallbackorigin.Status?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            errors: [String]? = nil,
            origin: String? = nil,
            status: Cloudflare.TlsCertificatesAndHostnamesFallbackorigin.Status? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createdAt = createdAt
            self.errors = errors
            self.origin = origin
            self.status = status
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesFallbackorigin.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_deployment": .pendingDeployment
            case "pending_deletion": .pendingDeletion
            case "active": .active
            case "deployment_timed_out": .deploymentTimedOut
            case "deletion_timed_out": .deletionTimedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingDeployment: "pending_deployment"
        case .pendingDeletion: "pending_deletion"
        case .active: "active"
        case .deploymentTimedOut: "deployment_timed_out"
        case .deletionTimedOut: "deletion_timed_out"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesFallbackorigin {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingDeployment
        case pendingDeletion
        case active
        case deploymentTimedOut
        case deletionTimedOut
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomHostnameQuota: Hashable, Sendable, JSON.Coded {
        public var allocated: Int64
        public var exceeded: Bool
        public var hardCap: Int64
        public var used: Int64

        public init(allocated: Int64, exceeded: Bool, hardCap: Int64, used: Int64) {
            self.allocated = allocated
            self.exceeded = exceeded
            self.hardCap = hardCap
            self.used = used
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesValidationRecord: Hashable, Sendable, JSON.Coded {
        public var cname: String?
        public var cnameTarget: String?
        public var emails: [String]?
        public var httpBody: String?
        public var httpUrl: String?
        public var status: String?
        public var txtName: String?
        public var txtValue: String?

        public init(
            cname: String? = nil,
            cnameTarget: String? = nil,
            emails: [String]? = nil,
            httpBody: String? = nil,
            httpUrl: String? = nil,
            status: String? = nil,
            txtName: String? = nil,
            txtValue: String? = nil
        ) {
            self.cname = cname
            self.cnameTarget = cnameTarget
            self.emails = emails
            self.httpBody = httpBody
            self.httpUrl = httpUrl
            self.status = status
            self.txtName = txtName
            self.txtValue = txtValue
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValidationErrors: Hashable, Sendable, JSON.Coded {
        public var message: String?

        public init(message: String? = nil) {
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct WafManagedRulesResultInfo: Hashable, Sendable, JSON.Coded {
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
    public struct WafManagedRulesSchemasGroup: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var rulesCount: Double
        public var mode: Cloudflare.WafManagedRulesSchemasGroup.Mode
        public var description: String?
        public var modifiedRulesCount: Double?
        public var packageId: String?
        public var allowedModes: [Cloudflare.WafManagedRulesSchemasGroup.AllowedModes]?

        public init(
            id: String,
            name: String,
            rulesCount: Double,
            mode: Cloudflare.WafManagedRulesSchemasGroup.Mode,
            description: String? = nil,
            modifiedRulesCount: Double? = nil,
            packageId: String? = nil,
            allowedModes: [Cloudflare.WafManagedRulesSchemasGroup.AllowedModes]? = nil
        ) {
            self.id = id
            self.name = name
            self.rulesCount = rulesCount
            self.mode = mode
            self.description = description
            self.modifiedRulesCount = modifiedRulesCount
            self.packageId = packageId
            self.allowedModes = allowedModes
        }
    }
}

extension Cloudflare.WafManagedRulesSchemasGroup.AllowedModes {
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

extension Cloudflare.WafManagedRulesSchemasGroup.Mode {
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

extension Cloudflare.WafManagedRulesSchemasGroup {
    public enum AllowedModes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare.WafManagedRulesSchemasGroup {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicCustomDetection: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var password: String?
        public var username: String?

        public init(id: String? = nil, password: String? = nil, username: String? = nil) {
            self.id = id
            self.password = password
            self.username = username
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WadPublicStatus: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCertificateObject2: Hashable, Sendable, JSON.Coded {
        public var certificate: String?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var issuer: String?
        public var serialNumber: String?
        public var signature: String?
        public var status: Cloudflare.TlsCertificatesAndHostnamesCertificateObject2.Status?
        public var uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            certificate: String? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            issuer: String? = nil,
            serialNumber: String? = nil,
            signature: String? = nil,
            status: Cloudflare.TlsCertificatesAndHostnamesCertificateObject2.Status? = nil,
            uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.certificate = certificate
            self.expiresOn = expiresOn
            self.id = id
            self.issuer = issuer
            self.serialNumber = serialNumber
            self.signature = signature
            self.status = status
            self.uploadedOn = uploadedOn
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateObject2.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_deployment": .pendingDeployment
            case "pending_deletion": .pendingDeletion
            case "active": .active
            case "deleted": .deleted
            case "deployment_timed_out": .deploymentTimedOut
            case "deletion_timed_out": .deletionTimedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingDeployment: "pending_deployment"
        case .pendingDeletion: "pending_deletion"
        case .active: "active"
        case .deleted: "deleted"
        case .deploymentTimedOut: "deployment_timed_out"
        case .deletionTimedOut: "deletion_timed_out"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCertificateObject2 {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingDeployment
        case pendingDeletion
        case active
        case deleted
        case deploymentTimedOut
        case deletionTimedOut
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesHostnameAssocObject: Hashable, Sendable, JSON.Coded {
        public var certId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var hostname: String?
        public var status: Cloudflare.TlsCertificatesAndHostnamesHostnameAssocObject.Status?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            certId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            hostname: String? = nil,
            status: Cloudflare.TlsCertificatesAndHostnamesHostnameAssocObject.Status? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.certId = certId
            self.createdAt = createdAt
            self.enabled = enabled
            self.hostname = hostname
            self.status = status
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameAssocObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_deployment": .pendingDeployment
            case "pending_deletion": .pendingDeletion
            case "active": .active
            case "deleted": .deleted
            case "deployment_timed_out": .deploymentTimedOut
            case "deletion_timed_out": .deletionTimedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingDeployment: "pending_deployment"
        case .pendingDeletion: "pending_deletion"
        case .active: "active"
        case .deleted: "deleted"
        case .deploymentTimedOut: "deployment_timed_out"
        case .deletionTimedOut: "deletion_timed_out"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameAssocObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingDeployment
        case pendingDeletion
        case active
        case deleted
        case deploymentTimedOut
        case deletionTimedOut
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesHostnameAuthenticatedOriginPull: Hashable, Sendable, JSON.Coded {
        public var certId: String?
        public var certificate: String?
        public var enabled: Bool?
        public var hostname: String?
        public var id: String?
        public var privateKey: String?
        public var certStatus: Cloudflare.TlsCertificatesAndHostnamesHostnameAuthenticatedOriginPull.CertStatus?
        public var certUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var certUploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var issuer: String?
        public var serialNumber: String?
        public var signature: String?
        public var status: Cloudflare.TlsCertificatesAndHostnamesHostnameAuthenticatedOriginPull.Status?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            certId: String? = nil,
            certificate: String? = nil,
            enabled: Bool? = nil,
            hostname: String? = nil,
            id: String? = nil,
            privateKey: String? = nil,
            certStatus: Cloudflare.TlsCertificatesAndHostnamesHostnameAuthenticatedOriginPull.CertStatus? = nil,
            certUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            certUploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            issuer: String? = nil,
            serialNumber: String? = nil,
            signature: String? = nil,
            status: Cloudflare.TlsCertificatesAndHostnamesHostnameAuthenticatedOriginPull.Status? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.certId = certId
            self.certificate = certificate
            self.enabled = enabled
            self.hostname = hostname
            self.id = id
            self.privateKey = privateKey
            self.certStatus = certStatus
            self.certUpdatedAt = certUpdatedAt
            self.certUploadedOn = certUploadedOn
            self.createdAt = createdAt
            self.expiresOn = expiresOn
            self.issuer = issuer
            self.serialNumber = serialNumber
            self.signature = signature
            self.status = status
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameAuthenticatedOriginPull.CertStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_deployment": .pendingDeployment
            case "pending_deletion": .pendingDeletion
            case "active": .active
            case "deleted": .deleted
            case "deployment_timed_out": .deploymentTimedOut
            case "deletion_timed_out": .deletionTimedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingDeployment: "pending_deployment"
        case .pendingDeletion: "pending_deletion"
        case .active: "active"
        case .deleted: "deleted"
        case .deploymentTimedOut: "deployment_timed_out"
        case .deletionTimedOut: "deletion_timed_out"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameAuthenticatedOriginPull.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_deployment": .pendingDeployment
            case "pending_deletion": .pendingDeletion
            case "active": .active
            case "deleted": .deleted
            case "deployment_timed_out": .deploymentTimedOut
            case "deletion_timed_out": .deletionTimedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingDeployment: "pending_deployment"
        case .pendingDeletion: "pending_deletion"
        case .active: "active"
        case .deleted: "deleted"
        case .deploymentTimedOut: "deployment_timed_out"
        case .deletionTimedOut: "deletion_timed_out"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameAuthenticatedOriginPull {
    public enum CertStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingDeployment
        case pendingDeletion
        case active
        case deleted
        case deploymentTimedOut
        case deletionTimedOut
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameAuthenticatedOriginPull {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingDeployment
        case pendingDeletion
        case active
        case deleted
        case deploymentTimedOut
        case deletionTimedOut
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameAuthenticatedOriginPull: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "certId": certId as Any,
                "certificate": certificate as Any,
                "enabled": enabled as Any,
                "hostname": hostname as Any,
                "id": id as Any,
                "privateKey": privateKey.map { _ in "hidden" } as Any,
                "certStatus": certStatus as Any,
                "certUpdatedAt": certUpdatedAt as Any,
                "certUploadedOn": certUploadedOn as Any,
                "createdAt": createdAt as Any,
                "expiresOn": expiresOn as Any,
                "issuer": issuer as Any,
                "serialNumber": serialNumber as Any,
                "signature": signature as Any,
                "status": status as Any,
                "updatedAt": updatedAt as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesHostnameCertidObject: Hashable, Sendable, JSON.Coded {
        public var certId: String?
        public var certStatus: Cloudflare.TlsCertificatesAndHostnamesHostnameCertidObject.CertStatus?
        public var certUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var certUploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var certificate: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hostname: String?
        public var issuer: String?
        public var serialNumber: String?
        public var signature: String?
        public var status: Cloudflare.TlsCertificatesAndHostnamesHostnameCertidObject.Status?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            certId: String? = nil,
            certStatus: Cloudflare.TlsCertificatesAndHostnamesHostnameCertidObject.CertStatus? = nil,
            certUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            certUploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            certificate: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hostname: String? = nil,
            issuer: String? = nil,
            serialNumber: String? = nil,
            signature: String? = nil,
            status: Cloudflare.TlsCertificatesAndHostnamesHostnameCertidObject.Status? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.certId = certId
            self.certStatus = certStatus
            self.certUpdatedAt = certUpdatedAt
            self.certUploadedOn = certUploadedOn
            self.certificate = certificate
            self.createdAt = createdAt
            self.enabled = enabled
            self.expiresOn = expiresOn
            self.hostname = hostname
            self.issuer = issuer
            self.serialNumber = serialNumber
            self.signature = signature
            self.status = status
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameCertidObject.CertStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_deployment": .pendingDeployment
            case "pending_deletion": .pendingDeletion
            case "active": .active
            case "deleted": .deleted
            case "deployment_timed_out": .deploymentTimedOut
            case "deletion_timed_out": .deletionTimedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingDeployment: "pending_deployment"
        case .pendingDeletion: "pending_deletion"
        case .active: "active"
        case .deleted: "deleted"
        case .deploymentTimedOut: "deployment_timed_out"
        case .deletionTimedOut: "deletion_timed_out"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameCertidObject.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_deployment": .pendingDeployment
            case "pending_deletion": .pendingDeletion
            case "active": .active
            case "deleted": .deleted
            case "deployment_timed_out": .deploymentTimedOut
            case "deletion_timed_out": .deletionTimedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingDeployment: "pending_deployment"
        case .pendingDeletion: "pending_deletion"
        case .active: "active"
        case .deleted: "deleted"
        case .deploymentTimedOut: "deployment_timed_out"
        case .deletionTimedOut: "deletion_timed_out"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameCertidObject {
    public enum CertStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingDeployment
        case pendingDeletion
        case active
        case deleted
        case deploymentTimedOut
        case deletionTimedOut
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesHostnameCertidObject {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingDeployment
        case pendingDeletion
        case active
        case deleted
        case deploymentTimedOut
        case deletionTimedOut
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesZoneAuthenticatedOriginPull: Hashable, Sendable, JSON.Coded {
        public var certificate: String?
        public var enabled: Bool?
        public var id: String?
        public var privateKey: String?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var issuer: String?
        public var signature: String?
        public var status: Cloudflare.TlsCertificatesAndHostnamesZoneAuthenticatedOriginPull.Status?
        public var uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            certificate: String? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            privateKey: String? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            issuer: String? = nil,
            signature: String? = nil,
            status: Cloudflare.TlsCertificatesAndHostnamesZoneAuthenticatedOriginPull.Status? = nil,
            uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.certificate = certificate
            self.enabled = enabled
            self.id = id
            self.privateKey = privateKey
            self.expiresOn = expiresOn
            self.issuer = issuer
            self.signature = signature
            self.status = status
            self.uploadedOn = uploadedOn
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesZoneAuthenticatedOriginPull.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "initializing": .initializing
            case "pending_deployment": .pendingDeployment
            case "pending_deletion": .pendingDeletion
            case "active": .active
            case "deleted": .deleted
            case "deployment_timed_out": .deploymentTimedOut
            case "deletion_timed_out": .deletionTimedOut
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .initializing: "initializing"
        case .pendingDeployment: "pending_deployment"
        case .pendingDeletion: "pending_deletion"
        case .active: "active"
        case .deleted: "deleted"
        case .deploymentTimedOut: "deployment_timed_out"
        case .deletionTimedOut: "deletion_timed_out"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesZoneAuthenticatedOriginPull {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case initializing
        case pendingDeployment
        case pendingDeletion
        case active
        case deleted
        case deploymentTimedOut
        case deletionTimedOut
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesZoneAuthenticatedOriginPull: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "certificate": certificate as Any,
                "enabled": enabled as Any,
                "id": id as Any,
                "privateKey": privateKey.map { _ in "hidden" } as Any,
                "expiresOn": expiresOn as Any,
                "issuer": issuer as Any,
                "signature": signature as Any,
                "status": status as Any,
                "uploadedOn": uploadedOn as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesImageResizing: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesImageResizing.Id
        public var value: Cloudflare.ZonesImageResizing.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesImageResizing.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .imageResizing
        }

        private init(id: Cloudflare.ZonesImageResizing.Id, value: Cloudflare.ZonesImageResizing.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesImageResizing.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesImageResizing.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesImageResizing {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case imageResizing = "image_resizing"
    }
}

extension Cloudflare.ZonesImageResizing {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case open
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesTransformations: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesTransformations.Id
        public var value: Cloudflare.ZonesTransformations.Value
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: Cloudflare.ZonesTransformations.Value, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .transformations
        }

        private init(id: Cloudflare.ZonesTransformations.Id, value: Cloudflare.ZonesTransformations.Value, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesTransformations.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesTransformations.Value {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "on": .on
            case "off": .off
            case "open": .open
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .on: "on"
        case .off: "off"
        case .open: "open"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ZonesTransformations {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transformations
    }
}

extension Cloudflare.ZonesTransformations {
    public enum Value: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case on
        case off
        case open
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesTransformationsAllowedOrigins: Hashable, Sendable, JSON.Coded {
        public let id: Cloudflare.ZonesTransformationsAllowedOrigins.Id
        public var value: String
        public var editable: Bool?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(value: String, editable: Bool? = nil, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
            self.id = .transformationsAllowedOrigins
        }

        private init(id: Cloudflare.ZonesTransformationsAllowedOrigins.Id, value: String, editable: Bool?, modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?) {
            self.id = id
            self.value = value
            self.editable = editable
            self.modifiedOn = modifiedOn
        }
    }
}

extension Cloudflare.ZonesTransformationsAllowedOrigins.Id {
    public var description: String { rawValue }
}

extension Cloudflare.ZonesTransformationsAllowedOrigins {
    public enum Id: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case transformationsAllowedOrigins = "transformations_allowed_origins"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesCacheRulesAegisValue: Hashable, Sendable, JSON.Coded {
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
    public struct ZonesNelValue: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}
