public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import Email
import Email_JSON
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
    public struct AbuseReportsMessage: Hashable, Sendable, JSON.Coded {
        public var message: String

        public init(message: String) {
            self.message = message
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsAppealEligibility: Hashable, Sendable, JSON.Coded {
        public var allowedTypes: [Cloudflare.AbuseReportsAppealEligibility.AllowedTypes]
        public var appealCount: Int64
        public var appealable: Bool
        public var hasAppealableMitigations: Bool
        public var hasOpenAppeal: Bool
        public var hasPendingNotice: Bool
        public var maxAppeals: Int64
        public var noticeDeadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            allowedTypes: [Cloudflare.AbuseReportsAppealEligibility.AllowedTypes],
            appealCount: Int64,
            appealable: Bool,
            hasAppealableMitigations: Bool,
            hasOpenAppeal: Bool,
            hasPendingNotice: Bool,
            maxAppeals: Int64,
            noticeDeadline: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.allowedTypes = allowedTypes
            self.appealCount = appealCount
            self.appealable = appealable
            self.hasAppealableMitigations = hasAppealableMitigations
            self.hasOpenAppeal = hasOpenAppeal
            self.hasPendingNotice = hasPendingNotice
            self.maxAppeals = maxAppeals
            self.noticeDeadline = noticeDeadline
        }
    }
}

extension Cloudflare.AbuseReportsAppealEligibility.AllowedTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "counter_notice": .counterNotice
            case "content_removed": .contentRemoved
            case "misclassified": .misclassified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .counterNotice: "counter_notice"
        case .contentRemoved: "content_removed"
        case .misclassified: "misclassified"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsAppealEligibility {
    public enum AllowedTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case counterNotice
        case contentRemoved
        case misclassified
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsMitigationAppeal: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var reason: Cloudflare.AbuseReportsMitigationAppeal.Reason

        public init(id: String, reason: Cloudflare.AbuseReportsMitigationAppeal.Reason) {
            self.id = id
            self.reason = reason
        }
    }
}

extension Cloudflare.AbuseReportsMitigationAppeal.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "removed": .removed
            case "misclassified": .misclassified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .removed: "removed"
        case .misclassified: "misclassified"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsMitigationAppeal {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case removed
        case misclassified
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsDMCACounterNotice: Hashable, Sendable, JSON.Coded {
        public var city: String
        public var country: String
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var fullName: String
        public var jurisdictionConsent: Bool
        public var perjuryAttestation: Bool
        public var phoneNumber: String
        public var signature: String
        public var state: String
        public var streetAddress: String
        public var urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]
        public var zipCode: String
        public var company: String?
        public var counterNoticeResponse: String?

        public init(
            city: String,
            country: String,
            email: Coder::Coder.Text<Email::Email.Address>,
            fullName: String,
            jurisdictionConsent: Bool,
            perjuryAttestation: Bool,
            phoneNumber: String,
            signature: String,
            state: String,
            streetAddress: String,
            urls: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
            zipCode: String,
            company: String? = nil,
            counterNoticeResponse: String? = nil
        ) {
            self.city = city
            self.country = country
            self.email = email
            self.fullName = fullName
            self.jurisdictionConsent = jurisdictionConsent
            self.perjuryAttestation = perjuryAttestation
            self.phoneNumber = phoneNumber
            self.signature = signature
            self.state = state
            self.streetAddress = streetAddress
            self.urls = urls
            self.zipCode = zipCode
            self.company = company
            self.counterNoticeResponse = counterNoticeResponse
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsMitigationListItem: Hashable, Sendable, JSON.Coded {
        public var effectiveDate: String
        public var entityId: String
        public var entityType: Cloudflare.AbuseReportsMitigationListItem.EntityType
        public var id: String
        public var status: Cloudflare.AbuseReportsMitigationListItem.Status
        public var type: String
        public var scheduledRemovalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            effectiveDate: String,
            entityId: String,
            entityType: Cloudflare.AbuseReportsMitigationListItem.EntityType,
            id: String,
            status: Cloudflare.AbuseReportsMitigationListItem.Status,
            type: String,
            scheduledRemovalDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.effectiveDate = effectiveDate
            self.entityId = entityId
            self.entityType = entityType
            self.id = id
            self.status = status
            self.type = type
            self.scheduledRemovalDate = scheduledRemovalDate
        }
    }
}

extension Cloudflare.AbuseReportsMitigationListItem.EntityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "url_pattern": .urlPattern
            case "account": .account
            case "zone": .zone
            case "domain": .domain
            case "workers_script": .workersScript
            case "custom_expression": .customExpression
            case "r2_bucket": .r2Bucket
            case "r2_object": .r2Object
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .urlPattern: "url_pattern"
        case .account: "account"
        case .zone: "zone"
        case .domain: "domain"
        case .workersScript: "workers_script"
        case .customExpression: "custom_expression"
        case .r2Bucket: "r2_bucket"
        case .r2Object: "r2_object"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsMitigationListItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "active": .active
            case "in_review": .inReview
            case "cancelled": .cancelled
            case "removed": .removed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .active: "active"
        case .inReview: "in_review"
        case .cancelled: "cancelled"
        case .removed: "removed"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsMitigationListItem {
    public enum EntityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case urlPattern
        case account
        case zone
        case domain
        case workersScript
        case customExpression
        case r2Bucket
        case r2Object
        case other(String)
    }
}

extension Cloudflare.AbuseReportsMitigationListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case active
        case inReview
        case cancelled
        case removed
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsErrorMessage: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var code: Cloudflare.AbuseReportsErrorMessage.Code?

        public init(message: String, code: Cloudflare.AbuseReportsErrorMessage.Code? = nil) {
            self.message = message
            self.code = code
        }
    }
}

extension Cloudflare.AbuseReportsErrorMessage.Code {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AbuseReportsErrorMessage {
    public enum Code: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessEmptyResponse2: Hashable, Sendable, JSON.Coded {
        public var result: JSON?
        public var success: Bool?

        public init(result: JSON? = nil, success: Bool? = nil) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSettings: Hashable, Sendable, JSON.Coded {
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
    public struct AccessSession: Hashable, Sendable, JSON.Coded {
        public var attemptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var environment: Cloudflare.AccessSession.Environment
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var idpId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var idpName: String
        public var loggedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var outcome: Cloudflare.AccessSession.Outcome
        public var payload: JSON
        public var rayId: String?
        public var userEmail: String?
        public var userName: String?

        public init(
            attemptId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            environment: Cloudflare.AccessSession.Environment,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            idpId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            idpName: String,
            loggedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            outcome: Cloudflare.AccessSession.Outcome,
            payload: JSON,
            rayId: String? = nil,
            userEmail: String? = nil,
            userName: String? = nil
        ) {
            self.attemptId = attemptId
            self.environment = environment
            self.id = id
            self.idpId = idpId
            self.idpName = idpName
            self.loggedAt = loggedAt
            self.outcome = outcome
            self.payload = payload
            self.rayId = rayId
            self.userEmail = userEmail
            self.userName = userName
        }
    }
}

extension Cloudflare.AccessSession.Environment {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "test": .test
            case "prod": .prod
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .test: "test"
        case .prod: "prod"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessSession.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "failed": .failed
            case "degraded": .degraded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .failed: "failed"
        case .degraded: "degraded"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessSession {
    public enum Environment: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case test
        case prod
        case other(String)
    }
}

extension Cloudflare.AccessSession {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case failed
        case degraded
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessEmptyResponse: Hashable, Sendable, JSON.Coded {
        public var result: Bool?
        public var success: Bool?

        public init(result: Bool? = nil, success: Bool? = nil) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessLoginDesign: Hashable, Sendable, JSON.Coded {
        public var backgroundColor: String?
        public var footerText: String?
        public var headerText: String?
        public var logoPath: String?
        public var textColor: String?

        public init(backgroundColor: String? = nil, footerText: String? = nil, headerText: String? = nil, logoPath: String? = nil, textColor: String? = nil) {
            self.backgroundColor = backgroundColor
            self.footerText = footerText
            self.headerText = headerText
            self.logoPath = logoPath
            self.textColor = textColor
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessOrgMfaConfig: Hashable, Sendable, JSON.Coded {
        public var allowedAuthenticators: [Cloudflare.AccessOrgMfaConfig.AllowedAuthenticators]?
        public var amrMatchingSessionDuration: String?
        public var requiredAaguids: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var sessionDuration: String?

        public init(
            allowedAuthenticators: [Cloudflare.AccessOrgMfaConfig.AllowedAuthenticators]? = nil,
            amrMatchingSessionDuration: String? = nil,
            requiredAaguids: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            sessionDuration: String? = nil
        ) {
            self.allowedAuthenticators = allowedAuthenticators
            self.amrMatchingSessionDuration = amrMatchingSessionDuration
            self.requiredAaguids = requiredAaguids
            self.sessionDuration = sessionDuration
        }
    }
}

extension Cloudflare.AccessOrgMfaConfig.AllowedAuthenticators {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "totp": .totp
            case "biometrics": .biometrics
            case "security_key": .securityKey
            case "piv_key": .pivKey
            case "ssh_fido2_key": .sshFido2Key
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .totp: "totp"
        case .biometrics: "biometrics"
        case .securityKey: "security_key"
        case .pivKey: "piv_key"
        case .sshFido2Key: "ssh_fido2_key"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessOrgMfaConfig {
    public enum AllowedAuthenticators: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case totp
        case biometrics
        case securityKey
        case pivKey
        case sshFido2Key
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessMfaPivKeyRequirements: Hashable, Sendable, JSON.Coded {
        public var pinPolicy: Cloudflare.AccessMfaPivKeyRequirements.PinPolicy?
        public var requireFipsDevice: Bool?
        public var sshKeySize: [Int64]?
        public var sshKeyType: [Cloudflare.AccessMfaPivKeyRequirements.SshKeyType]?
        public var touchPolicy: Cloudflare.AccessMfaPivKeyRequirements.TouchPolicy?

        public init(
            pinPolicy: Cloudflare.AccessMfaPivKeyRequirements.PinPolicy? = nil,
            requireFipsDevice: Bool? = nil,
            sshKeySize: [Int64]? = nil,
            sshKeyType: [Cloudflare.AccessMfaPivKeyRequirements.SshKeyType]? = nil,
            touchPolicy: Cloudflare.AccessMfaPivKeyRequirements.TouchPolicy? = nil
        ) {
            self.pinPolicy = pinPolicy
            self.requireFipsDevice = requireFipsDevice
            self.sshKeySize = sshKeySize
            self.sshKeyType = sshKeyType
            self.touchPolicy = touchPolicy
        }
    }
}

extension Cloudflare.AccessMfaPivKeyRequirements.PinPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "never": .never
            case "once": .once
            case "always": .always
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .never: "never"
        case .once: "once"
        case .always: "always"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessMfaPivKeyRequirements.SshKeyType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ecdsa": .ecdsa
            case "ed25519": .ed25519
            case "rsa": .rsa
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ecdsa: "ecdsa"
        case .ed25519: "ed25519"
        case .rsa: "rsa"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessMfaPivKeyRequirements.TouchPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "never": .never
            case "always": .always
            case "cached": .cached
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .never: "never"
        case .always: "always"
        case .cached: "cached"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessMfaPivKeyRequirements {
    public enum PinPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case once
        case always
        case other(String)
    }
}

extension Cloudflare.AccessMfaPivKeyRequirements {
    public enum SshKeyType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ecdsa
        case ed25519
        case rsa
        case other(String)
    }
}

extension Cloudflare.AccessMfaPivKeyRequirements {
    public enum TouchPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case never
        case always
        case cached
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessServiceTokenInactivity: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.AccessServiceTokenInactivity.Action
        public var enabled: Bool
        public var inactivityThresholdDays: Int64

        public init(action: Cloudflare.AccessServiceTokenInactivity.Action, enabled: Bool, inactivityThresholdDays: Int64) {
            self.action = action
            self.enabled = enabled
            self.inactivityThresholdDays = inactivityThresholdDays
        }
    }
}

extension Cloudflare.AccessServiceTokenInactivity.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disable": .disable
            case "delete": .delete
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disable: "disable"
        case .delete: "delete"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessServiceTokenInactivity {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disable
        case delete
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCustomPages: Hashable, Sendable, JSON.Coded {
        public var forbidden: String?
        public var identityDenied: String?

        public init(forbidden: String? = nil, identityDenied: String? = nil) {
            self.forbidden = forbidden
            self.identityDenied = identityDenied
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessApprovalGroup: Hashable, Sendable, JSON.Coded {
        public var approvalsNeeded: Int64
        public var emailAddresses: [String]?
        public var emailListUuid: String?

        public init(approvalsNeeded: Int64, emailAddresses: [String]? = nil, emailListUuid: String? = nil) {
            self.approvalsNeeded = approvalsNeeded
            self.emailAddresses = emailAddresses
            self.emailListUuid = emailListUuid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessMfaConfig: Hashable, Sendable, JSON.Coded {
        public var allowedAuthenticators: [Cloudflare.AccessMfaConfig.AllowedAuthenticators]?
        public var mfaDisabled: Bool?
        public var sessionDuration: String?

        public init(allowedAuthenticators: [Cloudflare.AccessMfaConfig.AllowedAuthenticators]? = nil, mfaDisabled: Bool? = nil, sessionDuration: String? = nil) {
            self.allowedAuthenticators = allowedAuthenticators
            self.mfaDisabled = mfaDisabled
            self.sessionDuration = sessionDuration
        }
    }
}

extension Cloudflare.AccessMfaConfig.AllowedAuthenticators {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "totp": .totp
            case "biometrics": .biometrics
            case "security_key": .securityKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .totp: "totp"
        case .biometrics: "biometrics"
        case .securityKey: "security_key"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessMfaConfig {
    public enum AllowedAuthenticators: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case totp
        case biometrics
        case securityKey
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSeat: Hashable, Sendable, JSON.Coded {
        public var accessSeat: Bool
        public var gatewaySeat: Bool
        public var seatUid: String

        public init(accessSeat: Bool, gatewaySeat: Bool, seatUid: String) {
            self.accessSeat = accessSeat
            self.gatewaySeat = gatewaySeat
            self.seatUid = seatUid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimEmail: Hashable, Sendable, JSON.Coded {
        public var primary: Bool?
        public var type: String?
        public var value: String?

        public init(primary: Bool? = nil, type: String? = nil, value: String? = nil) {
            self.primary = primary
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimMeta: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastModified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        @Named("resourceType")
        public var resourceType: String?
        public var version: String?

        public init(
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            resourceType: String? = nil,
            version: String? = nil
        ) {
            self.created = created
            self.lastModified = lastModified
            self.location = location
            self.resourceType = resourceType
            self.version = version
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimName: Hashable, Sendable, JSON.Coded {
        @Named("familyName")
        public var familyName: String?
        public var formatted: String?
        @Named("givenName")
        public var givenName: String?
        @Named("honorificPrefix")
        public var honorificPrefix: String?
        @Named("honorificSuffix")
        public var honorificSuffix: String?
        @Named("middleName")
        public var middleName: String?

        public init(familyName: String? = nil, formatted: String? = nil, givenName: String? = nil, honorificPrefix: String? = nil, honorificSuffix: String? = nil, middleName: String? = nil) {
            self.familyName = familyName
            self.formatted = formatted
            self.givenName = givenName
            self.honorificPrefix = honorificPrefix
            self.honorificSuffix = honorificSuffix
            self.middleName = middleName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingAddressMapsMembershipRequest: Hashable, Sendable, JSON.Coded {
        public var identifier: String?
        public var kind: Cloudflare.AddressingAddressMapsMembershipRequest.Kind?

        public init(identifier: String? = nil, kind: Cloudflare.AddressingAddressMapsMembershipRequest.Kind? = nil) {
            self.identifier = identifier
            self.kind = kind
        }
    }
}

extension Cloudflare.AddressingAddressMapsMembershipRequest.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "zone": .zone
            case "account": .account
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .zone: "zone"
        case .account: "account"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AddressingAddressMapsMembershipRequest {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zone
        case account
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigDeleteGatewayLogsReply: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigConfigPatchGatewayLogReply: Hashable, Sendable, JSON.Coded {
        public var result: JSON
        public var success: Bool

        public init(result: JSON, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare {
    public enum Action: Hashable, Sendable, JSON.Coded {
        indirect case noLimit(Cloudflare.Action.NoLimit)
        indirect case block(Cloudflare.Action.Block)
        indirect case limit(Cloudflare.Action.Limit)
        case other(JSON)
    }
}

extension Cloudflare.Action.NoLimit.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Action.NoLimit {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case noLimit = "no-limit"
    }
}

extension Cloudflare.Action.Block.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Action.Block {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case block
    }
}

extension Cloudflare.Action.Limit.Period {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "monthly": .monthly
            case "weekly": .weekly
            case "daily": .daily
            case "hourly": .hourly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .monthly: "monthly"
        case .weekly: "weekly"
        case .daily: "daily"
        case .hourly: "hourly"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Action.Limit.Technique {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "fixed": .fixed
            case "sliding": .sliding
            case "named-interval": .namedInterval
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fixed: "fixed"
        case .sliding: "sliding"
        case .namedInterval: "named-interval"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Action.Limit.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.Action.Limit {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Alerts: Hashable, Sendable, JSON.Coded {
        public var percentage: Int64

        public init(percentage: Int64) {
            self.percentage = percentage
        }
    }
}

extension Cloudflare.Action.Limit {
    public enum Period: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case monthly
        case weekly
        case daily
        case hourly
        case other(String)
    }
}

extension Cloudflare.Action.Limit {
    public enum Technique: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fixed
        case sliding
        case namedInterval
        case other(String)
    }
}

extension Cloudflare.Action.Limit {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case limit
    }
}

extension Cloudflare.Action {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("limit") { return .limit(try Cloudflare.Action.Limit.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("no-limit") { return .noLimit(try Cloudflare.Action.NoLimit.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("block") { return .block(try Cloudflare.Action.Block.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .noLimit(let value): try Cloudflare.Action.NoLimit.coder.json(value)
                case .block(let value): try Cloudflare.Action.Block.coder.json(value)
                case .limit(let value): try Cloudflare.Action.Limit.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NoLimit: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.Action.NoLimit.TypeValue

        public init() {
            self.type = .noLimit
        }

        private init(type: Cloudflare.Action.NoLimit.TypeValue) {
            self.type = type
        }
    }
}

extension Cloudflare.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Block: Hashable, Sendable, JSON.Coded {
        public let type: Cloudflare.Action.Block.TypeValue
        public var except: Bool?

        public init(except: Bool? = nil) {
            self.except = except
            self.type = .block
        }

        private init(type: Cloudflare.Action.Block.TypeValue, except: Bool?) {
            self.type = type
            self.except = except
        }
    }
}

extension Cloudflare.Action {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Limit: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public var technique: Cloudflare.Action.Limit.Technique
        public let type: Cloudflare.Action.Limit.TypeValue
        public var alerts: [Cloudflare.Action.Limit.Alerts]?
        public var period: Cloudflare.Action.Limit.Period?
        public var window: Int64?

        public init(
            amount: Double,
            technique: Cloudflare.Action.Limit.Technique,
            alerts: [Cloudflare.Action.Limit.Alerts]? = nil,
            period: Cloudflare.Action.Limit.Period? = nil,
            window: Int64? = nil
        ) {
            self.amount = amount
            self.technique = technique
            self.alerts = alerts
            self.period = period
            self.window = window
            self.type = .limit
        }

        private init(
            amount: Double,
            technique: Cloudflare.Action.Limit.Technique,
            type: Cloudflare.Action.Limit.TypeValue,
            alerts: [Cloudflare.Action.Limit.Alerts]?,
            period: Cloudflare.Action.Limit.Period?,
            window: Int64?
        ) {
            self.amount = amount
            self.technique = technique
            self.type = type
            self.alerts = alerts
            self.period = period
            self.window = window
        }
    }
}
