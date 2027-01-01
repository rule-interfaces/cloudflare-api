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
    public struct AccessTargetCriteriaInfraApp: Hashable, Sendable, JSON.Coded {
        public var port: Int64
        public let `protocol`: Cloudflare.AccessTargetCriteriaInfraApp.ProtocolValue
        public var exclude: Cloudflare.AccessTargetCriteriaInfraApp.Exclude?
        public var include: Cloudflare.AccessTargetCriteriaInfraApp.Include?
        public var require: Cloudflare.AccessTargetCriteriaInfraApp.Require?
        public var targetAttributes: [String: [String]]?

        public init(
            port: Int64,
            exclude: Cloudflare.AccessTargetCriteriaInfraApp.Exclude? = nil,
            include: Cloudflare.AccessTargetCriteriaInfraApp.Include? = nil,
            require: Cloudflare.AccessTargetCriteriaInfraApp.Require? = nil,
            targetAttributes: [String: [String]]? = nil
        ) {
            self.port = port
            self.exclude = exclude
            self.include = include
            self.require = require
            self.targetAttributes = targetAttributes
            self.`protocol` = .ssh
        }

        private init(
            port: Int64,
            protocol: Cloudflare.AccessTargetCriteriaInfraApp.ProtocolValue,
            exclude: Cloudflare.AccessTargetCriteriaInfraApp.Exclude?,
            include: Cloudflare.AccessTargetCriteriaInfraApp.Include?,
            require: Cloudflare.AccessTargetCriteriaInfraApp.Require?,
            targetAttributes: [String: [String]]?
        ) {
            self.port = port
            self.`protocol` = `protocol`
            self.exclude = exclude
            self.include = include
            self.require = require
            self.targetAttributes = targetAttributes
        }
    }
}

extension Cloudflare.AccessTargetCriteriaInfraApp.Exclude {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetAttributes: Hashable, Sendable, JSON.Coded {
        public var hostname: [String]?

        public init(hostname: [String]? = nil) {
            self.hostname = hostname
        }
    }
}

extension Cloudflare.AccessTargetCriteriaInfraApp.Include {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetAttributes: Hashable, Sendable, JSON.Coded {
        public var hostname: [String]?

        public init(hostname: [String]? = nil) {
            self.hostname = hostname
        }
    }
}

extension Cloudflare.AccessTargetCriteriaInfraApp.Require {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetAttributes: Hashable, Sendable, JSON.Coded {
        public var hostname: [String]?

        public init(hostname: [String]? = nil) {
            self.hostname = hostname
        }
    }
}

extension Cloudflare.AccessTargetCriteriaInfraApp.ProtocolValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessTargetCriteriaInfraApp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exclude: Hashable, Sendable, JSON.Coded {
        public var tags: [String: [String]]?
        public var targetAttributes: Cloudflare.AccessTargetCriteriaInfraApp.Exclude.TargetAttributes?

        public init(tags: [String: [String]]? = nil, targetAttributes: Cloudflare.AccessTargetCriteriaInfraApp.Exclude.TargetAttributes? = nil) {
            self.tags = tags
            self.targetAttributes = targetAttributes
        }
    }
}

extension Cloudflare.AccessTargetCriteriaInfraApp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Include: Hashable, Sendable, JSON.Coded {
        public var tags: [String: [String]]?
        public var targetAttributes: Cloudflare.AccessTargetCriteriaInfraApp.Include.TargetAttributes?

        public init(tags: [String: [String]]? = nil, targetAttributes: Cloudflare.AccessTargetCriteriaInfraApp.Include.TargetAttributes? = nil) {
            self.tags = tags
            self.targetAttributes = targetAttributes
        }
    }
}

extension Cloudflare.AccessTargetCriteriaInfraApp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Require: Hashable, Sendable, JSON.Coded {
        public var tags: [String: [String]]?
        public var targetAttributes: Cloudflare.AccessTargetCriteriaInfraApp.Require.TargetAttributes?

        public init(tags: [String: [String]]? = nil, targetAttributes: Cloudflare.AccessTargetCriteriaInfraApp.Require.TargetAttributes? = nil) {
            self.tags = tags
            self.targetAttributes = targetAttributes
        }
    }
}

extension Cloudflare.AccessTargetCriteriaInfraApp {
    public enum ProtocolValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case ssh = "SSH"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessTargetCriteriaSelfHostedApp: Hashable, Sendable, JSON.Coded {
        public var port: Int64
        public let `protocol`: Cloudflare.AccessTargetCriteriaSelfHostedApp.ProtocolValue
        public var exclude: Cloudflare.AccessTargetCriteriaSelfHostedApp.Exclude?
        public var include: Cloudflare.AccessTargetCriteriaSelfHostedApp.Include?
        public var require: Cloudflare.AccessTargetCriteriaSelfHostedApp.Require?
        public var targetAttributes: [String: [String]]?

        public init(
            port: Int64,
            exclude: Cloudflare.AccessTargetCriteriaSelfHostedApp.Exclude? = nil,
            include: Cloudflare.AccessTargetCriteriaSelfHostedApp.Include? = nil,
            require: Cloudflare.AccessTargetCriteriaSelfHostedApp.Require? = nil,
            targetAttributes: [String: [String]]? = nil
        ) {
            self.port = port
            self.exclude = exclude
            self.include = include
            self.require = require
            self.targetAttributes = targetAttributes
            self.`protocol` = .rdp
        }

        private init(
            port: Int64,
            protocol: Cloudflare.AccessTargetCriteriaSelfHostedApp.ProtocolValue,
            exclude: Cloudflare.AccessTargetCriteriaSelfHostedApp.Exclude?,
            include: Cloudflare.AccessTargetCriteriaSelfHostedApp.Include?,
            require: Cloudflare.AccessTargetCriteriaSelfHostedApp.Require?,
            targetAttributes: [String: [String]]?
        ) {
            self.port = port
            self.`protocol` = `protocol`
            self.exclude = exclude
            self.include = include
            self.require = require
            self.targetAttributes = targetAttributes
        }
    }
}

extension Cloudflare.AccessTargetCriteriaSelfHostedApp.Exclude {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetAttributes: Hashable, Sendable, JSON.Coded {
        public var hostname: [String]?

        public init(hostname: [String]? = nil) {
            self.hostname = hostname
        }
    }
}

extension Cloudflare.AccessTargetCriteriaSelfHostedApp.Include {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetAttributes: Hashable, Sendable, JSON.Coded {
        public var hostname: [String]?

        public init(hostname: [String]? = nil) {
            self.hostname = hostname
        }
    }
}

extension Cloudflare.AccessTargetCriteriaSelfHostedApp.Require {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TargetAttributes: Hashable, Sendable, JSON.Coded {
        public var hostname: [String]?

        public init(hostname: [String]? = nil) {
            self.hostname = hostname
        }
    }
}

extension Cloudflare.AccessTargetCriteriaSelfHostedApp.ProtocolValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessTargetCriteriaSelfHostedApp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Exclude: Hashable, Sendable, JSON.Coded {
        public var tags: [String: [String]]?
        public var targetAttributes: Cloudflare.AccessTargetCriteriaSelfHostedApp.Exclude.TargetAttributes?

        public init(tags: [String: [String]]? = nil, targetAttributes: Cloudflare.AccessTargetCriteriaSelfHostedApp.Exclude.TargetAttributes? = nil) {
            self.tags = tags
            self.targetAttributes = targetAttributes
        }
    }
}

extension Cloudflare.AccessTargetCriteriaSelfHostedApp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Include: Hashable, Sendable, JSON.Coded {
        public var tags: [String: [String]]?
        public var targetAttributes: Cloudflare.AccessTargetCriteriaSelfHostedApp.Include.TargetAttributes?

        public init(tags: [String: [String]]? = nil, targetAttributes: Cloudflare.AccessTargetCriteriaSelfHostedApp.Include.TargetAttributes? = nil) {
            self.tags = tags
            self.targetAttributes = targetAttributes
        }
    }
}

extension Cloudflare.AccessTargetCriteriaSelfHostedApp {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Require: Hashable, Sendable, JSON.Coded {
        public var tags: [String: [String]]?
        public var targetAttributes: Cloudflare.AccessTargetCriteriaSelfHostedApp.Require.TargetAttributes?

        public init(tags: [String: [String]]? = nil, targetAttributes: Cloudflare.AccessTargetCriteriaSelfHostedApp.Require.TargetAttributes? = nil) {
            self.tags = tags
            self.targetAttributes = targetAttributes
        }
    }
}

extension Cloudflare.AccessTargetCriteriaSelfHostedApp {
    public enum ProtocolValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rdp = "RDP"
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAuthenticatorDeviceAaguid: Hashable, Sendable, JSON.Coded {
        public var aaguid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String

        public init(aaguid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, name: String) {
            self.aaguid = aaguid
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessBookmarks: Hashable, Sendable, JSON.Coded {
        public var appLauncherVisible: Bool?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var domain: String?
        public var id: String?
        public var logoUrl: String?
        public var name: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            appLauncherVisible: Bool? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            domain: String? = nil,
            id: String? = nil,
            logoUrl: String? = nil,
            name: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.appLauncherVisible = appLauncherVisible
            self.createdAt = createdAt
            self.domain = domain
            self.id = id
            self.logoUrl = logoUrl
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCertificates: Hashable, Sendable, JSON.Coded {
        public var associatedHostnames: [String]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var fingerprint: String?
        public var id: String?
        public var name: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            associatedHostnames: [String]? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            fingerprint: String? = nil,
            id: String? = nil,
            name: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.associatedHostnames = associatedHostnames
            self.createdAt = createdAt
            self.expiresOn = expiresOn
            self.fingerprint = fingerprint
            self.id = id
            self.name = name
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCustomPage: Hashable, Sendable, JSON.Coded {
        public var customHtml: String
        public var name: String
        public var type: Cloudflare.AccessCustomPage.TypeValue
        public var appCount: Int64?
        public var contractVersion: Int64?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var uid: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            customHtml: String,
            name: String,
            type: Cloudflare.AccessCustomPage.TypeValue,
            appCount: Int64? = nil,
            contractVersion: Int64? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            uid: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.customHtml = customHtml
            self.name = name
            self.type = type
            self.appCount = appCount
            self.contractVersion = contractVersion
            self.createdAt = createdAt
            self.uid = uid
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.AccessCustomPage.TypeValue {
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

extension Cloudflare.AccessCustomPage {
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
    public struct AccessCertificates2: Hashable, Sendable, JSON.Coded {
        public var id: String?
        public var publicKey: String?

        public init(id: String? = nil, publicKey: String? = nil) {
            self.id = id
            self.publicKey = publicKey
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAnyValidServiceTokenRule: Hashable, Sendable, JSON.Coded {
        public var anyValidServiceToken: JSON

        public init(anyValidServiceToken: JSON) {
            self.anyValidServiceToken = anyValidServiceToken
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAuthContextRule: Hashable, Sendable, JSON.Coded {
        public var authContext: Cloudflare.AccessAuthContextRule.AuthContext

        public init(authContext: Cloudflare.AccessAuthContextRule.AuthContext) {
            self.authContext = authContext
        }
    }
}

extension Cloudflare.AccessAuthContextRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthContext: Hashable, Sendable, JSON.Coded {
        public var acId: String
        public var id: String
        public var identityProviderId: String

        public init(acId: String, id: String, identityProviderId: String) {
            self.acId = acId
            self.id = id
            self.identityProviderId = identityProviderId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAuthenticationMethodRule: Hashable, Sendable, JSON.Coded {
        public var authMethod: Cloudflare.AccessAuthenticationMethodRule.AuthMethod

        public init(authMethod: Cloudflare.AccessAuthenticationMethodRule.AuthMethod) {
            self.authMethod = authMethod
        }
    }
}

extension Cloudflare.AccessAuthenticationMethodRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthMethod: Hashable, Sendable, JSON.Coded {
        public var authMethod: String

        public init(authMethod: String) {
            self.authMethod = authMethod
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAzureGroupRule: Hashable, Sendable, JSON.Coded {
        @Named("azureAD")
        public var azureAd: Cloudflare.AccessAzureGroupRule.AzureAD

        public init(azureAd: Cloudflare.AccessAzureGroupRule.AzureAD) {
            self.azureAd = azureAd
        }
    }
}

extension Cloudflare.AccessAzureGroupRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureAD: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var identityProviderId: String

        public init(id: String, identityProviderId: String) {
            self.id = id
            self.identityProviderId = identityProviderId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCertificateRule: Hashable, Sendable, JSON.Coded {
        public var certificate: JSON

        public init(certificate: JSON) {
            self.certificate = certificate
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCommonNameRule: Hashable, Sendable, JSON.Coded {
        public var commonName: Cloudflare.AccessCommonNameRule.CommonName

        public init(commonName: Cloudflare.AccessCommonNameRule.CommonName) {
            self.commonName = commonName
        }
    }
}

extension Cloudflare.AccessCommonNameRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommonName: Hashable, Sendable, JSON.Coded {
        public var commonName: String

        public init(commonName: String) {
            self.commonName = commonName
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCountryRule: Hashable, Sendable, JSON.Coded {
        public var geo: Cloudflare.AccessCountryRule.Geo

        public init(geo: Cloudflare.AccessCountryRule.Geo) {
            self.geo = geo
        }
    }
}

extension Cloudflare.AccessCountryRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Geo: Hashable, Sendable, JSON.Coded {
        public var countryCode: String

        public init(countryCode: String) {
            self.countryCode = countryCode
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessDevicePostureRule: Hashable, Sendable, JSON.Coded {
        public var devicePosture: Cloudflare.AccessDevicePostureRule.DevicePosture

        public init(devicePosture: Cloudflare.AccessDevicePostureRule.DevicePosture) {
            self.devicePosture = devicePosture
        }
    }
}

extension Cloudflare.AccessDevicePostureRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DevicePosture: Hashable, Sendable, JSON.Coded {
        public var integrationUid: String
        public var accountId: String?

        public init(integrationUid: String, accountId: String? = nil) {
            self.integrationUid = integrationUid
            self.accountId = accountId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessDomainRule: Hashable, Sendable, JSON.Coded {
        public var emailDomain: Cloudflare.AccessDomainRule.EmailDomain

        public init(emailDomain: Cloudflare.AccessDomainRule.EmailDomain) {
            self.emailDomain = emailDomain
        }
    }
}

extension Cloudflare.AccessDomainRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailDomain: Hashable, Sendable, JSON.Coded {
        public var domain: String

        public init(domain: String) {
            self.domain = domain
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessEmailRule: Hashable, Sendable, JSON.Coded {
        public var email: Cloudflare.AccessEmailRule.Email

        public init(email: Cloudflare.AccessEmailRule.Email) {
            self.email = email
        }
    }
}

extension Cloudflare.AccessEmailRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>

        public init(email: Coder::Coder.Text<Email::Email.Address>) {
            self.email = email
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessEveryoneRule: Hashable, Sendable, JSON.Coded {
        public var everyone: JSON

        public init(everyone: JSON) {
            self.everyone = everyone
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessExternalEvaluationRule: Hashable, Sendable, JSON.Coded {
        public var externalEvaluation: Cloudflare.AccessExternalEvaluationRule.ExternalEvaluation

        public init(externalEvaluation: Cloudflare.AccessExternalEvaluationRule.ExternalEvaluation) {
            self.externalEvaluation = externalEvaluation
        }
    }
}

extension Cloudflare.AccessExternalEvaluationRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalEvaluation: Hashable, Sendable, JSON.Coded {
        public var evaluateUrl: String
        public var keysUrl: String

        public init(evaluateUrl: String, keysUrl: String) {
            self.evaluateUrl = evaluateUrl
            self.keysUrl = keysUrl
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGithubOrganizationRule: Hashable, Sendable, JSON.Coded {
        @Named("github-organization")
        public var githubOrganization: Cloudflare.AccessGithubOrganizationRule.GithubOrganization

        public init(githubOrganization: Cloudflare.AccessGithubOrganizationRule.GithubOrganization) {
            self.githubOrganization = githubOrganization
        }
    }
}

extension Cloudflare.AccessGithubOrganizationRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GithubOrganization: Hashable, Sendable, JSON.Coded {
        public var identityProviderId: String
        public var name: String
        public var team: String?

        public init(identityProviderId: String, name: String, team: String? = nil) {
            self.identityProviderId = identityProviderId
            self.name = name
            self.team = team
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGsuiteGroupRule: Hashable, Sendable, JSON.Coded {
        public var gsuite: Cloudflare.AccessGsuiteGroupRule.Gsuite

        public init(gsuite: Cloudflare.AccessGsuiteGroupRule.Gsuite) {
            self.gsuite = gsuite
        }
    }
}

extension Cloudflare.AccessGsuiteGroupRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Gsuite: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var identityProviderId: String

        public init(email: String, identityProviderId: String) {
            self.email = email
            self.identityProviderId = identityProviderId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessIpRule: Hashable, Sendable, JSON.Coded {
        public var ip: Cloudflare.AccessIpRule.Ip

        public init(ip: Cloudflare.AccessIpRule.Ip) {
            self.ip = ip
        }
    }
}

extension Cloudflare.AccessIpRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Ip: Hashable, Sendable, JSON.Coded {
        public var ip: String

        public init(ip: String) {
            self.ip = ip
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessOktaGroupRule: Hashable, Sendable, JSON.Coded {
        public var okta: Cloudflare.AccessOktaGroupRule.Okta

        public init(okta: Cloudflare.AccessOktaGroupRule.Okta) {
            self.okta = okta
        }
    }
}

extension Cloudflare.AccessOktaGroupRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Okta: Hashable, Sendable, JSON.Coded {
        public var identityProviderId: String
        public var name: String

        public init(identityProviderId: String, name: String) {
            self.identityProviderId = identityProviderId
            self.name = name
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSamlGroupRule: Hashable, Sendable, JSON.Coded {
        public var saml: Cloudflare.AccessSamlGroupRule.Saml

        public init(saml: Cloudflare.AccessSamlGroupRule.Saml) {
            self.saml = saml
        }
    }
}

extension Cloudflare.AccessSamlGroupRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Saml: Hashable, Sendable, JSON.Coded {
        public var attributeName: String
        public var attributeValue: String
        public var identityProviderId: String

        public init(attributeName: String, attributeValue: String, identityProviderId: String) {
            self.attributeName = attributeName
            self.attributeValue = attributeValue
            self.identityProviderId = identityProviderId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessOidcClaimRule: Hashable, Sendable, JSON.Coded {
        public var oidc: Cloudflare.AccessOidcClaimRule.Oidc

        public init(oidc: Cloudflare.AccessOidcClaimRule.Oidc) {
            self.oidc = oidc
        }
    }
}

extension Cloudflare.AccessOidcClaimRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Oidc: Hashable, Sendable, JSON.Coded {
        public var claimName: String
        public var claimValue: String
        public var identityProviderId: String

        public init(claimName: String, claimValue: String, identityProviderId: String) {
            self.claimName = claimName
            self.claimValue = claimValue
            self.identityProviderId = identityProviderId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessServiceTokenRule: Hashable, Sendable, JSON.Coded {
        public var serviceToken: Cloudflare.AccessServiceTokenRule.ServiceToken

        public init(serviceToken: Cloudflare.AccessServiceTokenRule.ServiceToken) {
            self.serviceToken = serviceToken
        }
    }
}

extension Cloudflare.AccessServiceTokenRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceToken: Hashable, Sendable, JSON.Coded {
        public var tokenId: String

        public init(tokenId: String) {
            self.tokenId = tokenId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessServiceTokenTagRule: Hashable, Sendable, JSON.Coded {
        public var serviceTokenTag: Cloudflare.AccessServiceTokenTagRule.ServiceTokenTag

        public init(serviceTokenTag: Cloudflare.AccessServiceTokenTagRule.ServiceTokenTag) {
            self.serviceTokenTag = serviceTokenTag
        }
    }
}

extension Cloudflare.AccessServiceTokenTagRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceTokenTag: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: String

        public init(key: String, value: String) {
            self.key = key
            self.value = value
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessLinkedAppTokenRule: Hashable, Sendable, JSON.Coded {
        public var linkedAppToken: Cloudflare.AccessLinkedAppTokenRule.LinkedAppToken

        public init(linkedAppToken: Cloudflare.AccessLinkedAppTokenRule.LinkedAppToken) {
            self.linkedAppToken = linkedAppToken
        }
    }
}

extension Cloudflare.AccessLinkedAppTokenRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LinkedAppToken: Hashable, Sendable, JSON.Coded {
        public var appUid: String

        public init(appUid: String) {
            self.appUid = appUid
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessUserRiskScoreRule: Hashable, Sendable, JSON.Coded {
        public var userRiskScore: Cloudflare.AccessUserRiskScoreRule.UserRiskScore

        public init(userRiskScore: Cloudflare.AccessUserRiskScoreRule.UserRiskScore) {
            self.userRiskScore = userRiskScore
        }
    }
}

extension Cloudflare.AccessUserRiskScoreRule.UserRiskScore.UserRiskScoreValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "low": .low
            case "medium": .medium
            case "high": .high
            case "unscored": .unscored
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .unscored: "unscored"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessUserRiskScoreRule.UserRiskScore {
    public enum UserRiskScoreValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case medium
        case high
        case unscored
        case other(String)
    }
}

extension Cloudflare.AccessUserRiskScoreRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserRiskScore: Hashable, Sendable, JSON.Coded {
        public var userRiskScore: [Cloudflare.AccessUserRiskScoreRule.UserRiskScore.UserRiskScoreValue]

        public init(userRiskScore: [Cloudflare.AccessUserRiskScoreRule.UserRiskScore.UserRiskScoreValue]) {
            self.userRiskScore = userRiskScore
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCloudflareAccountMemberRule: Hashable, Sendable, JSON.Coded {
        public var cloudflareAccountMember: Cloudflare.AccessCloudflareAccountMemberRule.CloudflareAccountMember

        public init(cloudflareAccountMember: Cloudflare.AccessCloudflareAccountMemberRule.CloudflareAccountMember) {
            self.cloudflareAccountMember = cloudflareAccountMember
        }
    }
}

extension Cloudflare.AccessCloudflareAccountMemberRule {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CloudflareAccountMember: Hashable, Sendable, JSON.Coded {
        public var accountId: String?

        public init(accountId: String? = nil) {
            self.accountId = accountId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessIdpFederationGrant: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var idpId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, idpId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.createdAt = createdAt
            self.id = id
            self.idpId = idpId
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessKeyConfig: Hashable, Sendable, JSON.Coded {
        public var daysUntilNextRotation: Double?
        public var enablePostQuantumKeys: Bool?
        public var keyRotationIntervalDays: Int64?
        public var lastKeyRotationAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            daysUntilNextRotation: Double? = nil,
            enablePostQuantumKeys: Bool? = nil,
            keyRotationIntervalDays: Int64? = nil,
            lastKeyRotationAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.daysUntilNextRotation = daysUntilNextRotation
            self.enablePostQuantumKeys = enablePostQuantumKeys
            self.keyRotationIntervalDays = keyRotationIntervalDays
            self.lastKeyRotationAt = lastKeyRotationAt
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAccessRequests: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var allowed: Bool?
        public var appDomain: String?
        public var appUid: String?
        public var connection: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ipAddress: String?
        public var rayId: String?
        public var userEmail: Coder::Coder.Text<Email::Email.Address>?

        public init(
            action: String? = nil,
            allowed: Bool? = nil,
            appDomain: String? = nil,
            appUid: String? = nil,
            connection: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ipAddress: String? = nil,
            rayId: String? = nil,
            userEmail: Coder::Coder.Text<Email::Email.Address>? = nil
        ) {
            self.action = action
            self.allowed = allowed
            self.appDomain = appDomain
            self.appUid = appUid
            self.connection = connection
            self.createdAt = createdAt
            self.ipAddress = ipAddress
            self.rayId = rayId
            self.userEmail = userEmail
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessJitRequestLog: Hashable, Sendable, JSON.Coded {
        public var appAud: String?
        public var appHostname: String?
        public var approvalsReceived: Int64?
        public var approverEmails: [Coder::Coder.Text<Email::Email.Address>]?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var knockRequestId: String?
        public var purposeJustification: String?
        public var requesterEmail: Coder::Coder.Text<Email::Email.Address>?
        public var status: Cloudflare.AccessJitRequestLog.Status?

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
            status: Cloudflare.AccessJitRequestLog.Status? = nil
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
        }
    }
}

extension Cloudflare.AccessJitRequestLog.Status {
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

extension Cloudflare.AccessJitRequestLog {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case denied
        case canceled
        case spent
        case other(String)
    }
}
