public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessResponses: Hashable, Sendable, JSON.Coded {
        public var cfResourceId: String?
        public var errorDescription: String?
        public var idpId: String?
        public var idpResourceId: String?
        public var loggedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var requestBody: String?
        public var requestMethod: String?
        public var resourceGroupName: String?
        public var resourceType: String?
        public var resourceUserEmail: Coder::Coder.Text<Email::Email.Address>?
        public var status: String?

        public init(
            cfResourceId: String? = nil,
            errorDescription: String? = nil,
            idpId: String? = nil,
            idpResourceId: String? = nil,
            loggedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            requestBody: String? = nil,
            requestMethod: String? = nil,
            resourceGroupName: String? = nil,
            resourceType: String? = nil,
            resourceUserEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            status: String? = nil
        ) {
            self.cfResourceId = cfResourceId
            self.errorDescription = errorDescription
            self.idpId = idpId
            self.idpResourceId = idpResourceId
            self.loggedAt = loggedAt
            self.requestBody = requestBody
            self.requestMethod = requestMethod
            self.resourceGroupName = resourceGroupName
            self.resourceType = resourceType
            self.resourceUserEmail = resourceUserEmail
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessConnectionRulesRdp: Hashable, Sendable, JSON.Coded {
        public var allowedClipboardLocalToRemoteFormats: [Cloudflare.AccessConnectionRulesRdp.AllowedClipboardLocalToRemoteFormats]?
        public var allowedClipboardRemoteToLocalFormats: [Cloudflare.AccessConnectionRulesRdp.AllowedClipboardRemoteToLocalFormats]?

        public init(
            allowedClipboardLocalToRemoteFormats: [Cloudflare.AccessConnectionRulesRdp.AllowedClipboardLocalToRemoteFormats]? = nil,
            allowedClipboardRemoteToLocalFormats: [Cloudflare.AccessConnectionRulesRdp.AllowedClipboardRemoteToLocalFormats]? = nil
        ) {
            self.allowedClipboardLocalToRemoteFormats = allowedClipboardLocalToRemoteFormats
            self.allowedClipboardRemoteToLocalFormats = allowedClipboardRemoteToLocalFormats
        }
    }
}

extension Cloudflare.AccessConnectionRulesRdp.AllowedClipboardLocalToRemoteFormats {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "file": .file
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .file: "file"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessConnectionRulesRdp.AllowedClipboardRemoteToLocalFormats {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "file": .file
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .file: "file"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessConnectionRulesRdp {
    public enum AllowedClipboardLocalToRemoteFormats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case file
        case other(String)
    }
}

extension Cloudflare.AccessConnectionRulesRdp {
    public enum AllowedClipboardRemoteToLocalFormats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case file
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPolicyUsers: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var id: String?
        public var name: String?
        public var status: Cloudflare.AccessPolicyUsers.Status?

        public init(email: Coder::Coder.Text<Email::Email.Address>? = nil, id: String? = nil, name: String? = nil, status: Cloudflare.AccessPolicyUsers.Status? = nil) {
            self.email = email
            self.id = id
            self.name = name
            self.status = status
        }
    }
}

extension Cloudflare.AccessPolicyUsers.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "approved": .approved
            case "blocked": .blocked
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .approved: "approved"
        case .blocked: "blocked"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessPolicyUsers {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case approved
        case blocked
        case error
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSeats: Hashable, Sendable, JSON.Coded {
        public var accessSeat: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var gatewaySeat: Bool?
        public var seatUid: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accessSeat: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            gatewaySeat: Bool? = nil,
            seatUid: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accessSeat = accessSeat
            self.createdAt = createdAt
            self.gatewaySeat = gatewaySeat
            self.seatUid = seatUid
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessServiceTokens: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var duration: String?
        public var enabled: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var leakReportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var leakReportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var leakReporter: String?
        public var name: String?
        public var tags: [String: String]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            clientId: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            duration: String? = nil,
            enabled: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastSeenAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            leakReportUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            leakReportedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            leakReporter: String? = nil,
            name: String? = nil,
            tags: [String: String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.clientId = clientId
            self.createdAt = createdAt
            self.duration = duration
            self.enabled = enabled
            self.expiresAt = expiresAt
            self.id = id
            self.lastSeenAt = lastSeenAt
            self.leakReportUrl = leakReportUrl
            self.leakReportedAt = leakReportedAt
            self.leakReporter = leakReporter
            self.name = name
            self.tags = tags
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessTag: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var appCount: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(name: String, appCount: Int64? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.name = name
            self.appCount = appCount
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessUserPopulation: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var name: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, name: String, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.createdAt = createdAt
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessDeviceSession: Hashable, Sendable, JSON.Coded {
        public var lastAuthenticated: Double?

        public init(lastAuthenticated: Double? = nil) {
            self.lastAuthenticated = lastAuthenticated
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGeo: Hashable, Sendable, JSON.Coded {
        public var country: String?

        public init(country: String? = nil) {
            self.country = country
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessUsers2: Hashable, Sendable, JSON.Coded {
        public var accessSeat: Bool?
        public var activeDeviceCount: Double?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var gatewaySeat: Bool?
        public var id: String?
        public var lastSuccessfulLogin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var seatUid: String?
        public var uid: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accessSeat: Bool? = nil,
            activeDeviceCount: Double? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            gatewaySeat: Bool? = nil,
            id: String? = nil,
            lastSuccessfulLogin: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            seatUid: String? = nil,
            uid: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accessSeat = accessSeat
            self.activeDeviceCount = activeDeviceCount
            self.createdAt = createdAt
            self.email = email
            self.gatewaySeat = gatewaySeat
            self.id = id
            self.lastSuccessfulLogin = lastSuccessfulLogin
            self.name = name
            self.seatUid = seatUid
            self.uid = uid
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingAddressMaps: Hashable, Sendable, JSON.Coded {
        public var canDelete: Bool?
        public var canModifyIps: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var defaultSni: String?
        public var description: String?
        public var enabled: Bool?
        public var id: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            canDelete: Bool? = nil,
            canModifyIps: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            defaultSni: String? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            id: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.canDelete = canDelete
            self.canModifyIps = canModifyIps
            self.createdAt = createdAt
            self.defaultSni = defaultSni
            self.description = description
            self.enabled = enabled
            self.id = id
            self.modifiedAt = modifiedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingAddressMapsIp: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ip: String?

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, ip: String? = nil) {
            self.createdAt = createdAt
            self.ip = ip
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingAddressMapsMembership: Hashable, Sendable, JSON.Coded {
        public var canDelete: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var identifier: String?
        public var kind: Cloudflare.AddressingAddressMapsMembership.Kind?

        public init(canDelete: Bool? = nil, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, identifier: String? = nil, kind: Cloudflare.AddressingAddressMapsMembership.Kind? = nil) {
            self.canDelete = canDelete
            self.createdAt = createdAt
            self.identifier = identifier
            self.kind = kind
        }
    }
}

extension Cloudflare.AddressingAddressMapsMembership.Kind {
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

extension Cloudflare.AddressingAddressMapsMembership {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case zone
        case account
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingLease: Hashable, Sendable, JSON.Coded {
        public var activeFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var cidrs: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ownerId: String?
        public var purpose: String?

        public init(
            activeFrom: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            cidrs: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ownerId: String? = nil,
            purpose: String? = nil
        ) {
            self.activeFrom = activeFrom
            self.cidrs = cidrs
            self.createdAt = createdAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.ownerId = ownerId
            self.purpose = purpose
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingLoaDocument: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var autoGenerated: Bool?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var filename: String?
        public var id: String?
        public var sizeBytes: Int64?
        public var verified: Bool?
        public var verifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accountId: String? = nil,
            autoGenerated: Bool? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            filename: String? = nil,
            id: String? = nil,
            sizeBytes: Int64? = nil,
            verified: Bool? = nil,
            verifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accountId = accountId
            self.autoGenerated = autoGenerated
            self.created = created
            self.filename = filename
            self.id = id
            self.sizeBytes = sizeBytes
            self.verified = verified
            self.verifiedAt = verifiedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingProvisioning: Hashable, Sendable, JSON.Coded {
        public var state: Cloudflare.AddressingProvisioning.State?

        public init(state: Cloudflare.AddressingProvisioning.State? = nil) {
            self.state = state
        }
    }
}

extension Cloudflare.AddressingProvisioning.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "provisioning": .provisioning
            case "active": .active
            case "magic_transit_route_missing": .magicTransitRouteMissing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioning: "provisioning"
        case .active: "active"
        case .magicTransitRouteMissing: "magic_transit_route_missing"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AddressingProvisioning {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case active
        case magicTransitRouteMissing
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingIpamDelegations: Hashable, Sendable, JSON.Coded {
        public var cidr: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var delegatedAccountId: String?
        public var id: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var parentPrefixId: String?

        public init(
            cidr: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            delegatedAccountId: String? = nil,
            id: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            parentPrefixId: String? = nil
        ) {
            self.cidr = cidr
            self.createdAt = createdAt
            self.delegatedAccountId = delegatedAccountId
            self.id = id
            self.modifiedAt = modifiedAt
            self.parentPrefixId = parentPrefixId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingIpamPrefixes: Hashable, Sendable, JSON.Coded {
        public var accountId: String?
        public var advertised: Bool?
        public var advertisedModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var approved: String?
        public var asn: Int64?
        public var asnOwnershipValidationState: Cloudflare.AddressingIpamPrefixes.AsnOwnershipValidationState?
        public var aspaValidationState: Cloudflare.AddressingIpamPrefixes.AspaValidationState?
        public var cidr: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var delegateLoaCreation: Bool?
        public var description: String?
        public var id: String?
        public var irrValidationState: String?
        public var loaDocumentId: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var onDemandEnabled: Bool?
        public var onDemandLocked: Bool?
        public var ownershipValidationState: String?
        public var ownershipValidationToken: String?
        public var rpkiValidationState: String?

        public init(
            accountId: String? = nil,
            advertised: Bool? = nil,
            advertisedModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            approved: String? = nil,
            asn: Int64? = nil,
            asnOwnershipValidationState: Cloudflare.AddressingIpamPrefixes.AsnOwnershipValidationState? = nil,
            aspaValidationState: Cloudflare.AddressingIpamPrefixes.AspaValidationState? = nil,
            cidr: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            delegateLoaCreation: Bool? = nil,
            description: String? = nil,
            id: String? = nil,
            irrValidationState: String? = nil,
            loaDocumentId: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            onDemandEnabled: Bool? = nil,
            onDemandLocked: Bool? = nil,
            ownershipValidationState: String? = nil,
            ownershipValidationToken: String? = nil,
            rpkiValidationState: String? = nil
        ) {
            self.accountId = accountId
            self.advertised = advertised
            self.advertisedModifiedAt = advertisedModifiedAt
            self.approved = approved
            self.asn = asn
            self.asnOwnershipValidationState = asnOwnershipValidationState
            self.aspaValidationState = aspaValidationState
            self.cidr = cidr
            self.createdAt = createdAt
            self.delegateLoaCreation = delegateLoaCreation
            self.description = description
            self.id = id
            self.irrValidationState = irrValidationState
            self.loaDocumentId = loaDocumentId
            self.modifiedAt = modifiedAt
            self.onDemandEnabled = onDemandEnabled
            self.onDemandLocked = onDemandLocked
            self.ownershipValidationState = ownershipValidationState
            self.ownershipValidationToken = ownershipValidationToken
            self.rpkiValidationState = rpkiValidationState
        }
    }
}

extension Cloudflare.AddressingIpamPrefixes.AsnOwnershipValidationState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "valid": .valid
            case "missing": .missing
            case "invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .valid: "valid"
        case .missing: "missing"
        case .invalid: "invalid"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AddressingIpamPrefixes.AspaValidationState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "valid": .valid
            case "invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .valid: "valid"
        case .invalid: "invalid"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AddressingIpamPrefixes {
    public enum AsnOwnershipValidationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case valid
        case missing
        case invalid
        case other(String)
    }
}

extension Cloudflare.AddressingIpamPrefixes {
    public enum AspaValidationState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case valid
        case invalid
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetCreditBalanceResult: Hashable, Sendable, JSON.Coded {
        public var balance: Double
        public var hasDefaultPaymentMethod: Bool
        public var topupConfig: Cloudflare.AigBillingGetCreditBalanceResult.TopupConfig
        public var firstTopupSuccess: Bool?
        public var paymentMethod: Cloudflare.AigBillingGetCreditBalanceResult.PaymentMethod?

        public init(
            balance: Double,
            hasDefaultPaymentMethod: Bool,
            topupConfig: Cloudflare.AigBillingGetCreditBalanceResult.TopupConfig,
            firstTopupSuccess: Bool? = nil,
            paymentMethod: Cloudflare.AigBillingGetCreditBalanceResult.PaymentMethod? = nil
        ) {
            self.balance = balance
            self.hasDefaultPaymentMethod = hasDefaultPaymentMethod
            self.topupConfig = topupConfig
            self.firstTopupSuccess = firstTopupSuccess
            self.paymentMethod = paymentMethod
        }
    }
}

extension Cloudflare.AigBillingGetCreditBalanceResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PaymentMethod: Hashable, Sendable, JSON.Coded {
        public var brand: String?
        public var last4: String?

        public init(brand: String? = nil, last4: String? = nil) {
            self.brand = brand
            self.last4 = last4
        }
    }
}

extension Cloudflare.AigBillingGetCreditBalanceResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopupConfig: Hashable, Sendable, JSON.Coded {
        public var amount: Double?
        @Named("disabledReason")
        public var disabledReason: String?
        public var error: String?
        @Named("lastFailedAt")
        public var lastFailedAt: Double?
        public var threshold: Double?

        public init(amount: Double? = nil, disabledReason: String? = nil, error: String? = nil, lastFailedAt: Double? = nil, threshold: Double? = nil) {
            self.amount = amount
            self.disabledReason = disabledReason
            self.error = error
            self.lastFailedAt = lastFailedAt
            self.threshold = threshold
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetInvoicePreviewResult: Hashable, Sendable, JSON.Coded {
        public var amountDue: Double
        public var amountPaid: Double
        public var amountRemaining: Double
        public var currency: String
        public var id: String
        public var invoiceLines: [Cloudflare.AigBillingGetInvoicePreviewResult.InvoiceLines]
        public var periodEnd: Double
        public var periodStart: Double
        public var status: Cloudflare.AigBillingGetInvoicePreviewResult.Status

        public init(
            amountDue: Double,
            amountPaid: Double,
            amountRemaining: Double,
            currency: String,
            id: String,
            invoiceLines: [Cloudflare.AigBillingGetInvoicePreviewResult.InvoiceLines],
            periodEnd: Double,
            periodStart: Double,
            status: Cloudflare.AigBillingGetInvoicePreviewResult.Status
        ) {
            self.amountDue = amountDue
            self.amountPaid = amountPaid
            self.amountRemaining = amountRemaining
            self.currency = currency
            self.id = id
            self.invoiceLines = invoiceLines
            self.periodEnd = periodEnd
            self.periodStart = periodStart
            self.status = status
        }
    }
}

extension Cloudflare.AigBillingGetInvoicePreviewResult.InvoiceLines {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Period: Hashable, Sendable, JSON.Coded {
        public var end: Double
        public var start: Double

        public init(end: Double, start: Double) {
            self.end = end
            self.start = start
        }
    }
}

extension Cloudflare.AigBillingGetInvoicePreviewResult.InvoiceLines {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PretaxCreditAmounts: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public var type: String
        public var creditBalanceTransaction: String?
        public var discount: String?

        public init(amount: Double, type: String, creditBalanceTransaction: String? = nil, discount: String? = nil) {
            self.amount = amount
            self.type = type
            self.creditBalanceTransaction = creditBalanceTransaction
            self.discount = discount
        }
    }
}

extension Cloudflare.AigBillingGetInvoicePreviewResult.InvoiceLines {
    @Coded(keys: .snake)
    public struct Pricing: Hashable, Sendable, JSON.Coded {
        public var unitAmountDecimal: String?

        public init(unitAmountDecimal: String? = nil) {
            self.unitAmountDecimal = unitAmountDecimal
        }
    }
}

extension Cloudflare.AigBillingGetInvoicePreviewResult.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "open": .open
            case "paid": .paid
            case "uncollectible": .uncollectible
            case "void": .void
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .open: "open"
        case .paid: "paid"
        case .uncollectible: "uncollectible"
        case .void: "void"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AigBillingGetInvoicePreviewResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvoiceLines: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public var currency: String
        public var period: Cloudflare.AigBillingGetInvoicePreviewResult.InvoiceLines.Period
        public var pricing: Cloudflare.AigBillingGetInvoicePreviewResult.InvoiceLines.Pricing
        public var quantity: Double
        public var description: String?
        public var pretaxCreditAmounts: [Cloudflare.AigBillingGetInvoicePreviewResult.InvoiceLines.PretaxCreditAmounts]?

        public init(
            amount: Double,
            currency: String,
            period: Cloudflare.AigBillingGetInvoicePreviewResult.InvoiceLines.Period,
            pricing: Cloudflare.AigBillingGetInvoicePreviewResult.InvoiceLines.Pricing,
            quantity: Double,
            description: String? = nil,
            pretaxCreditAmounts: [Cloudflare.AigBillingGetInvoicePreviewResult.InvoiceLines.PretaxCreditAmounts]? = nil
        ) {
            self.amount = amount
            self.currency = currency
            self.period = period
            self.pricing = pricing
            self.quantity = quantity
            self.description = description
            self.pretaxCreditAmounts = pretaxCreditAmounts
        }
    }
}

extension Cloudflare.AigBillingGetInvoicePreviewResult {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case open
        case paid
        case uncollectible
        case void
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetSpendingLimitResult: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AigBillingGetSpendingLimitResult.Config
        public var enabled: Bool

        public init(config: Cloudflare.AigBillingGetSpendingLimitResult.Config, enabled: Bool) {
            self.config = config
            self.enabled = enabled
        }
    }
}

extension Cloudflare.AigBillingGetSpendingLimitResult {
    @Coded(keys: .snake)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var amount: Double?
        public var duration: String?
        public var strategy: String?

        public init(amount: Double? = nil, duration: String? = nil, strategy: String? = nil) {
            self.amount = amount
            self.duration = duration
            self.strategy = strategy
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetTopupConfigResult: Hashable, Sendable, JSON.Coded {
        public var amount: Double?
        @Named("disabledReason")
        public var disabledReason: String?
        public var error: String?
        @Named("lastFailedAt")
        public var lastFailedAt: Double?
        public var threshold: Double?

        public init(amount: Double? = nil, disabledReason: String? = nil, error: String? = nil, lastFailedAt: Double? = nil, threshold: Double? = nil) {
            self.amount = amount
            self.disabledReason = disabledReason
            self.error = error
            self.lastFailedAt = lastFailedAt
            self.threshold = threshold
        }
    }
}

extension Cloudflare {
    public enum AigBillingSetTopupConfigResult: Hashable, Sendable, JSON.Coded {
        indirect case object(Cloudflare.AigBillingSetTopupConfigResult.Object)
        indirect case configured(Cloudflare.AigBillingSetTopupConfigResult.Configured)
        indirect case requiresAction(Cloudflare.AigBillingSetTopupConfigResult.RequiresAction)
        case other(JSON)
    }
}

extension Cloudflare.AigBillingSetTopupConfigResult.Configured.Status {
    public var description: String { rawValue }
}

extension Cloudflare.AigBillingSetTopupConfigResult.Configured {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case configured
    }
}

extension Cloudflare.AigBillingSetTopupConfigResult.RequiresAction.Status {
    public var description: String { rawValue }
}

extension Cloudflare.AigBillingSetTopupConfigResult.RequiresAction {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case requiresAction = "requires_action"
    }
}

extension Cloudflare.AigBillingSetTopupConfigResult {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["status"] == .string("requires_action") { return .requiresAction(try Cloudflare.AigBillingSetTopupConfigResult.RequiresAction.coder.parse(json: json)) }
                if json.isObject && json["status"] == .string("configured") { return .configured(try Cloudflare.AigBillingSetTopupConfigResult.Configured.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["threshold", "amount"]) { return .object(try Cloudflare.AigBillingSetTopupConfigResult.Object.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try Cloudflare.AigBillingSetTopupConfigResult.Object.coder.json(value)
                case .configured(let value): try Cloudflare.AigBillingSetTopupConfigResult.Configured.coder.json(value)
                case .requiresAction(let value): try Cloudflare.AigBillingSetTopupConfigResult.RequiresAction.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AigBillingSetTopupConfigResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public var threshold: Double

        public init(amount: Double, threshold: Double) {
            self.amount = amount
            self.threshold = threshold
        }
    }
}

extension Cloudflare.AigBillingSetTopupConfigResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Configured: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public let status: Cloudflare.AigBillingSetTopupConfigResult.Configured.Status
        public var threshold: Double

        public init(amount: Double, threshold: Double) {
            self.amount = amount
            self.threshold = threshold
            self.status = .configured
        }

        private init(amount: Double, status: Cloudflare.AigBillingSetTopupConfigResult.Configured.Status, threshold: Double) {
            self.amount = amount
            self.status = status
            self.threshold = threshold
        }
    }
}

extension Cloudflare.AigBillingSetTopupConfigResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RequiresAction: Hashable, Sendable, JSON.Coded {
        public var amount: Double
        public var clientSecret: String
        public var setupIntentId: String
        public let status: Cloudflare.AigBillingSetTopupConfigResult.RequiresAction.Status
        public var threshold: Double

        public init(amount: Double, clientSecret: String, setupIntentId: String, threshold: Double) {
            self.amount = amount
            self.clientSecret = clientSecret
            self.setupIntentId = setupIntentId
            self.threshold = threshold
            self.status = .requiresAction
        }

        private init(amount: Double, clientSecret: String, setupIntentId: String, status: Cloudflare.AigBillingSetTopupConfigResult.RequiresAction.Status, threshold: Double) {
            self.amount = amount
            self.clientSecret = clientSecret
            self.setupIntentId = setupIntentId
            self.status = status
            self.threshold = threshold
        }
    }
}
