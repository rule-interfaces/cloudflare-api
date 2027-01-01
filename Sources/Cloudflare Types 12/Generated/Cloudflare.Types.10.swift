public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import Domain
public import IETF_RFC_3339
public import JSON
import JSON_Domain
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomHostnameResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [String]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result?

        @inline(never)
        public init(errors: [Cloudflare.Message], messages: [String], result: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [String],
            success: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl.BundleMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ubiquitous": .ubiquitous
            case "optimal": .optimal
            case "force": .force
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ubiquitous: "ubiquitous"
        case .optimal: "optimal"
        case .force: "force"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl.CertificateAuthority {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "digicert": .digicert
            case "google": .google
            case "lets_encrypt": .letsEncrypt
            case "ssl_com": .sslCom
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .digicert: "digicert"
        case .google: "google"
        case .letsEncrypt: "lets_encrypt"
        case .sslCom: "ssl_com"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "http": .http
            case "txt": .txt
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .http: "http"
        case .txt: "txt"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl.Status {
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

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl {
    public enum BundleMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ubiquitous
        case optimal
        case force
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl {
    public enum CertificateAuthority: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case digicert
        case google
        case letsEncrypt
        case sslCom
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case http
        case txt
        case email
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl {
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

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "pending": .pending
            case "active_redeploying": .activeRedeploying
            case "moved": .moved
            case "pending_deletion": .pendingDeletion
            case "deleted": .deleted
            case "pending_blocked": .pendingBlocked
            case "pending_migration": .pendingMigration
            case "pending_provisioned": .pendingProvisioned
            case "test_pending": .testPending
            case "test_active": .testActive
            case "test_active_apex": .testActiveApex
            case "test_blocked": .testBlocked
            case "test_failed": .testFailed
            case "provisioned": .provisioned
            case "blocked": .blocked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .pending: "pending"
        case .activeRedeploying: "active_redeploying"
        case .moved: "moved"
        case .pendingDeletion: "pending_deletion"
        case .deleted: "deleted"
        case .pendingBlocked: "pending_blocked"
        case .pendingMigration: "pending_migration"
        case .pendingProvisioned: "pending_provisioned"
        case .testPending: "test_pending"
        case .testActive: "test_active"
        case .testActiveApex: "test_active_apex"
        case .testBlocked: "test_blocked"
        case .testFailed: "test_failed"
        case .provisioned: "provisioned"
        case .blocked: "blocked"
        case .other(let value): value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ssl: Hashable, Sendable, JSON.Coded {
        public var bundleMethod: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl.BundleMethod?
        public var certificateAuthority: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl.CertificateAuthority?
        public var customCsrId: String?
        public var dcvDelegationRecords: [Cloudflare.TlsCertificatesAndHostnamesValidationRecord]?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hosts: [String]?
        public var id: String?
        public var issuer: String?
        public var method: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl.Method?
        public var serialNumber: String?
        public var settings: Cloudflare.TlsCertificatesAndHostnamesSslsettings?
        public var signature: String?
        public var status: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl.Status?
        public var type: String?
        public var uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var validationErrors: [Cloudflare.ValidationErrors]?
        public var validationRecords: [Cloudflare.TlsCertificatesAndHostnamesValidationRecord]?
        public var wildcard: Bool?

        public init(
            bundleMethod: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl.BundleMethod? = nil,
            certificateAuthority: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl.CertificateAuthority? = nil,
            customCsrId: String? = nil,
            dcvDelegationRecords: [Cloudflare.TlsCertificatesAndHostnamesValidationRecord]? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hosts: [String]? = nil,
            id: String? = nil,
            issuer: String? = nil,
            method: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl.Method? = nil,
            serialNumber: String? = nil,
            settings: Cloudflare.TlsCertificatesAndHostnamesSslsettings? = nil,
            signature: String? = nil,
            status: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl.Status? = nil,
            type: String? = nil,
            uploadedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            validationErrors: [Cloudflare.ValidationErrors]? = nil,
            validationRecords: [Cloudflare.TlsCertificatesAndHostnamesValidationRecord]? = nil,
            wildcard: Bool? = nil
        ) {
            self.bundleMethod = bundleMethod
            self.certificateAuthority = certificateAuthority
            self.customCsrId = customCsrId
            self.dcvDelegationRecords = dcvDelegationRecords
            self.expiresOn = expiresOn
            self.hosts = hosts
            self.id = id
            self.issuer = issuer
            self.method = method
            self.serialNumber = serialNumber
            self.settings = settings
            self.signature = signature
            self.status = status
            self.type = type
            self.uploadedOn = uploadedOn
            self.validationErrors = validationErrors
            self.validationRecords = validationRecords
            self.wildcard = wildcard
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipVerification: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var type: String?
        public var value: String?

        public init(name: String? = nil, type: String? = nil, value: String? = nil) {
            self.name = name
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipVerificationHttp: Hashable, Sendable, JSON.Coded {
        public var httpBody: String?
        public var httpUrl: String?

        public init(httpBody: String? = nil, httpUrl: String? = nil) {
            self.httpBody = httpBody
            self.httpUrl = httpUrl
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case pending
        case activeRedeploying
        case moved
        case pendingDeletion
        case deleted
        case pendingBlocked
        case pendingMigration
        case pendingProvisioned
        case testPending
        case testActive
        case testActiveApex
        case testBlocked
        case testFailed
        case provisioned
        case blocked
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var id: String
        public var ssl: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customMetadata: [String: String]?
        public var customOriginServer: String?
        public var customOriginSni: String?
        public var ownershipVerification: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.OwnershipVerification?
        public var ownershipVerificationHttp: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.OwnershipVerificationHttp?
        public var status: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Status?
        public var verificationErrors: [String]?

        public init(
            hostname: String,
            id: String,
            ssl: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Ssl? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customMetadata: [String: String]? = nil,
            customOriginServer: String? = nil,
            customOriginSni: String? = nil,
            ownershipVerification: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.OwnershipVerification? = nil,
            ownershipVerificationHttp: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.OwnershipVerificationHttp? = nil,
            status: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseSingle.Result.Status? = nil,
            verificationErrors: [String]? = nil
        ) {
            self.hostname = hostname
            self.id = id
            self.ssl = ssl
            self.createdAt = createdAt
            self.customMetadata = customMetadata
            self.customOriginServer = customOriginServer
            self.customOriginSni = customOriginSni
            self.ownershipVerification = ownershipVerification
            self.ownershipVerificationHttp = ownershipVerificationHttp
            self.status = status
            self.verificationErrors = verificationErrors
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesCustomHostnameResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [String]
        public let success: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseCollection.Success
        public var result: [Cloudflare.TlsCertificatesAndHostnamesCustomHostname]?
        public var resultInfo: Cloudflare.TlsCertificatesAndHostnamesResultInfo?

        public init(
            errors: [Cloudflare.Message],
            messages: [String],
            result: [Cloudflare.TlsCertificatesAndHostnamesCustomHostname]? = nil,
            resultInfo: Cloudflare.TlsCertificatesAndHostnamesResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [String],
            success: Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseCollection.Success,
            result: [Cloudflare.TlsCertificatesAndHostnamesCustomHostname]?,
            resultInfo: Cloudflare.TlsCertificatesAndHostnamesResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseCollection.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesCustomHostnameResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesDcvDelegationResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesDcvDelegationResponse.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesDcvDelegationResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesDcvDelegationResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesDcvDelegationResponse.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesDcvDelegationResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesDcvDelegationResponse.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesDcvDelegationResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesDcvDelegationResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var uuid: String?

        public init(uuid: String? = nil) {
            self.uuid = uuid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WafManagedRulesRuleResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: Cloudflare.WafManagedRulesRuleResponseCollection.Success
        public var result: [Cloudflare.WafManagedRulesRule]
        public var resultInfo: Cloudflare.WafManagedRulesResultInfo?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: [Cloudflare.WafManagedRulesRule], resultInfo: Cloudflare.WafManagedRulesResultInfo? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: Cloudflare.WafManagedRulesRuleResponseCollection.Success,
            result: [Cloudflare.WafManagedRulesRule],
            resultInfo: Cloudflare.WafManagedRulesResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.WafManagedRulesRuleResponseCollection.Success {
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

extension Cloudflare.WafManagedRulesRuleResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesPerHostnameSettingsResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseCollection.Result]?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            resultInfo: Cloudflare.ResultInfo? = nil,
            result: [Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseCollection.Result]? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseCollection.Result]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseCollection.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseCollection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hostname: String?
        public var status: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.TlsCertificatesAndHostnamesValue?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hostname: String? = nil,
            status: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            value: Cloudflare.TlsCertificatesAndHostnamesValue? = nil
        ) {
            self.createdAt = createdAt
            self.hostname = hostname
            self.status = status
            self.updatedAt = updatedAt
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesPerHostnameSettingsResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponse.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponse.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponse.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponse.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponse.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponse.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hostname: String?
        public var status: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.TlsCertificatesAndHostnamesValue?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hostname: String? = nil,
            status: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            value: Cloudflare.TlsCertificatesAndHostnamesValue? = nil
        ) {
            self.createdAt = createdAt
            self.hostname = hostname
            self.status = status
            self.updatedAt = updatedAt
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesPerHostnameSettingsResponseDelete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseDelete.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseDelete.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseDelete.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseDelete.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseDelete.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseDelete.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseDelete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesPerHostnameSettingsResponseDelete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var hostname: String?
        public var status: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var value: Cloudflare.TlsCertificatesAndHostnamesValue?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            hostname: String? = nil,
            status: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            value: Cloudflare.TlsCertificatesAndHostnamesValue? = nil
        ) {
            self.createdAt = createdAt
            self.hostname = hostname
            self.status = status
            self.updatedAt = updatedAt
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesKeylessResponseCollection: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesKeylessResponseCollection.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.TlsCertificatesAndHostnamesKeylessCertificate]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.TlsCertificatesAndHostnamesKeylessCertificate]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesKeylessResponseCollection.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.TlsCertificatesAndHostnamesKeylessCertificate]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesKeylessResponseCollection.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesKeylessResponseCollection {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TlsCertificatesAndHostnamesKeylessResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Success
        public var result: Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Success,
            result: Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Success {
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

extension Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Result.Status {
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

extension Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Result {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case deleted
        case other(String)
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var enabled: Bool
        public var host: Coder::Coder.Text<Domain::Domain>
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var name: String
        public var permissions: [String]
        public var port: Int64
        public var status: Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Result.Status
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
            status: Cloudflare.TlsCertificatesAndHostnamesKeylessResponseSingle.Result.Status,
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
