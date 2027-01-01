public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Coder
import Coder_Macros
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
    public struct DnsRecordsDnsResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnsRecordsDnsResponseSingle.Success
        public var result: Cloudflare.DnsRecordsDnsRecordResponse?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnsRecordsDnsRecordResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.DnsRecordsDnsResponseSingle.Success, result: Cloudflare.DnsRecordsDnsRecordResponse?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnsRecordsDnsResponseSingle.Success {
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

extension Cloudflare.DnsRecordsDnsResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnssecDnssecResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnssecDnssecResponseSingle.Success
        public var result: Cloudflare.DnssecDnssec?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.DnssecDnssec? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.DnssecDnssecResponseSingle.Success, result: Cloudflare.DnssecDnssec?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnssecDnssecResponseSingle.Success {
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

extension Cloudflare.DnssecDnssecResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DnssecDeleteDnssecResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.DnssecDeleteDnssecResponseSingle.Success
        public var result: String?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: String? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.DnssecDeleteDnssecResponseSingle.Success, result: String?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.DnssecDeleteDnssecResponseSingle.Success {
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

extension Cloudflare.DnssecDeleteDnssecResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldPublicSchemaSuccessResult: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldPublicSchemaSuccessResult.Success
        public var result: Cloudflare.ApiShieldPublicSchema

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.ApiShieldPublicSchema) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.ApiShieldPublicSchemaSuccessResult.Success, result: Cloudflare.ApiShieldPublicSchema) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ApiShieldPublicSchemaSuccessResult.Success {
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

extension Cloudflare.ApiShieldPublicSchemaSuccessResult {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    public enum ApiShieldSessionIdentifierField: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldSessionIdentifierNamedField(Cloudflare.ApiShieldSessionIdentifierNamedField)
        indirect case apiShieldSessionIdentifierClaimField(Cloudflare.ApiShieldSessionIdentifierClaimField)
        case other(JSON)
    }
}

extension Cloudflare.ApiShieldSessionIdentifierField {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("jwt_claim") { return .apiShieldSessionIdentifierClaimField(try Cloudflare.ApiShieldSessionIdentifierClaimField.coder.parse(json: json)) }
                if json.isObject && (json["type"] == .string("cookie") || json["type"] == .string("header")) {
                    return .apiShieldSessionIdentifierNamedField(try Cloudflare.ApiShieldSessionIdentifierNamedField.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldSessionIdentifierNamedField(let value): try Cloudflare.ApiShieldSessionIdentifierNamedField.coder.json(value)
                case .apiShieldSessionIdentifierClaimField(let value): try Cloudflare.ApiShieldSessionIdentifierClaimField.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CsamConfigServiceCsamScannerSingleResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CsamConfigServiceApiResponseMessage]
        public var messages: [Cloudflare.CsamConfigServiceApiResponseMessage]
        public var success: Bool
        public var result: Cloudflare.CsamConfigServiceCsamScannerSetting?

        public init(
            errors: [Cloudflare.CsamConfigServiceApiResponseMessage],
            messages: [Cloudflare.CsamConfigServiceApiResponseMessage],
            success: Bool,
            result: Cloudflare.CsamConfigServiceCsamScannerSetting? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsZoneSubscriptionResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsSubscriptionResponse
        public let success: Cloudflare.BillSubsZoneSubscriptionResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsSubscriptionResponse) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: Cloudflare.BillSubsSubscriptionResponse,
            success: Cloudflare.BillSubsZoneSubscriptionResponseSingle.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsZoneSubscriptionResponseSingle.Success {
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

extension Cloudflare.BillSubsZoneSubscriptionResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldCredentials: Hashable, Sendable, JSON.Coded {
        public var keys: [Cloudflare.ApiShieldCredentialsJWTKeyResponse]

        public init(keys: [Cloudflare.ApiShieldCredentialsJWTKeyResponse]) {
            self.keys = keys
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldCredentialsRequest: Hashable, Sendable, JSON.Coded {
        public var keys: [Cloudflare.ApiShieldCredentialsJWTKeyRequest]

        public init(keys: [Cloudflare.ApiShieldCredentialsJWTKeyRequest]) {
            self.keys = keys
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldCreateSingleRuleRequest: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.ApiShieldCreateSingleRuleRequest.Action
        public var description: String
        public var enabled: Bool
        public var expression: String
        public var selector: Cloudflare.ApiShieldSelector
        public var title: String

        public init(action: Cloudflare.ApiShieldCreateSingleRuleRequest.Action, description: String, enabled: Bool, expression: String, selector: Cloudflare.ApiShieldSelector, title: String) {
            self.action = action
            self.description = description
            self.enabled = enabled
            self.expression = expression
            self.selector = selector
            self.title = title
        }
    }
}

extension Cloudflare.ApiShieldCreateSingleRuleRequest.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldCreateSingleRuleRequest {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldRule: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.ApiShieldRule.Action
        public var description: String
        public var enabled: Bool
        public var expression: String
        public var selector: Cloudflare.ApiShieldSelector
        public var title: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            action: Cloudflare.ApiShieldRule.Action,
            description: String,
            enabled: Bool,
            expression: String,
            selector: Cloudflare.ApiShieldSelector,
            title: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.action = action
            self.description = description
            self.enabled = enabled
            self.expression = expression
            self.selector = selector
            self.title = title
            self.createdAt = createdAt
            self.id = id
            self.lastUpdated = lastUpdated
        }
    }
}

extension Cloudflare.ApiShieldRule.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "log": .log
            case "block": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .log: "log"
        case .block: "block"
        case .other(let value): value
        }
    }
}

extension Cloudflare.ApiShieldRule {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case log
        case block
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldApiResponseSingleObj: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: Cloudflare.ApiShieldApiResponseSingleObj.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Cloudflare.ApiShieldApiResponseSingleObj.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ApiShieldApiResponseSingleObj.Success {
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

extension Cloudflare.ApiShieldApiResponseSingleObj {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimConfig: Hashable, Sendable, JSON.Coded {
        public var idpUid: String
        public var remoteUri: String
        public var authentication: Cloudflare.AccessScimConfig.Authentication?
        public var deactivateOnDelete: Bool?
        public var enabled: Bool?
        public var mappings: [Cloudflare.AccessScimConfigMapping]?

        public init(
            idpUid: String,
            remoteUri: String,
            authentication: Cloudflare.AccessScimConfig.Authentication? = nil,
            deactivateOnDelete: Bool? = nil,
            enabled: Bool? = nil,
            mappings: [Cloudflare.AccessScimConfigMapping]? = nil
        ) {
            self.idpUid = idpUid
            self.remoteUri = remoteUri
            self.authentication = authentication
            self.deactivateOnDelete = deactivateOnDelete
            self.enabled = enabled
            self.mappings = mappings
        }
    }
}

extension Cloudflare.AccessScimConfig.Authentication {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .accessScimConfigSingleAuthentication(try Cloudflare.AccessScimConfigSingleAuthentication.coder.parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.AccessScimConfigSingleAuthentication.coder).parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessScimConfigSingleAuthentication(let value): try Cloudflare.AccessScimConfigSingleAuthentication.coder.json(value)
                case .list(let value): try JSON.Array(Cloudflare.AccessScimConfigSingleAuthentication.coder).json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.AccessScimConfig {
    public enum Authentication: Hashable, Sendable, JSON.Coded {
        indirect case accessScimConfigSingleAuthentication(Cloudflare.AccessScimConfigSingleAuthentication)
        indirect case list([Cloudflare.AccessScimConfigSingleAuthentication])
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessSaml: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessSaml.Config
        public var name: String
        public var type: Cloudflare.AccessSaml.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessSaml.Config,
            name: String,
            type: Cloudflare.AccessSaml.TypeValue,
            id: String? = nil,
            readOnly: Bool? = nil,
            samlCertificateSet: Cloudflare.AccessSamlCertificateSet? = nil,
            samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            scimConfig: Cloudflare.ScimConfig? = nil
        ) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.readOnly = readOnly
            self.samlCertificateSet = samlCertificateSet
            self.samlCertificateSetId = samlCertificateSetId
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessSaml.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "onetimepin": .onetimepin
            case "azureAD": .azureAd
            case "saml": .saml
            case "centrify": .centrify
            case "facebook": .facebook
            case "github": .github
            case "google-apps": .googleApps
            case "google": .google
            case "linkedin": .linkedin
            case "oidc": .oidc
            case "duo": .duo
            case "okta": .okta
            case "onelogin": .onelogin
            case "pingone": .pingone
            case "yandex": .yandex
            case "cloudflare": .cloudflare
            case "passkeys": .passkeys
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onetimepin: "onetimepin"
        case .azureAd: "azureAD"
        case .saml: "saml"
        case .centrify: "centrify"
        case .facebook: "facebook"
        case .github: "github"
        case .googleApps: "google-apps"
        case .google: "google"
        case .linkedin: "linkedin"
        case .oidc: "oidc"
        case .duo: "duo"
        case .okta: "okta"
        case .onelogin: "onelogin"
        case .pingone: "pingone"
        case .yandex: "yandex"
        case .cloudflare: "cloudflare"
        case .passkeys: "passkeys"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessSaml {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var attributes: [String]?
        public var emailAttributeName: String?
        public var enableEncryption: Bool?
        public var forceAuthn: Bool?
        public var headerAttributes: [Cloudflare.HeaderAttributes]?
        public var idpPublicCerts: [String]?
        public var issuerUrl: String?
        public var maxSsoUrlLength: Int64?
        public var metadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var signRequest: Bool?
        public var ssoTargetUrl: String?

        public init(
            attributes: [String]? = nil,
            emailAttributeName: String? = nil,
            enableEncryption: Bool? = nil,
            forceAuthn: Bool? = nil,
            headerAttributes: [Cloudflare.HeaderAttributes]? = nil,
            idpPublicCerts: [String]? = nil,
            issuerUrl: String? = nil,
            maxSsoUrlLength: Int64? = nil,
            metadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            signRequest: Bool? = nil,
            ssoTargetUrl: String? = nil
        ) {
            self.attributes = attributes
            self.emailAttributeName = emailAttributeName
            self.enableEncryption = enableEncryption
            self.forceAuthn = forceAuthn
            self.headerAttributes = headerAttributes
            self.idpPublicCerts = idpPublicCerts
            self.issuerUrl = issuerUrl
            self.maxSsoUrlLength = maxSsoUrlLength
            self.metadataUrl = metadataUrl
            self.signRequest = signRequest
            self.ssoTargetUrl = ssoTargetUrl
        }
    }
}

extension Cloudflare.AccessSaml {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onetimepin
        case azureAd
        case saml
        case centrify
        case facebook
        case github
        case googleApps
        case google
        case linkedin
        case oidc
        case duo
        case okta
        case onelogin
        case pingone
        case yandex
        case cloudflare
        case passkeys
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessYandex: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessGenericOauthConfig
        public var name: String
        public var type: Cloudflare.AccessYandex.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessGenericOauthConfig,
            name: String,
            type: Cloudflare.AccessYandex.TypeValue,
            id: String? = nil,
            readOnly: Bool? = nil,
            samlCertificateSet: Cloudflare.AccessSamlCertificateSet? = nil,
            samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            scimConfig: Cloudflare.ScimConfig? = nil
        ) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.readOnly = readOnly
            self.samlCertificateSet = samlCertificateSet
            self.samlCertificateSetId = samlCertificateSetId
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessYandex.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "onetimepin": .onetimepin
            case "azureAD": .azureAd
            case "saml": .saml
            case "centrify": .centrify
            case "facebook": .facebook
            case "github": .github
            case "google-apps": .googleApps
            case "google": .google
            case "linkedin": .linkedin
            case "oidc": .oidc
            case "duo": .duo
            case "okta": .okta
            case "onelogin": .onelogin
            case "pingone": .pingone
            case "yandex": .yandex
            case "cloudflare": .cloudflare
            case "passkeys": .passkeys
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .onetimepin: "onetimepin"
        case .azureAd: "azureAD"
        case .saml: "saml"
        case .centrify: "centrify"
        case .facebook: "facebook"
        case .github: "github"
        case .googleApps: "google-apps"
        case .google: "google"
        case .linkedin: "linkedin"
        case .oidc: "oidc"
        case .duo: "duo"
        case .okta: "okta"
        case .onelogin: "onelogin"
        case .pingone: "pingone"
        case .yandex: "yandex"
        case .cloudflare: "cloudflare"
        case .passkeys: "passkeys"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessYandex {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case onetimepin
        case azureAd
        case saml
        case centrify
        case facebook
        case github
        case googleApps
        case google
        case linkedin
        case oidc
        case duo
        case okta
        case onelogin
        case pingone
        case yandex
        case cloudflare
        case passkeys
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessScimUserListResponse: Hashable, Sendable, JSON.Coded {
        @Named("Resources")
        public var resources: [Cloudflare.AccessScimUser]
        @Named("itemsPerPage")
        public var itemsPerPage: Int64
        public var schemas: [String]
        @Named("startIndex")
        public var startIndex: Int64
        @Named("totalResults")
        public var totalResults: Int64

        public init(resources: [Cloudflare.AccessScimUser], itemsPerPage: Int64, schemas: [String], startIndex: Int64, totalResults: Int64) {
            self.resources = resources
            self.itemsPerPage = itemsPerPage
            self.schemas = schemas
            self.startIndex = startIndex
            self.totalResults = totalResults
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalyticsSqlIntrospectionDataset: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var description: String
        public var hidden: Bool
        public var kind: Cloudflare.AnalyticsSqlIntrospectionDatasetKind
        public var name: String
        public var title: String
        public var attributes: [Cloudflare.AnalyticsSqlAttribute]?
        public var columns: [Cloudflare.AnalyticsSqlIntrospectionColumn]?
        public var customAttributes: [Cloudflare.AnalyticsSqlCustomAttribute]?

        public init(
            category: String,
            description: String,
            hidden: Bool,
            kind: Cloudflare.AnalyticsSqlIntrospectionDatasetKind,
            name: String,
            title: String,
            attributes: [Cloudflare.AnalyticsSqlAttribute]? = nil,
            columns: [Cloudflare.AnalyticsSqlIntrospectionColumn]? = nil,
            customAttributes: [Cloudflare.AnalyticsSqlCustomAttribute]? = nil
        ) {
            self.category = category
            self.description = description
            self.hidden = hidden
            self.kind = kind
            self.name = name
            self.title = title
            self.attributes = attributes
            self.columns = columns
            self.customAttributes = customAttributes
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingSpendPoliciesPolicyActivityEvent: Hashable, Sendable, JSON.Coded {
        public var action: Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Action
        public var actor: String
        public var details: Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details
        public var id: String
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var policyVersion: Int64
        public var productId: String

        @inline(never)
        public init(
            action: Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Action,
            actor: String,
            details: Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details,
            id: String,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            policyVersion: Int64,
            productId: String
        ) {
            self.action = action
            self.actor = actor
            self.details = details
            self.id = id
            self.occurredAt = occurredAt
            self.policyId = policyId
            self.policyVersion = policyVersion
            self.productId = productId
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "created": .created
            case "updated": .updated
            case "enabled": .enabled
            case "disabled": .disabled
            case "deleted": .deleted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .created: "created"
        case .updated: "updated"
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .deleted: "deleted"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details.Before.Action {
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

extension Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details.Before.ProductId {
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

extension Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details.Before {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notification
        case usageBlock
        case other(String)
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details.Before {
    public enum ProductId: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case workers
        case durableObjects
        case other(String)
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Before: Hashable, Sendable, JSON.Coded {
        public var accountId: Int64
        public var action: Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details.Before.Action
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var notificationEmail: String
        public var productId: Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details.Before.ProductId
        public var thresholdCents: Int64
        public var version: Int64
        public var currentState: Cloudflare.BillingSpendPoliciesPolicyCurrentState?

        public init(
            accountId: Int64,
            action: Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details.Before.Action,
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            notificationEmail: String,
            productId: Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details.Before.ProductId,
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

extension Cloudflare.BillingSpendPoliciesPolicyActivityEvent {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case created
        case updated
        case enabled
        case disabled
        case deleted
        case other(String)
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyActivityEvent {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Details: Hashable, Sendable, JSON.Coded {
        public var after: Cloudflare.BillingSpendPoliciesPolicy?
        public var before: Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details.Before?

        public init(after: Cloudflare.BillingSpendPoliciesPolicy? = nil, before: Cloudflare.BillingSpendPoliciesPolicyActivityEvent.Details.Before? = nil) {
            self.after = after
            self.before = before
        }
    }
}
