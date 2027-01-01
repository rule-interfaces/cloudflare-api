public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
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
    public struct AccessEmailListRule: Hashable, Sendable, JSON.Coded {
        public var emailList: Cloudflare.Group

        public init(emailList: Cloudflare.Group) {
            self.emailList = emailList
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessLoginMethodRule: Hashable, Sendable, JSON.Coded {
        public var loginMethod: Cloudflare.Group

        public init(loginMethod: Cloudflare.Group) {
            self.loginMethod = loginMethod
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessIpListRule: Hashable, Sendable, JSON.Coded {
        public var ipList: Cloudflare.Group

        public init(ipList: Cloudflare.Group) {
            self.ipList = ipList
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGroups: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("externalId")
        public var externalId: String?
        public var id: String?
        public var meta: Cloudflare.AccessMeta?
        public var schemas: [String]?

        public init(displayName: String? = nil, externalId: String? = nil, id: String? = nil, meta: Cloudflare.AccessMeta? = nil, schemas: [String]? = nil) {
            self.displayName = displayName
            self.externalId = externalId
            self.id = id
            self.meta = meta
            self.schemas = schemas
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGroupDetails: Hashable, Sendable, JSON.Coded {
        @Named("displayName")
        public var displayName: String?
        @Named("externalId")
        public var externalId: String?
        public var id: String?
        public var members: [Cloudflare.AccessGroupDetails.Members]?
        public var meta: Cloudflare.AccessMeta?
        public var schemas: [String]?

        public init(
            displayName: String? = nil,
            externalId: String? = nil,
            id: String? = nil,
            members: [Cloudflare.AccessGroupDetails.Members]? = nil,
            meta: Cloudflare.AccessMeta? = nil,
            schemas: [String]? = nil
        ) {
            self.displayName = displayName
            self.externalId = externalId
            self.id = id
            self.members = members
            self.meta = meta
            self.schemas = schemas
        }
    }
}

extension Cloudflare.AccessGroupDetails.Members.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "User": .user
            case "Group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "User"
        case .group: "Group"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessGroupDetails.Members {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case group
        case other(String)
    }
}

extension Cloudflare.AccessGroupDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Members: Hashable, Sendable, JSON.Coded {
        public var value: String
        @Named("$ref")
        public var ref: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var display: String?
        public var type: Cloudflare.AccessGroupDetails.Members.TypeValue?

        public init(value: String, ref: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil, display: String? = nil, type: Cloudflare.AccessGroupDetails.Members.TypeValue? = nil) {
            self.value = value
            self.ref = ref
            self.display = display
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessUsers: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        @Named("displayName")
        public var displayName: String?
        public var emails: [Cloudflare.AccessUsers.Emails]?
        @Named("externalId")
        public var externalId: String?
        public var id: String?
        public var meta: Cloudflare.AccessMeta?
        public var schemas: [String]?

        public init(
            active: Bool? = nil,
            displayName: String? = nil,
            emails: [Cloudflare.AccessUsers.Emails]? = nil,
            externalId: String? = nil,
            id: String? = nil,
            meta: Cloudflare.AccessMeta? = nil,
            schemas: [String]? = nil
        ) {
            self.active = active
            self.displayName = displayName
            self.emails = emails
            self.externalId = externalId
            self.id = id
            self.meta = meta
            self.schemas = schemas
        }
    }
}

extension Cloudflare.AccessUsers {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Emails: Hashable, Sendable, JSON.Coded {
        public var primary: Bool?
        public var type: String?
        public var value: Coder::Coder.Text<Email::Email.Address>?

        public init(primary: Bool? = nil, type: String? = nil, value: Coder::Coder.Text<Email::Email.Address>? = nil) {
            self.primary = primary
            self.type = type
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSamlCertificateSet: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var currentCertificate: Cloudflare.AccessSamlCertificate?
        public var previousCertificate: JSON?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            currentCertificate: Cloudflare.AccessSamlCertificate? = nil,
            previousCertificate: JSON? = nil
        ) {
            self.createdAt = createdAt
            self.uid = uid
            self.updatedAt = updatedAt
            self.currentCertificate = currentCertificate
            self.previousCertificate = previousCertificate
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessJitRequestLogDetail: Hashable, Sendable, JSON.Coded {
        public var appAud: String?
        public var appHostname: String?
        public var approvalsReceived: Int64?
        public var approverEmails: [Coder::Coder.Text<Email::Email.Address>]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var knockRequestId: String?
        public var purposeJustification: String?
        public var requesterEmail: Coder::Coder.Text<Email::Email.Address>?
        public var status: Cloudflare.AccessJitRequestLogDetail.Status?
        public var events: [Cloudflare.AccessJitRequestEvent]?

        public init(
            appAud: String? = nil,
            appHostname: String? = nil,
            approvalsReceived: Int64? = nil,
            approverEmails: [Coder::Coder.Text<Email::Email.Address>]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            knockRequestId: String? = nil,
            purposeJustification: String? = nil,
            requesterEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            status: Cloudflare.AccessJitRequestLogDetail.Status? = nil,
            events: [Cloudflare.AccessJitRequestEvent]? = nil
        ) {
            self.appAud = appAud
            self.appHostname = appHostname
            self.approvalsReceived = approvalsReceived
            self.approverEmails = approverEmails
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.knockRequestId = knockRequestId
            self.purposeJustification = purposeJustification
            self.requesterEmail = requesterEmail
            self.status = status
            self.events = events
        }
    }
}

extension Cloudflare.AccessJitRequestLogDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PENDING": .pending
            case "APPROVED": .approved
            case "DENIED": .denied
            case "CANCELED": .canceled
            case "SPENT": .spent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "PENDING"
        case .approved: "APPROVED"
        case .denied: "DENIED"
        case .canceled: "CANCELED"
        case .spent: "SPENT"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessJitRequestLogDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case denied
        case canceled
        case spent
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessOrganizations: Hashable, Sendable, JSON.Coded {
        public var allowAuthenticateViaWarp: Bool?
        public var authDomain: String?
        public var autoRedirectToIdentity: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customPages: Cloudflare.AccessCustomPages?
        public var denyUnmatchedRequests: Bool?
        public var denyUnmatchedRequestsExemptedZoneNames: [String]?
        public var disableEndUserAppCreation: Bool?
        public var isUiReadOnly: Bool?
        public var loginDesign: Cloudflare.AccessLoginDesign?
        public var mfaConfig: Cloudflare.AccessOrgMfaConfig?
        public var mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements?
        public var mfaRequiredForAllApps: Bool?
        public var name: String?
        public var serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity?
        public var sessionDuration: String?
        public var strictServiceTokenAuth: Bool?
        public var uiReadOnlyToggleReason: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userSeatExpirationInactiveTime: String?
        @Named("warp_auth_non_browser_401")
        public var warpAuthNonBrowser401: Bool?
        public var warpAuthSessionDuration: String?

        public init(
            allowAuthenticateViaWarp: Bool? = nil,
            authDomain: String? = nil,
            autoRedirectToIdentity: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customPages: Cloudflare.AccessCustomPages? = nil,
            denyUnmatchedRequests: Bool? = nil,
            denyUnmatchedRequestsExemptedZoneNames: [String]? = nil,
            disableEndUserAppCreation: Bool? = nil,
            isUiReadOnly: Bool? = nil,
            loginDesign: Cloudflare.AccessLoginDesign? = nil,
            mfaConfig: Cloudflare.AccessOrgMfaConfig? = nil,
            mfaPivKeyRequirements: Cloudflare.AccessMfaPivKeyRequirements? = nil,
            mfaRequiredForAllApps: Bool? = nil,
            name: String? = nil,
            serviceTokenInactivity: Cloudflare.AccessServiceTokenInactivity? = nil,
            sessionDuration: String? = nil,
            strictServiceTokenAuth: Bool? = nil,
            uiReadOnlyToggleReason: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userSeatExpirationInactiveTime: String? = nil,
            warpAuthNonBrowser401: Bool? = nil,
            warpAuthSessionDuration: String? = nil
        ) {
            self.allowAuthenticateViaWarp = allowAuthenticateViaWarp
            self.authDomain = authDomain
            self.autoRedirectToIdentity = autoRedirectToIdentity
            self.createdAt = createdAt
            self.customPages = customPages
            self.denyUnmatchedRequests = denyUnmatchedRequests
            self.denyUnmatchedRequestsExemptedZoneNames = denyUnmatchedRequestsExemptedZoneNames
            self.disableEndUserAppCreation = disableEndUserAppCreation
            self.isUiReadOnly = isUiReadOnly
            self.loginDesign = loginDesign
            self.mfaConfig = mfaConfig
            self.mfaPivKeyRequirements = mfaPivKeyRequirements
            self.mfaRequiredForAllApps = mfaRequiredForAllApps
            self.name = name
            self.serviceTokenInactivity = serviceTokenInactivity
            self.sessionDuration = sessionDuration
            self.strictServiceTokenAuth = strictServiceTokenAuth
            self.uiReadOnlyToggleReason = uiReadOnlyToggleReason
            self.updatedAt = updatedAt
            self.userSeatExpirationInactiveTime = userSeatExpirationInactiveTime
            self.warpAuthNonBrowser401 = warpAuthNonBrowser401
            self.warpAuthSessionDuration = warpAuthSessionDuration
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSamlCertificateSet2: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var uid: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var currentCertificate: Cloudflare.AccessSamlCertificate2?
        public var previousCertificate: JSON?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            uid: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            currentCertificate: Cloudflare.AccessSamlCertificate2? = nil,
            previousCertificate: JSON? = nil
        ) {
            self.createdAt = createdAt
            self.uid = uid
            self.updatedAt = updatedAt
            self.currentCertificate = currentCertificate
            self.previousCertificate = previousCertificate
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimUser: Hashable, Sendable, JSON.Coded {
        public var active: Bool?
        @Named("displayName")
        public var displayName: String?
        public var emails: [Cloudflare.AccessScimEmail]?
        @Named("externalId")
        public var externalId: String?
        public var id: String?
        public var meta: Cloudflare.AccessScimMeta?
        public var name: Cloudflare.AccessScimName?
        public var schemas: [String]?
        @Named("userName")
        public var userName: String?
        @Rest
        public var additional: [String: JSON]

        public init(
            active: Bool? = nil,
            displayName: String? = nil,
            emails: [Cloudflare.AccessScimEmail]? = nil,
            externalId: String? = nil,
            id: String? = nil,
            meta: Cloudflare.AccessScimMeta? = nil,
            name: Cloudflare.AccessScimName? = nil,
            schemas: [String]? = nil,
            userName: String? = nil,
            additional: [String: JSON] = [:]
        ) {
            self.active = active
            self.displayName = displayName
            self.emails = emails
            self.externalId = externalId
            self.id = id
            self.meta = meta
            self.name = name
            self.schemas = schemas
            self.userName = userName
            self.additional = additional
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessDevicePostureRule2: Hashable, Sendable, JSON.Coded {
        public var check: Cloudflare.AccessDevicePostureCheck?
        public var data: JSON?
        public var description: String?
        public var error: String?
        public var id: String?
        public var ruleName: String?
        public var success: Bool?
        public var timestamp: String?
        public var type: String?

        public init(
            check: Cloudflare.AccessDevicePostureCheck? = nil,
            data: JSON? = nil,
            description: String? = nil,
            error: String? = nil,
            id: String? = nil,
            ruleName: String? = nil,
            success: Bool? = nil,
            timestamp: String? = nil,
            type: String? = nil
        ) {
            self.check = check
            self.data = data
            self.description = description
            self.error = error
            self.id = id
            self.ruleName = ruleName
            self.success = success
            self.timestamp = timestamp
            self.type = type
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AddressingIpamBgpPrefixes: Hashable, Sendable, JSON.Coded {
        public var asn: Int64?
        public var asnPrependCount: Int64?
        public var autoAdvertiseWithdraw: Bool?
        public var bgpSignalOpts: Cloudflare.AddressingBgpSignalOpts?
        public var cidr: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var onDemand: Cloudflare.AddressingBgpOnDemand?

        public init(
            asn: Int64? = nil,
            asnPrependCount: Int64? = nil,
            autoAdvertiseWithdraw: Bool? = nil,
            bgpSignalOpts: Cloudflare.AddressingBgpSignalOpts? = nil,
            cidr: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            onDemand: Cloudflare.AddressingBgpOnDemand? = nil
        ) {
            self.asn = asn
            self.asnPrependCount = asnPrependCount
            self.autoAdvertiseWithdraw = autoAdvertiseWithdraw
            self.bgpSignalOpts = bgpSignalOpts
            self.cidr = cidr
            self.createdAt = createdAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.onDemand = onDemand
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AigBillingGetInvoiceHistoryResult: Hashable, Sendable, JSON.Coded {
        public var invoices: [Cloudflare.AigBillingGetInvoiceHistoryResult.Invoices]
        public var pagination: Cloudflare.ResultInfo4

        public init(invoices: [Cloudflare.AigBillingGetInvoiceHistoryResult.Invoices], pagination: Cloudflare.ResultInfo4) {
            self.invoices = invoices
            self.pagination = pagination
        }
    }
}

extension Cloudflare.AigBillingGetInvoiceHistoryResult {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invoices: Hashable, Sendable, JSON.Coded {
        public var amountDue: Double
        public var amountPaid: Double
        public var amountRemaining: Double
        public var currency: String
        public var attemptCount: Double?
        public var attempted: Bool?
        public var autoAdvance: Bool?
        public var created: Double?
        public var createdBy: String?
        public var description: String?
        public var id: String?
        public var invoiceOrigin: String?
        public var invoicePdf: String?
        public var status: String?

        public init(
            amountDue: Double,
            amountPaid: Double,
            amountRemaining: Double,
            currency: String,
            attemptCount: Double? = nil,
            attempted: Bool? = nil,
            autoAdvance: Bool? = nil,
            created: Double? = nil,
            createdBy: String? = nil,
            description: String? = nil,
            id: String? = nil,
            invoiceOrigin: String? = nil,
            invoicePdf: String? = nil,
            status: String? = nil
        ) {
            self.amountDue = amountDue
            self.amountPaid = amountPaid
            self.amountRemaining = amountRemaining
            self.currency = currency
            self.attemptCount = attemptCount
            self.attempted = attempted
            self.autoAdvance = autoAdvance
            self.created = created
            self.createdBy = createdBy
            self.description = description
            self.id = id
            self.invoiceOrigin = invoiceOrigin
            self.invoicePdf = invoicePdf
            self.status = status
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Chunks: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var score: Double
        public var text: String
        public var type: String
        public var item: Cloudflare.Item?
        public var mediaEndMs: Int64?
        public var mediaStartMs: Int64?
        public var scoringDetails: Cloudflare.ScoringDetails?
        public var sourceMediaType: Cloudflare.Chunks.SourceMediaType?

        public init(
            id: String,
            score: Double,
            text: String,
            type: String,
            item: Cloudflare.Item? = nil,
            mediaEndMs: Int64? = nil,
            mediaStartMs: Int64? = nil,
            scoringDetails: Cloudflare.ScoringDetails? = nil,
            sourceMediaType: Cloudflare.Chunks.SourceMediaType? = nil
        ) {
            self.id = id
            self.score = score
            self.text = text
            self.type = type
            self.item = item
            self.mediaEndMs = mediaEndMs
            self.mediaStartMs = mediaStartMs
            self.scoringDetails = scoringDetails
            self.sourceMediaType = sourceMediaType
        }
    }
}

extension Cloudflare.Chunks.SourceMediaType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "audio": .audio
            case "video": .video
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .audio: "audio"
        case .video: "video"
        case .other(let value): value
        }
    }
}

extension Cloudflare.Chunks {
    public enum SourceMediaType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case audio
        case video
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiModelCatalogExample: Hashable, Sendable, JSON.Coded {
        public var codeSnippets: [Cloudflare.AiModelCatalogCodeSnippet]?
        public var description: String?
        public var error: Cloudflare.AiModelCatalogExample.Error?
        public var input: JSON?
        public var name: String?
        public var output: Cloudflare.AiModelCatalogExample.Output?
        public var rawResponse: Cloudflare.AiModelCatalogExample.RawResponse?

        public init(
            codeSnippets: [Cloudflare.AiModelCatalogCodeSnippet]? = nil,
            description: String? = nil,
            error: Cloudflare.AiModelCatalogExample.Error? = nil,
            input: JSON? = nil,
            name: String? = nil,
            output: Cloudflare.AiModelCatalogExample.Output? = nil,
            rawResponse: Cloudflare.AiModelCatalogExample.RawResponse? = nil
        ) {
            self.codeSnippets = codeSnippets
            self.description = description
            self.error = error
            self.input = input
            self.name = name
            self.output = output
            self.rawResponse = rawResponse
        }
    }
}

extension Cloudflare.AiModelCatalogExample.Output.List {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AiModelCatalogExample.Output {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.AiModelCatalogExample.Output.List.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.AiModelCatalogExample.Output.List.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AiModelCatalogExample.Output {
    public enum List: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare.AiModelCatalogExample.RawResponse {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(JSON.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.coder.json(value)
                case .list(let value): try JSON.Array(JSON.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AiModelCatalogExample {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var kind: String
        public var message: String
        public var timestamp: String

        public init(kind: String, message: String, timestamp: String) {
            self.kind = kind
            self.message = message
            self.timestamp = timestamp
        }
    }
}

extension Cloudflare.AiModelCatalogExample {
    public enum Output: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case text(String)
        indirect case list([Cloudflare.AiModelCatalogExample.Output.List])
        case other(JSON)
    }
}

extension Cloudflare.AiModelCatalogExample {
    public enum RawResponse: Hashable, Sendable, JSON.Coded {
        indirect case object(JSON)
        indirect case list([JSON])
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiModelCatalogModelProvider: Hashable, Sendable, JSON.Coded {
        public var byokOnly: Bool
        public var provider: String
        public var discountedPricing: JSON?
        public var pricing: JSON?
        public var rates: [Cloudflare.AiModelCatalogRateGroup]?

        public init(byokOnly: Bool, provider: String, discountedPricing: JSON? = nil, pricing: JSON? = nil, rates: [Cloudflare.AiModelCatalogRateGroup]? = nil) {
            self.byokOnly = byokOnly
            self.provider = provider
            self.discountedPricing = discountedPricing
            self.pricing = pricing
            self.rates = rates
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaWebhooks: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var headers: [Cloudflare.AaaWebhookHeaderResponse]?
        public var id: String?
        public var lastFailure: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastSuccess: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var secret: String?
        public var type: Cloudflare.AaaWebhooks.TypeValue?
        public var url: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            headers: [Cloudflare.AaaWebhookHeaderResponse]? = nil,
            id: String? = nil,
            lastFailure: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastSuccess: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            secret: String? = nil,
            type: Cloudflare.AaaWebhooks.TypeValue? = nil,
            url: String? = nil
        ) {
            self.createdAt = createdAt
            self.headers = headers
            self.id = id
            self.lastFailure = lastFailure
            self.lastSuccess = lastSuccess
            self.name = name
            self.secret = secret
            self.type = type
            self.url = url
        }
    }
}

extension Cloudflare.AaaWebhooks.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "datadog": .datadog
            case "discord": .discord
            case "feishu": .feishu
            case "gchat": .gchat
            case "generic": .generic
            case "opsgenie": .opsgenie
            case "slack": .slack
            case "splunk": .splunk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .datadog: "datadog"
        case .discord: "discord"
        case .feishu: "feishu"
        case .gchat: "gchat"
        case .generic: "generic"
        case .opsgenie: "opsgenie"
        case .slack: "slack"
        case .splunk: "splunk"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AaaWebhooks {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case datadog
        case discord
        case feishu
        case gchat
        case generic
        case opsgenie
        case slack
        case splunk
        case other(String)
    }
}

extension Cloudflare.AaaWebhooks: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "createdAt": createdAt as Any,
                "headers": headers as Any,
                "id": id as Any,
                "lastFailure": lastFailure as Any,
                "lastSuccess": lastSuccess as Any,
                "name": name as Any,
                "secret": secret.map { _ in "hidden" } as Any,
                "type": type as Any,
                "url": url as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillableUsageApiV2AccountBillableMetric: Hashable, Sendable, JSON.Coded {
        @Named("DimensionKeys")
        public var dimensionKeys: [String]
        @Named("Id")
        public var id: String
        @Named("Name")
        public var name: String
        @Named("ProductCategory")
        public var productCategory: [Cloudflare.BillableUsageApiV2ProductCategory]
        @Named("ProductFamily")
        public var productFamily: [Cloudflare.BillableUsageApiV2ProductFamily]
        @Named("TagKeys")
        public var tagKeys: [String]

        public init(
            dimensionKeys: [String],
            id: String,
            name: String,
            productCategory: [Cloudflare.BillableUsageApiV2ProductCategory],
            productFamily: [Cloudflare.BillableUsageApiV2ProductFamily],
            tagKeys: [String]
        ) {
            self.dimensionKeys = dimensionKeys
            self.id = id
            self.name = name
            self.productCategory = productCategory
            self.productFamily = productFamily
            self.tagKeys = tagKeys
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsBadDebtInfo: Hashable, Sendable, JSON.Coded {
        public var alreadyPaid: Double?
        public var badDebtStatus: String?
        public var invoices: [Cloudflare.BillSubsAccountBillingHistory]?
        public var totalDebtAmount: Double?

        public init(alreadyPaid: Double? = nil, badDebtStatus: String? = nil, invoices: [Cloudflare.BillSubsAccountBillingHistory]? = nil, totalDebtAmount: Double? = nil) {
            self.alreadyPaid = alreadyPaid
            self.badDebtStatus = badDebtStatus
            self.invoices = invoices
            self.totalDebtAmount = totalDebtAmount
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingSpendPoliciesPolicy: Hashable, Sendable, JSON.Coded {
        public var accountId: Int64
        public var action: Cloudflare.BillingSpendPoliciesPolicy.Action
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var notificationEmail: String
        public var productId: Cloudflare.BillingSpendPoliciesPolicy.ProductId
        public var thresholdCents: Int64
        public var version: Int64
        public var currentState: Cloudflare.BillingSpendPoliciesPolicyCurrentState?

        public init(
            accountId: Int64,
            action: Cloudflare.BillingSpendPoliciesPolicy.Action,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            notificationEmail: String,
            productId: Cloudflare.BillingSpendPoliciesPolicy.ProductId,
            thresholdCents: Int64,
            version: Int64,
            currentState: Cloudflare.BillingSpendPoliciesPolicyCurrentState? = nil
        ) {
            self.accountId = accountId
            self.action = action
            self.enabled = enabled
            self.id = id
            self.name = name
            self.notificationEmail = notificationEmail
            self.productId = productId
            self.thresholdCents = thresholdCents
            self.version = version
            self.currentState = currentState
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicy.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "notification": .notification
            case "usage_block": .usageBlock
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notification: "notification"
        case .usageBlock: "usage_block"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicy.ProductId {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "workers": .workers
            case "durable_objects": .durableObjects
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .workers: "workers"
        case .durableObjects: "durable_objects"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicy {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notification
        case usageBlock
        case other(String)
    }
}

extension Cloudflare.BillingSpendPoliciesPolicy {
    public enum ProductId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workers
        case durableObjects
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexDeviceState: Hashable, Sendable, JSON.Coded {
        public var accountId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var installedExtensions: [Cloudflare.BrexInstalledExtension]
        public var observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var registrationId: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var physicalDeviceId: String?

        public init(
            accountId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            installedExtensions: [Cloudflare.BrexInstalledExtension],
            observedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            registrationId: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            physicalDeviceId: String? = nil
        ) {
            self.accountId = accountId
            self.createdAt = createdAt
            self.installedExtensions = installedExtensions
            self.observedAt = observedAt
            self.registrationId = registrationId
            self.updatedAt = updatedAt
            self.physicalDeviceId = physicalDeviceId
        }
    }
}
