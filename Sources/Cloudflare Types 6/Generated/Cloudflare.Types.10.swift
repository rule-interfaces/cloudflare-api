public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsSubmittedAbuseReportListItem: Hashable, Sendable, JSON.Coded {
        public var cdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var domain: String
        public var id: String
        public var status: Cloudflare.AbuseReportsSubmittedAbuseReportListItem.Status
        public var type: Cloudflare.AbuseReportsSubmittedAbuseReportListItem.TypeValue
        public var denialReason: Cloudflare.AbuseReportsSubmittedAbuseReportListItem.DenialReason?
        public var submitter: Cloudflare.AbuseReportsSubmitterDetails?

        public init(
            cdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            domain: String,
            id: String,
            status: Cloudflare.AbuseReportsSubmittedAbuseReportListItem.Status,
            type: Cloudflare.AbuseReportsSubmittedAbuseReportListItem.TypeValue,
            denialReason: Cloudflare.AbuseReportsSubmittedAbuseReportListItem.DenialReason? = nil,
            submitter: Cloudflare.AbuseReportsSubmitterDetails? = nil
        ) {
            self.cdate = cdate
            self.domain = domain
            self.id = id
            self.status = status
            self.type = type
            self.denialReason = denialReason
            self.submitter = submitter
        }
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportListItem.DenialReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unable_to_confirm": .unableToConfirm
            case "incomplete_report": .incompleteReport
            case "not_on_cloudflare": .notOnCloudflare
            case "duplicate_report": .duplicateReport
            case "content_removed": .contentRemoved
            case "report_details_mismatch": .reportDetailsMismatch
            case "no_abuse_found": .noAbuseFound
            case "missing_original_work": .missingOriginalWork
            case "direct_url_required": .directUrlRequired
            case "wrong_report_category": .wrongReportCategory
            case "content_unavailable": .contentUnavailable
            case "law_enforcement_referral_required": .lawEnforcementReferralRequired
            case "domain_dispute_process_required": .domainDisputeProcessRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unableToConfirm: "unable_to_confirm"
        case .incompleteReport: "incomplete_report"
        case .notOnCloudflare: "not_on_cloudflare"
        case .duplicateReport: "duplicate_report"
        case .contentRemoved: "content_removed"
        case .reportDetailsMismatch: "report_details_mismatch"
        case .noAbuseFound: "no_abuse_found"
        case .missingOriginalWork: "missing_original_work"
        case .directUrlRequired: "direct_url_required"
        case .wrongReportCategory: "wrong_report_category"
        case .contentUnavailable: "content_unavailable"
        case .lawEnforcementReferralRequired: "law_enforcement_referral_required"
        case .domainDisputeProcessRequired: "domain_dispute_process_required"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportListItem.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "submitted": .submitted
            case "accepted": .accepted
            case "denied": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .submitted: "submitted"
        case .accepted: "accepted"
        case .denied: "denied"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportListItem.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PHISH": .phish
            case "GEN": .gen
            case "THREAT": .threat
            case "DMCA": .dmca
            case "EMER": .emer
            case "TM": .tm
            case "REG_WHO": .regWho
            case "NCSEI": .ncsei
            case "NETWORK": .network
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phish: "PHISH"
        case .gen: "GEN"
        case .threat: "THREAT"
        case .dmca: "DMCA"
        case .emer: "EMER"
        case .tm: "TM"
        case .regWho: "REG_WHO"
        case .ncsei: "NCSEI"
        case .network: "NETWORK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportListItem {
    public enum DenialReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unableToConfirm
        case incompleteReport
        case notOnCloudflare
        case duplicateReport
        case contentRemoved
        case reportDetailsMismatch
        case noAbuseFound
        case missingOriginalWork
        case directUrlRequired
        case wrongReportCategory
        case contentUnavailable
        case lawEnforcementReferralRequired
        case domainDisputeProcessRequired
        case other(String)
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportListItem {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case submitted
        case accepted
        case denied
        case other(String)
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportListItem {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phish
        case gen
        case threat
        case dmca
        case emer
        case tm
        case regWho
        case ncsei
        case network
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsSubmittedAbuseReportDetail: Hashable, Sendable, JSON.Coded {
        public var cdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var domain: String
        public var id: String
        public var status: Cloudflare.AbuseReportsSubmittedAbuseReportDetail.Status
        public var type: Cloudflare.AbuseReportsSubmittedAbuseReportDetail.TypeValue
        public var dsaAttestation: Bool
        public var urls: [String]
        public var denialReason: Cloudflare.AbuseReportsSubmittedAbuseReportDetail.DenialReason?
        public var submitter: Cloudflare.AbuseReportsSubmitterDetails?
        public var agentName: String?
        public var comments: String?
        public var court: String?
        public var destinationIps: [String]?
        public var hostNotification: String?
        public var justification: String?
        public var ncmecNotification: String?
        public var ncseiSubjectRepresentation: Bool?
        public var originalWork: String?
        public var ownerNotification: String?
        public var portsProtocols: [String]?
        public var regWhoRequest: Cloudflare.AbuseReportsRegistrarWhoIsFields?
        public var reportedCountry: String?
        public var reportedUserAgent: String?
        public var sourceIps: [String]?
        public var subtypes: [String]?
        public var title: String?
        public var udrp: String?
        public var urs: String?

        public init(
            cdate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            domain: String,
            id: String,
            status: Cloudflare.AbuseReportsSubmittedAbuseReportDetail.Status,
            type: Cloudflare.AbuseReportsSubmittedAbuseReportDetail.TypeValue,
            dsaAttestation: Bool,
            urls: [String],
            denialReason: Cloudflare.AbuseReportsSubmittedAbuseReportDetail.DenialReason? = nil,
            submitter: Cloudflare.AbuseReportsSubmitterDetails? = nil,
            agentName: String? = nil,
            comments: String? = nil,
            court: String? = nil,
            destinationIps: [String]? = nil,
            hostNotification: String? = nil,
            justification: String? = nil,
            ncmecNotification: String? = nil,
            ncseiSubjectRepresentation: Bool? = nil,
            originalWork: String? = nil,
            ownerNotification: String? = nil,
            portsProtocols: [String]? = nil,
            regWhoRequest: Cloudflare.AbuseReportsRegistrarWhoIsFields? = nil,
            reportedCountry: String? = nil,
            reportedUserAgent: String? = nil,
            sourceIps: [String]? = nil,
            subtypes: [String]? = nil,
            title: String? = nil,
            udrp: String? = nil,
            urs: String? = nil
        ) {
            self.cdate = cdate
            self.domain = domain
            self.id = id
            self.status = status
            self.type = type
            self.dsaAttestation = dsaAttestation
            self.urls = urls
            self.denialReason = denialReason
            self.submitter = submitter
            self.agentName = agentName
            self.comments = comments
            self.court = court
            self.destinationIps = destinationIps
            self.hostNotification = hostNotification
            self.justification = justification
            self.ncmecNotification = ncmecNotification
            self.ncseiSubjectRepresentation = ncseiSubjectRepresentation
            self.originalWork = originalWork
            self.ownerNotification = ownerNotification
            self.portsProtocols = portsProtocols
            self.regWhoRequest = regWhoRequest
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.sourceIps = sourceIps
            self.subtypes = subtypes
            self.title = title
            self.udrp = udrp
            self.urs = urs
        }
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportDetail.DenialReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unable_to_confirm": .unableToConfirm
            case "incomplete_report": .incompleteReport
            case "not_on_cloudflare": .notOnCloudflare
            case "duplicate_report": .duplicateReport
            case "content_removed": .contentRemoved
            case "report_details_mismatch": .reportDetailsMismatch
            case "no_abuse_found": .noAbuseFound
            case "missing_original_work": .missingOriginalWork
            case "direct_url_required": .directUrlRequired
            case "wrong_report_category": .wrongReportCategory
            case "content_unavailable": .contentUnavailable
            case "law_enforcement_referral_required": .lawEnforcementReferralRequired
            case "domain_dispute_process_required": .domainDisputeProcessRequired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unableToConfirm: "unable_to_confirm"
        case .incompleteReport: "incomplete_report"
        case .notOnCloudflare: "not_on_cloudflare"
        case .duplicateReport: "duplicate_report"
        case .contentRemoved: "content_removed"
        case .reportDetailsMismatch: "report_details_mismatch"
        case .noAbuseFound: "no_abuse_found"
        case .missingOriginalWork: "missing_original_work"
        case .directUrlRequired: "direct_url_required"
        case .wrongReportCategory: "wrong_report_category"
        case .contentUnavailable: "content_unavailable"
        case .lawEnforcementReferralRequired: "law_enforcement_referral_required"
        case .domainDisputeProcessRequired: "domain_dispute_process_required"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportDetail.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "submitted": .submitted
            case "accepted": .accepted
            case "denied": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .submitted: "submitted"
        case .accepted: "accepted"
        case .denied: "denied"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportDetail.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PHISH": .phish
            case "GEN": .gen
            case "THREAT": .threat
            case "DMCA": .dmca
            case "EMER": .emer
            case "TM": .tm
            case "REG_WHO": .regWho
            case "NCSEI": .ncsei
            case "NETWORK": .network
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .phish: "PHISH"
        case .gen: "GEN"
        case .threat: "THREAT"
        case .dmca: "DMCA"
        case .emer: "EMER"
        case .tm: "TM"
        case .regWho: "REG_WHO"
        case .ncsei: "NCSEI"
        case .network: "NETWORK"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportDetail {
    public enum DenialReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unableToConfirm
        case incompleteReport
        case notOnCloudflare
        case duplicateReport
        case contentRemoved
        case reportDetailsMismatch
        case noAbuseFound
        case missingOriginalWork
        case directUrlRequired
        case wrongReportCategory
        case contentUnavailable
        case lawEnforcementReferralRequired
        case domainDisputeProcessRequired
        case other(String)
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportDetail {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case submitted
        case accepted
        case denied
        case other(String)
    }
}

extension Cloudflare.AbuseReportsSubmittedAbuseReportDetail {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case phish
        case gen
        case threat
        case dmca
        case emer
        case tm
        case regWho
        case ncsei
        case network
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AbuseReportsRegistrarWhoisReport: Hashable, Sendable, JSON.Coded {
        public let act: Cloudflare.AbuseReportsRegistrarWhoisReport.Act
        public var email: String
        public var email2: String
        public var name: String
        public var urls: String
        public var ownerNotification: Cloudflare.AbuseReportsRegistrarWhoisReport.OwnerNotification
        public var comments: String?
        public var company: String?
        public var reportedCountry: String?
        public var reportedUserAgent: String?
        public var tele: String?
        public var title: String?
        public var regWhoRequest: Cloudflare.AbuseReportsRegistrarWhoIsFields?

        public init(
            email: String,
            email2: String,
            name: String,
            urls: String,
            ownerNotification: Cloudflare.AbuseReportsRegistrarWhoisReport.OwnerNotification,
            comments: String? = nil,
            company: String? = nil,
            reportedCountry: String? = nil,
            reportedUserAgent: String? = nil,
            tele: String? = nil,
            title: String? = nil,
            regWhoRequest: Cloudflare.AbuseReportsRegistrarWhoIsFields? = nil
        ) {
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.ownerNotification = ownerNotification
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.regWhoRequest = regWhoRequest
            self.act = .abuseRegistrarWhois
        }

        private init(
            act: Cloudflare.AbuseReportsRegistrarWhoisReport.Act,
            email: String,
            email2: String,
            name: String,
            urls: String,
            ownerNotification: Cloudflare.AbuseReportsRegistrarWhoisReport.OwnerNotification,
            comments: String?,
            company: String?,
            reportedCountry: String?,
            reportedUserAgent: String?,
            tele: String?,
            title: String?,
            regWhoRequest: Cloudflare.AbuseReportsRegistrarWhoIsFields?
        ) {
            self.act = act
            self.email = email
            self.email2 = email2
            self.name = name
            self.urls = urls
            self.ownerNotification = ownerNotification
            self.comments = comments
            self.company = company
            self.reportedCountry = reportedCountry
            self.reportedUserAgent = reportedUserAgent
            self.tele = tele
            self.title = title
            self.regWhoRequest = regWhoRequest
        }
    }
}

extension Cloudflare.AbuseReportsRegistrarWhoisReport.Act {
    public var description: String { rawValue }
}

extension Cloudflare.AbuseReportsRegistrarWhoisReport.OwnerNotification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "send": .send
            case "send-anon": .sendAnon
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .send: "send"
        case .sendAnon: "send-anon"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AbuseReportsRegistrarWhoisReport {
    public enum Act: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case abuseRegistrarWhois = "abuse_registrar_whois"
    }
}

extension Cloudflare.AbuseReportsRegistrarWhoisReport {
    public enum OwnerNotification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case send
        case sendAnon
        case none
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSamlSaasApp: Hashable, Sendable, JSON.Coded {
        public var authType: Cloudflare.AccessSamlSaasApp.AuthType?
        public var consumerServiceUrl: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customAttributes: [Cloudflare.AccessSamlSaasApp.CustomAttributes]?
        public var defaultRelayState: String?
        public var idpEntityId: String?
        public var nameIdFormat: Cloudflare.AccessSamlSaasApp.NameIdFormat?
        public var nameIdTransformJsonata: String?
        public var publicKey: String?
        public var samlAttributeTransformJsonata: String?
        public var spEntityId: String?
        public var ssoEndpoint: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            authType: Cloudflare.AccessSamlSaasApp.AuthType? = nil,
            consumerServiceUrl: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customAttributes: [Cloudflare.AccessSamlSaasApp.CustomAttributes]? = nil,
            defaultRelayState: String? = nil,
            idpEntityId: String? = nil,
            nameIdFormat: Cloudflare.AccessSamlSaasApp.NameIdFormat? = nil,
            nameIdTransformJsonata: String? = nil,
            publicKey: String? = nil,
            samlAttributeTransformJsonata: String? = nil,
            spEntityId: String? = nil,
            ssoEndpoint: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.authType = authType
            self.consumerServiceUrl = consumerServiceUrl
            self.createdAt = createdAt
            self.customAttributes = customAttributes
            self.defaultRelayState = defaultRelayState
            self.idpEntityId = idpEntityId
            self.nameIdFormat = nameIdFormat
            self.nameIdTransformJsonata = nameIdTransformJsonata
            self.publicKey = publicKey
            self.samlAttributeTransformJsonata = samlAttributeTransformJsonata
            self.spEntityId = spEntityId
            self.ssoEndpoint = ssoEndpoint
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.AccessSamlSaasApp.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "saml": .saml
            case "oidc": .oidc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saml: "saml"
        case .oidc: "oidc"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessSamlSaasApp.CustomAttributes.NameFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "urn:oasis:names:tc:SAML:2.0:attrname-format:unspecified": .urnOasisNamesTcSaml20AttrnameFormatUnspecified
            case "urn:oasis:names:tc:SAML:2.0:attrname-format:basic": .urnOasisNamesTcSaml20AttrnameFormatBasic
            case "urn:oasis:names:tc:SAML:2.0:attrname-format:uri": .urnOasisNamesTcSaml20AttrnameFormatUri
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .urnOasisNamesTcSaml20AttrnameFormatUnspecified: "urn:oasis:names:tc:SAML:2.0:attrname-format:unspecified"
        case .urnOasisNamesTcSaml20AttrnameFormatBasic: "urn:oasis:names:tc:SAML:2.0:attrname-format:basic"
        case .urnOasisNamesTcSaml20AttrnameFormatUri: "urn:oasis:names:tc:SAML:2.0:attrname-format:uri"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessSamlSaasApp.CustomAttributes {
    public enum NameFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case urnOasisNamesTcSaml20AttrnameFormatUnspecified
        case urnOasisNamesTcSaml20AttrnameFormatBasic
        case urnOasisNamesTcSaml20AttrnameFormatUri
        case other(String)
    }
}

extension Cloudflare.AccessSamlSaasApp.NameIdFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "id": .id
            case "email": .email
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .id: "id"
        case .email: "email"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessSamlSaasApp {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saml
        case oidc
        case other(String)
    }
}

extension Cloudflare.AccessSamlSaasApp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributes: Hashable, Sendable, JSON.Coded {
        public var friendlyName: String?
        public var name: String?
        public var nameFormat: Cloudflare.AccessSamlSaasApp.CustomAttributes.NameFormat?
        public var required: Bool?
        public var source: Cloudflare.Source3?

        public init(
            friendlyName: String? = nil,
            name: String? = nil,
            nameFormat: Cloudflare.AccessSamlSaasApp.CustomAttributes.NameFormat? = nil,
            required: Bool? = nil,
            source: Cloudflare.Source3? = nil
        ) {
            self.friendlyName = friendlyName
            self.name = name
            self.nameFormat = nameFormat
            self.required = required
            self.source = source
        }
    }
}

extension Cloudflare.AccessSamlSaasApp {
    public enum NameIdFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case id
        case email
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessOidcSaasApp: Hashable, Sendable, JSON.Coded {
        public var accessTokenLifetime: String?
        public var allowPkceWithoutClientSecret: Bool?
        public var appLauncherUrl: String?
        public var authType: Cloudflare.AccessOidcSaasApp.AuthType?
        public var clientId: String?
        public var clientSecret: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customClaims: [Cloudflare.AccessOidcSaasApp.CustomClaims]?
        public var grantTypes: [Cloudflare.AccessOidcSaasApp.GrantTypes]?
        public var groupFilterRegex: String?
        public var hybridAndImplicitOptions: Cloudflare.HybridAndImplicitOptions?
        public var publicKey: String?
        public var redirectUris: [String]?
        public var refreshTokenOptions: Cloudflare.RefreshTokenOptions?
        public var scopes: [Cloudflare.AccessOidcSaasApp.Scopes]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accessTokenLifetime: String? = nil,
            allowPkceWithoutClientSecret: Bool? = nil,
            appLauncherUrl: String? = nil,
            authType: Cloudflare.AccessOidcSaasApp.AuthType? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customClaims: [Cloudflare.AccessOidcSaasApp.CustomClaims]? = nil,
            grantTypes: [Cloudflare.AccessOidcSaasApp.GrantTypes]? = nil,
            groupFilterRegex: String? = nil,
            hybridAndImplicitOptions: Cloudflare.HybridAndImplicitOptions? = nil,
            publicKey: String? = nil,
            redirectUris: [String]? = nil,
            refreshTokenOptions: Cloudflare.RefreshTokenOptions? = nil,
            scopes: [Cloudflare.AccessOidcSaasApp.Scopes]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.accessTokenLifetime = accessTokenLifetime
            self.allowPkceWithoutClientSecret = allowPkceWithoutClientSecret
            self.appLauncherUrl = appLauncherUrl
            self.authType = authType
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.createdAt = createdAt
            self.customClaims = customClaims
            self.grantTypes = grantTypes
            self.groupFilterRegex = groupFilterRegex
            self.hybridAndImplicitOptions = hybridAndImplicitOptions
            self.publicKey = publicKey
            self.redirectUris = redirectUris
            self.refreshTokenOptions = refreshTokenOptions
            self.scopes = scopes
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.AccessOidcSaasApp.AuthType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "saml": .saml
            case "oidc": .oidc
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .saml: "saml"
        case .oidc: "oidc"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessOidcSaasApp.CustomClaims.Scope {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "groups": .groups
            case "profile": .profile
            case "email": .email
            case "openid": .openid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .groups: "groups"
        case .profile: "profile"
        case .email: "email"
        case .openid: "openid"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessOidcSaasApp.CustomClaims {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groups
        case profile
        case email
        case openid
        case other(String)
    }
}

extension Cloudflare.AccessOidcSaasApp.GrantTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization_code": .authorizationCode
            case "authorization_code_with_pkce": .authorizationCodeWithPkce
            case "refresh_tokens": .refreshTokens
            case "hybrid": .hybrid
            case "implicit": .implicit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationCode: "authorization_code"
        case .authorizationCodeWithPkce: "authorization_code_with_pkce"
        case .refreshTokens: "refresh_tokens"
        case .hybrid: "hybrid"
        case .implicit: "implicit"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessOidcSaasApp.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "openid": .openid
            case "groups": .groups
            case "email": .email
            case "profile": .profile
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .openid: "openid"
        case .groups: "groups"
        case .email: "email"
        case .profile: "profile"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessOidcSaasApp {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saml
        case oidc
        case other(String)
    }
}

extension Cloudflare.AccessOidcSaasApp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomClaims: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var required: Bool?
        public var scope: Cloudflare.AccessOidcSaasApp.CustomClaims.Scope?
        public var source: Cloudflare.Source2?

        public init(name: String? = nil, required: Bool? = nil, scope: Cloudflare.AccessOidcSaasApp.CustomClaims.Scope? = nil, source: Cloudflare.Source2? = nil) {
            self.name = name
            self.required = required
            self.scope = scope
            self.source = source
        }
    }
}

extension Cloudflare.AccessOidcSaasApp {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case authorizationCodeWithPkce
        case refreshTokens
        case hybrid
        case implicit
        case other(String)
    }
}

extension Cloudflare.AccessOidcSaasApp {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openid
        case groups
        case email
        case profile
        case other(String)
    }
}

extension Cloudflare.AccessOidcSaasApp: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "accessTokenLifetime": accessTokenLifetime as Any,
                "allowPkceWithoutClientSecret": allowPkceWithoutClientSecret as Any,
                "appLauncherUrl": appLauncherUrl as Any,
                "authType": authType as Any,
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "createdAt": createdAt as Any,
                "customClaims": customClaims as Any,
                "grantTypes": grantTypes as Any,
                "groupFilterRegex": groupFilterRegex as Any,
                "hybridAndImplicitOptions": hybridAndImplicitOptions as Any,
                "publicKey": publicKey as Any,
                "redirectUris": redirectUris as Any,
                "refreshTokenOptions": refreshTokenOptions as Any,
                "scopes": scopes as Any,
                "updatedAt": updatedAt as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessValidationResult: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.AccessTemplateViolation]
        public var pageType: Cloudflare.AccessValidationResult.PageType
        public var version: Int64
        public var warnings: [Cloudflare.AccessTemplateViolation]

        public init(errors: [Cloudflare.AccessTemplateViolation], pageType: Cloudflare.AccessValidationResult.PageType, version: Int64, warnings: [Cloudflare.AccessTemplateViolation]) {
            self.errors = errors
            self.pageType = pageType
            self.version = version
            self.warnings = warnings
        }
    }
}

extension Cloudflare.AccessValidationResult.PageType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "identity_denied": .identityDenied
            case "forbidden": .forbidden
            case "login": .login
            case "interstitial": .interstitial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .identityDenied: "identity_denied"
        case .forbidden: "forbidden"
        case .login: "login"
        case .interstitial: "interstitial"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessValidationResult {
    public enum PageType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case identityDenied
        case forbidden
        case login
        case interstitial
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCustomPageWithoutHtml: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Cloudflare.AccessCustomPageWithoutHtml.TypeValue
        public var appCount: Int64?
        public var contractVersion: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uid: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var warnings: [Cloudflare.AccessTemplateViolation]?

        public init(
            name: String,
            type: Cloudflare.AccessCustomPageWithoutHtml.TypeValue,
            appCount: Int64? = nil,
            contractVersion: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uid: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            warnings: [Cloudflare.AccessTemplateViolation]? = nil
        ) {
            self.name = name
            self.type = type
            self.appCount = appCount
            self.contractVersion = contractVersion
            self.createdAt = createdAt
            self.uid = uid
            self.updatedAt = updatedAt
            self.warnings = warnings
        }
    }
}

extension Cloudflare.AccessCustomPageWithoutHtml.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "identity_denied": .identityDenied
            case "forbidden": .forbidden
            case "login": .login
            case "interstitial": .interstitial
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .identityDenied: "identity_denied"
        case .forbidden: "forbidden"
        case .login: "login"
        case .interstitial: "interstitial"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessCustomPageWithoutHtml {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case identityDenied
        case forbidden
        case login
        case interstitial
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAccessGroupRule: Hashable, Sendable, JSON.Coded {
        public var group: Cloudflare.Group

        public init(group: Cloudflare.Group) {
            self.group = group
        }
    }
}
