public import Cloudflare_Namespace
public import Coder
import Coder_Macros
public import Email
import Email_JSON
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldCredentialsJWTKeyOctPatchRequest: Hashable, Sendable, JSON.Coded {
        public var kid: String
        public var alg: Cloudflare.ApiShieldCredentialsJWTKeyOctPatchRequest.Alg
        public let kty: Cloudflare.ApiShieldCredentialsJWTKeyOctPatchRequest.Kty
        public var k: String?

        public init(kid: String, alg: Cloudflare.ApiShieldCredentialsJWTKeyOctPatchRequest.Alg, k: String? = nil) {
            self.kid = kid
            self.alg = alg
            self.k = k
            self.kty = .oct
        }

        private init(kid: String, alg: Cloudflare.ApiShieldCredentialsJWTKeyOctPatchRequest.Alg, kty: Cloudflare.ApiShieldCredentialsJWTKeyOctPatchRequest.Kty, k: String?) {
            self.kid = kid
            self.alg = alg
            self.kty = kty
            self.k = k
        }
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyOctPatchRequest.Alg {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "HS256": .hs256
            case "HS384": .hs384
            case "HS512": .hs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .hs256: "HS256"
        case .hs384: "HS384"
        case .hs512: "HS512"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyOctPatchRequest.Kty {
    public var description: String { rawValue }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyOctPatchRequest {
    public enum Alg: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case hs256
        case hs384
        case hs512
        case other(String)
    }
}

extension Cloudflare.ApiShieldCredentialsJWTKeyOctPatchRequest {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oct
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldIndex: Hashable, Sendable, JSON.Coded {
        public var index: Int64

        public init(index: Int64) {
            self.index = index
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldBefore: Hashable, Sendable, JSON.Coded {
        public var before: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(before: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.before = before
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldAfter: Hashable, Sendable, JSON.Coded {
        public var after: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(after: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.after = after
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsRegistrarWhoIsFields: Hashable, Sendable, JSON.Coded {
        public var regWhoGoodFaithAffirmation: Bool
        public var regWhoLawfulProcessingAgreement: Bool
        public var regWhoLegalBasis: String
        public var regWhoRequestType: Cloudflare.AbuseReportsRegistrarWhoIsFields.RegWhoRequestType
        public var regWhoRequestedDataElements: [Cloudflare.AbuseReportsRegistrarWhoIsFields.RegWhoRequestedDataElements]
        public var regWhoAuthorizationStatement: String?
        public var regWhoRequestorType: Cloudflare.AbuseReportsRegistrarWhoIsFields.RegWhoRequestorType?

        public init(
            regWhoGoodFaithAffirmation: Bool,
            regWhoLawfulProcessingAgreement: Bool,
            regWhoLegalBasis: String,
            regWhoRequestType: Cloudflare.AbuseReportsRegistrarWhoIsFields.RegWhoRequestType,
            regWhoRequestedDataElements: [Cloudflare.AbuseReportsRegistrarWhoIsFields.RegWhoRequestedDataElements],
            regWhoAuthorizationStatement: String? = nil,
            regWhoRequestorType: Cloudflare.AbuseReportsRegistrarWhoIsFields.RegWhoRequestorType? = nil
        ) {
            self.regWhoGoodFaithAffirmation = regWhoGoodFaithAffirmation
            self.regWhoLawfulProcessingAgreement = regWhoLawfulProcessingAgreement
            self.regWhoLegalBasis = regWhoLegalBasis
            self.regWhoRequestType = regWhoRequestType
            self.regWhoRequestedDataElements = regWhoRequestedDataElements
            self.regWhoAuthorizationStatement = regWhoAuthorizationStatement
            self.regWhoRequestorType = regWhoRequestorType
        }
    }
}

extension Cloudflare.AbuseReportsRegistrarWhoIsFields.RegWhoRequestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disclosure": .disclosure
            case "invalid_whois": .invalidWhois
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disclosure: "disclosure"
        case .invalidWhois: "invalid_whois"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsRegistrarWhoIsFields.RegWhoRequestedDataElements {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "registrant_name": .registrantName
            case "registrant_organization": .registrantOrganization
            case "registrant_email": .registrantEmail
            case "registrant_phone": .registrantPhone
            case "registrant_address": .registrantAddress
            case "registrant_address_country": .registrantAddressCountry
            case "registrant_address_postal_code": .registrantAddressPostalCode
            case "admin_name": .adminName
            case "admin_organization": .adminOrganization
            case "admin_email": .adminEmail
            case "admin_phone": .adminPhone
            case "admin_address": .adminAddress
            case "tech_name": .techName
            case "tech_organization": .techOrganization
            case "tech_email": .techEmail
            case "tech_phone": .techPhone
            case "tech_address": .techAddress
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .registrantName: "registrant_name"
        case .registrantOrganization: "registrant_organization"
        case .registrantEmail: "registrant_email"
        case .registrantPhone: "registrant_phone"
        case .registrantAddress: "registrant_address"
        case .registrantAddressCountry: "registrant_address_country"
        case .registrantAddressPostalCode: "registrant_address_postal_code"
        case .adminName: "admin_name"
        case .adminOrganization: "admin_organization"
        case .adminEmail: "admin_email"
        case .adminPhone: "admin_phone"
        case .adminAddress: "admin_address"
        case .techName: "tech_name"
        case .techOrganization: "tech_organization"
        case .techEmail: "tech_email"
        case .techPhone: "tech_phone"
        case .techAddress: "tech_address"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsRegistrarWhoIsFields.RegWhoRequestorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "government": .government
            case "corporation": .corporation
            case "individual": .individual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .government: "government"
        case .corporation: "corporation"
        case .individual: "individual"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsRegistrarWhoIsFields {
    public enum RegWhoRequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disclosure
        case invalidWhois
        case other(String)
    }
}

extension Cloudflare.AbuseReportsRegistrarWhoIsFields {
    public enum RegWhoRequestedDataElements: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case registrantName
        case registrantOrganization
        case registrantEmail
        case registrantPhone
        case registrantAddress
        case registrantAddressCountry
        case registrantAddressPostalCode
        case adminName
        case adminOrganization
        case adminEmail
        case adminPhone
        case adminAddress
        case techName
        case techOrganization
        case techEmail
        case techPhone
        case techAddress
        case other(String)
    }
}

extension Cloudflare.AbuseReportsRegistrarWhoIsFields {
    public enum RegWhoRequestorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case government
        case corporation
        case individual
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimConfigMapping: Hashable, Sendable, JSON.Coded {
        public var schema: String
        public var enabled: Bool?
        public var filter: String?
        public var operations: Cloudflare.AccessScimConfigMapping.Operations?
        public var strictness: Cloudflare.AccessScimConfigMapping.Strictness?
        public var transformJsonata: String?

        public init(
            schema: String,
            enabled: Bool? = nil,
            filter: String? = nil,
            operations: Cloudflare.AccessScimConfigMapping.Operations? = nil,
            strictness: Cloudflare.AccessScimConfigMapping.Strictness? = nil,
            transformJsonata: String? = nil
        ) {
            self.schema = schema
            self.enabled = enabled
            self.filter = filter
            self.operations = operations
            self.strictness = strictness
            self.transformJsonata = transformJsonata
        }
    }
}

extension Cloudflare.AccessScimConfigMapping.Strictness {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "strict": .strict
            case "passthrough": .passthrough
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .strict: "strict"
        case .passthrough: "passthrough"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessScimConfigMapping {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Operations: Hashable, Sendable, JSON.Coded {
        public var create: Bool?
        public var delete: Bool?
        public var update: Bool?

        public init(create: Bool? = nil, delete: Bool? = nil, update: Bool? = nil) {
            self.create = create
            self.delete = delete
            self.update = update
        }
    }
}

extension Cloudflare.AccessScimConfigMapping {
    public enum Strictness: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case strict
        case passthrough
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessTemplateViolation: Hashable, Sendable, JSON.Coded {
        public var message: String
        public var tier: String
        public var ref: String?

        public init(message: String, tier: String, ref: String? = nil) {
            self.message = message
            self.tier = tier
            self.ref = ref
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessMeta: Hashable, Sendable, JSON.Coded {
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("lastModified")
        public var lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.created = created
            self.lastModified = lastModified
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGenericOauthConfig: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?

        public init(clientId: String? = nil, clientSecret: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}

extension Cloudflare.AccessGenericOauthConfig: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSamlCertificate: Hashable, Sendable, JSON.Coded {
        public var isCurrent: Bool
        public var notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var publicCertificate: String
        public var uid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(isCurrent: Bool, notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, publicCertificate: String, uid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.isCurrent = isCurrent
            self.notAfter = notAfter
            self.publicCertificate = publicCertificate
            self.uid = uid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessJitRequestEvent: Hashable, Sendable, JSON.Coded {
        public var actorEmail: Coder::Coder.Text<Email::Email.Address>?
        public var actorIdp: String?
        public var actorUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var decisionOutcome: String?
        public var rayId: String?
        public var sessionDurationSeconds: Int64?
        public var success: Bool?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: Cloudflare.AccessJitRequestEvent.TypeValue?

        public init(
            actorEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            actorIdp: String? = nil,
            actorUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            decisionOutcome: String? = nil,
            rayId: String? = nil,
            sessionDurationSeconds: Int64? = nil,
            success: Bool? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: Cloudflare.AccessJitRequestEvent.TypeValue? = nil
        ) {
            self.actorEmail = actorEmail
            self.actorIdp = actorIdp
            self.actorUuid = actorUuid
            self.decisionOutcome = decisionOutcome
            self.rayId = rayId
            self.sessionDurationSeconds = sessionDurationSeconds
            self.success = success
            self.timestamp = timestamp
            self.type = type
        }
    }
}

extension Cloudflare.AccessJitRequestEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "CREATED": .created
            case "APPROVER_DECISION": .approverDecision
            case "COMMITTED": .committed
            case "CANCELED": .canceled
            case "LOGIN_SUCCESS": .loginSuccess
            case "REDIRECT_TO_ACTIVE": .redirectToActive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "CREATED"
        case .approverDecision: "APPROVER_DECISION"
        case .committed: "COMMITTED"
        case .canceled: "CANCELED"
        case .loginSuccess: "LOGIN_SUCCESS"
        case .redirectToActive: "REDIRECT_TO_ACTIVE"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessJitRequestEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case approverDecision
        case committed
        case canceled
        case loginSuccess
        case redirectToActive
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSamlCertificate2: Hashable, Sendable, JSON.Coded {
        public var isCurrent: Bool
        public var notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var publicCertificate: String
        public var uid: String

        public init(isCurrent: Bool, notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, publicCertificate: String, uid: String) {
            self.isCurrent = isCurrent
            self.notAfter = notAfter
            self.publicCertificate = publicCertificate
            self.uid = uid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessDevicePostureCheck: Hashable, Sendable, JSON.Coded {
        public var exists: Bool?
        public var path: String?

        public init(exists: Bool? = nil, path: String? = nil) {
            self.exists = exists
            self.path = path
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingBgpSignalOpts: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(enabled: Bool? = nil, modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.enabled = enabled
            self.modifiedAt = modifiedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingBgpOnDemand: Hashable, Sendable, JSON.Coded {
        public var advertised: Bool?
        public var advertisedModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var onDemandEnabled: Bool?
        public var onDemandLocked: Bool?

        public init(advertised: Bool? = nil, advertisedModifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, onDemandEnabled: Bool? = nil, onDemandLocked: Bool? = nil) {
            self.advertised = advertised
            self.advertisedModifiedAt = advertisedModifiedAt
            self.onDemandEnabled = onDemandEnabled
            self.onDemandLocked = onDemandLocked
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct AiModelCatalogRateGroup: Hashable, Sendable, JSON.Coded {
        public var rates: [Cloudflare.AiModelCatalogRateGroup.Rates]
        public var description: String?
        public var key: String?
        public var label: String?

        public init(rates: [Cloudflare.AiModelCatalogRateGroup.Rates], description: String? = nil, key: String? = nil, label: String? = nil) {
            self.rates = rates
            self.description = description
            self.key = key
            self.label = label
        }
    }
}

extension Cloudflare.AiModelCatalogRateGroup {
    @Coded(keys: .snake)
    public struct Rates: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var label: String
        public var value: Double
        public var unit: String?

        public init(key: String, label: String, value: Double, unit: String? = nil) {
            self.key = key
            self.label = label
            self.value = value
            self.unit = unit
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaWebhookHeaderResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var secret: Bool
        public var value: String?

        public init(name: String, secret: Bool, value: String? = nil) {
            self.name = name
            self.secret = secret
            self.value = value
        }
    }
}

extension Cloudflare.AaaWebhookHeaderResponse: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "name": name as Any,
                "secret": secret as Any,
                "value": value.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlAttribute: Hashable, Sendable, JSON.Coded {
        public var dataType: String
        public var name: String

        public init(dataType: String, name: String) {
            self.dataType = dataType
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlIntrospectionColumn: Hashable, Sendable, JSON.Coded {
        public var dataType: String
        public var description: String
        public var hidden: Bool
        public var name: String

        public init(dataType: String, description: String, hidden: Bool, name: String) {
            self.dataType = dataType
            self.description = description
            self.hidden = hidden
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlCustomAttribute: Hashable, Sendable, JSON.Coded {
        public var dataType: String
        public var name: String

        public init(dataType: String, name: String) {
            self.dataType = dataType
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableUsageApiV2ProductCategory: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("Name")
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableUsageApiV2ProductFamily: Hashable, Sendable, JSON.Coded {
        @Named("Id")
        public var id: String
        @Named("Name")
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct BillingSpendPoliciesPolicyCurrentState: Hashable, Sendable, JSON.Coded {
        public var evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var status: Cloudflare.BillingSpendPoliciesPolicyCurrentState.Status
        public var balanceCents: Int64?
        public var billingPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var billingPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enforcement: Cloudflare.BillingSpendPoliciesPolicyCurrentState.Enforcement?

        public init(
            evaluatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            status: Cloudflare.BillingSpendPoliciesPolicyCurrentState.Status,
            balanceCents: Int64? = nil,
            billingPeriodEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            billingPeriodStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enforcement: Cloudflare.BillingSpendPoliciesPolicyCurrentState.Enforcement? = nil
        ) {
            self.evaluatedAt = evaluatedAt
            self.status = status
            self.balanceCents = balanceCents
            self.billingPeriodEnd = billingPeriodEnd
            self.billingPeriodStart = billingPeriodStart
            self.enforcement = enforcement
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyCurrentState.Enforcement.DeliveryStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "leased": .leased
            case "retry": .retry
            case "succeeded": .succeeded
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .leased: "leased"
        case .retry: "retry"
        case .succeeded: "succeeded"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyCurrentState.Enforcement.DesiredState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyCurrentState.Enforcement {
    public enum DeliveryStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case leased
        case retry
        case succeeded
        case other(String)
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyCurrentState.Enforcement {
    public enum DesiredState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case other(String)
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyCurrentState.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "disabled": .disabled
            case "no_current_period": .noCurrentPeriod
            case "unavailable": .unavailable
            case "below_limit": .belowLimit
            case "limit_reached": .limitReached
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .disabled: "disabled"
        case .noCurrentPeriod: "no_current_period"
        case .unavailable: "unavailable"
        case .belowLimit: "below_limit"
        case .limitReached: "limit_reached"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyCurrentState {
    @Coded(keys: .snake)
    public struct Enforcement: Hashable, Sendable, JSON.Coded {
        public var appliedGeneration: Int64
        public var deliveryStatus: Cloudflare.BillingSpendPoliciesPolicyCurrentState.Enforcement.DeliveryStatus
        public var desiredGeneration: Int64
        public var desiredState: Cloudflare.BillingSpendPoliciesPolicyCurrentState.Enforcement.DesiredState
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            appliedGeneration: Int64,
            deliveryStatus: Cloudflare.BillingSpendPoliciesPolicyCurrentState.Enforcement.DeliveryStatus,
            desiredGeneration: Int64,
            desiredState: Cloudflare.BillingSpendPoliciesPolicyCurrentState.Enforcement.DesiredState,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.appliedGeneration = appliedGeneration
            self.deliveryStatus = deliveryStatus
            self.desiredGeneration = desiredGeneration
            self.desiredState = desiredState
            self.expiresAt = expiresAt
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyCurrentState {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case disabled
        case noCurrentPeriod
        case unavailable
        case belowLimit
        case limitReached
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexInstalledExtension: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        @Named("hostPermissions")
        public var hostPermissions: [String]
        public var id: String
        @Named("installType")
        public var installType: Cloudflare.BrexInstalledExtension.InstallType
        public var name: String
        public var permissions: [String]
        public var version: String

        public init(enabled: Bool, hostPermissions: [String], id: String, installType: Cloudflare.BrexInstalledExtension.InstallType, name: String, permissions: [String], version: String) {
            self.enabled = enabled
            self.hostPermissions = hostPermissions
            self.id = id
            self.installType = installType
            self.name = name
            self.permissions = permissions
            self.version = version
        }
    }
}

extension Cloudflare.BrexInstalledExtension.InstallType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "development": .development
            case "normal": .normal
            case "admin": .admin
            case "sideload": .sideload
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .development: "development"
        case .normal: "normal"
        case .admin: "admin"
        case .sideload: "sideload"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension Cloudflare.BrexInstalledExtension {
    public enum InstallType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case development
        case normal
        case admin
        case sideload
        case other
        case otherValue(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexExtensionEventsTimeseriesSlot: Hashable, Sendable, JSON.Coded {
        @Named("eventsTotal")
        public var eventsTotal: Int64
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var action: String?
        @Named("eventName")
        public var eventName: String?

        public init(eventsTotal: Int64, timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, action: String? = nil, eventName: String? = nil) {
            self.eventsTotal = eventsTotal
            self.timestamp = timestamp
            self.action = action
            self.eventName = eventName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcDurableObjectsConfigurationNamespaceId: Hashable, Sendable, JSON.Coded {
        public var namespaceId: String

        public init(namespaceId: String) {
            self.namespaceId = namespaceId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcDurableObjectApplicationConstraints: Hashable, Sendable, JSON.Coded {
        public var jurisdiction: Cloudflare.CcDurableObjectApplicationConstraints.Jurisdiction

        public init(jurisdiction: Cloudflare.CcDurableObjectApplicationConstraints.Jurisdiction) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension Cloudflare.CcDurableObjectApplicationConstraints.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "eu": .eu
            case "fedramp": .fedramp
            case "us": .us
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .eu: "eu"
        case .fedramp: "fedramp"
        case .us: "us"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CcDurableObjectApplicationConstraints {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case eu
        case fedramp
        case us
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcDurableObjectApplicationHealth: Hashable, Sendable, JSON.Coded {
        public var instances: Cloudflare.CcDurableObjectApplicationHealth.Instances
        public var summary: String?

        public init(instances: Cloudflare.CcDurableObjectApplicationHealth.Instances, summary: String? = nil) {
            self.instances = instances
            self.summary = summary
        }
    }
}

extension Cloudflare.CcDurableObjectApplicationHealth {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Instances: Hashable, Sendable, JSON.Coded {
        public var active: Int64
        public var starting: Int64

        public init(active: Int64, starting: Int64) {
            self.active = active
            self.starting = starting
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcDurableObjectApplicationObservability: Hashable, Sendable, JSON.Coded {
        public var logs: Cloudflare.CcDurableObjectApplicationObservability.Logs?

        public init(logs: Cloudflare.CcDurableObjectApplicationObservability.Logs? = nil) {
            self.logs = logs
        }
    }
}

extension Cloudflare.CcDurableObjectApplicationObservability {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Logs: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CcApplicationHealthInstances: Hashable, Sendable, JSON.Coded {
        public var active: Int64
        public var assigned: Int64

        public init(active: Int64, assigned: Int64) {
            self.active = active
            self.assigned = assigned
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct CloudflareK2K2ConsumerLag: Hashable, Sendable, JSON.Coded {
        public var status: Cloudflare.CloudflareK2K2ConsumerLag.Status
        public var records: String?

        public init(status: Cloudflare.CloudflareK2K2ConsumerLag.Status, records: String? = nil) {
            self.status = status
            self.records = records
        }
    }
}

extension Cloudflare.CloudflareK2K2ConsumerLag.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "available": .available
            case "unsupported": .unsupported
            case "unavailable": .unavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .available: "available"
        case .unsupported: "unsupported"
        case .unavailable: "unavailable"
        case .other(let value): value
        }
    }
}

extension Cloudflare.CloudflareK2K2ConsumerLag {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case available
        case unsupported
        case unavailable
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaAuditLogsV2ProductCategoryItem: Hashable, Sendable, JSON.Coded {
        public var label: String?
        public var value: String?

        public init(label: String? = nil, value: String? = nil) {
            self.label = label
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Account: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var name: String?

        public init(id: String? = nil, name: String? = nil) {
            self.id = id
            self.name = name
        }
    }
}
