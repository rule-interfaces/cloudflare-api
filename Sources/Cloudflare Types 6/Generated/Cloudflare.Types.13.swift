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
    public struct AccessSamlSaasApp2: Hashable, Sendable, JSON.Coded {
        public var authType: Cloudflare.AccessSamlSaasApp2.AuthType?
        public var consumerServiceUrl: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customAttributes: [Cloudflare.AccessSamlSaasApp2.CustomAttributes]?
        public var idpEntityId: String?
        public var nameIdFormat: Cloudflare.AccessSamlSaasApp2.NameIdFormat?
        public var nameIdTransformJsonata: String?
        public var publicKey: String?
        public var spEntityId: String?
        public var ssoEndpoint: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            authType: Cloudflare.AccessSamlSaasApp2.AuthType? = nil,
            consumerServiceUrl: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customAttributes: [Cloudflare.AccessSamlSaasApp2.CustomAttributes]? = nil,
            idpEntityId: String? = nil,
            nameIdFormat: Cloudflare.AccessSamlSaasApp2.NameIdFormat? = nil,
            nameIdTransformJsonata: String? = nil,
            publicKey: String? = nil,
            spEntityId: String? = nil,
            ssoEndpoint: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.authType = authType
            self.consumerServiceUrl = consumerServiceUrl
            self.createdAt = createdAt
            self.customAttributes = customAttributes
            self.idpEntityId = idpEntityId
            self.nameIdFormat = nameIdFormat
            self.nameIdTransformJsonata = nameIdTransformJsonata
            self.publicKey = publicKey
            self.spEntityId = spEntityId
            self.ssoEndpoint = ssoEndpoint
            self.updatedAt = updatedAt
        }
    }
}

extension Cloudflare.AccessSamlSaasApp2.AuthType {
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

extension Cloudflare.AccessSamlSaasApp2.CustomAttributes.NameFormat {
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

extension Cloudflare.AccessSamlSaasApp2.CustomAttributes {
    public enum NameFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case urnOasisNamesTcSaml20AttrnameFormatUnspecified
        case urnOasisNamesTcSaml20AttrnameFormatBasic
        case urnOasisNamesTcSaml20AttrnameFormatUri
        case other(String)
    }
}

extension Cloudflare.AccessSamlSaasApp2.NameIdFormat {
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

extension Cloudflare.AccessSamlSaasApp2 {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saml
        case oidc
        case other(String)
    }
}

extension Cloudflare.AccessSamlSaasApp2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomAttributes: Hashable, Sendable, JSON.Coded {
        public var friendlyName: String?
        public var name: String?
        public var nameFormat: Cloudflare.AccessSamlSaasApp2.CustomAttributes.NameFormat?
        public var required: Bool?
        public var source: Cloudflare.Source2?

        public init(
            friendlyName: String? = nil,
            name: String? = nil,
            nameFormat: Cloudflare.AccessSamlSaasApp2.CustomAttributes.NameFormat? = nil,
            required: Bool? = nil,
            source: Cloudflare.Source2? = nil
        ) {
            self.friendlyName = friendlyName
            self.name = name
            self.nameFormat = nameFormat
            self.required = required
            self.source = source
        }
    }
}

extension Cloudflare.AccessSamlSaasApp2 {
    public enum NameIdFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case id
        case email
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessOidcSaasApp2: Hashable, Sendable, JSON.Coded {
        public var accessTokenLifetime: String?
        public var allowPkceWithoutClientSecret: Bool?
        public var appLauncherUrl: String?
        public var authType: Cloudflare.AccessOidcSaasApp2.AuthType?
        public var clientId: String?
        public var clientSecret: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var customClaims: [Cloudflare.AccessOidcSaasApp2.CustomClaims]?
        public var grantTypes: [Cloudflare.AccessOidcSaasApp2.GrantTypes]?
        public var groupFilterRegex: String?
        public var hybridAndImplicitOptions: Cloudflare.HybridAndImplicitOptions?
        public var publicKey: String?
        public var redirectUris: [String]?
        public var refreshTokenOptions: Cloudflare.RefreshTokenOptions?
        public var scopes: [Cloudflare.AccessOidcSaasApp2.Scopes]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            accessTokenLifetime: String? = nil,
            allowPkceWithoutClientSecret: Bool? = nil,
            appLauncherUrl: String? = nil,
            authType: Cloudflare.AccessOidcSaasApp2.AuthType? = nil,
            clientId: String? = nil,
            clientSecret: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            customClaims: [Cloudflare.AccessOidcSaasApp2.CustomClaims]? = nil,
            grantTypes: [Cloudflare.AccessOidcSaasApp2.GrantTypes]? = nil,
            groupFilterRegex: String? = nil,
            hybridAndImplicitOptions: Cloudflare.HybridAndImplicitOptions? = nil,
            publicKey: String? = nil,
            redirectUris: [String]? = nil,
            refreshTokenOptions: Cloudflare.RefreshTokenOptions? = nil,
            scopes: [Cloudflare.AccessOidcSaasApp2.Scopes]? = nil,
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

extension Cloudflare.AccessOidcSaasApp2.AuthType {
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

extension Cloudflare.AccessOidcSaasApp2.CustomClaims.Scope {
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

extension Cloudflare.AccessOidcSaasApp2.CustomClaims {
    public enum Scope: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case groups
        case profile
        case email
        case openid
        case other(String)
    }
}

extension Cloudflare.AccessOidcSaasApp2.GrantTypes {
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

extension Cloudflare.AccessOidcSaasApp2.Scopes {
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

extension Cloudflare.AccessOidcSaasApp2 {
    public enum AuthType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case saml
        case oidc
        case other(String)
    }
}

extension Cloudflare.AccessOidcSaasApp2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomClaims: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var required: Bool?
        public var scope: Cloudflare.AccessOidcSaasApp2.CustomClaims.Scope?
        public var source: Cloudflare.Source3?

        public init(name: String? = nil, required: Bool? = nil, scope: Cloudflare.AccessOidcSaasApp2.CustomClaims.Scope? = nil, source: Cloudflare.Source3? = nil) {
            self.name = name
            self.required = required
            self.scope = scope
            self.source = source
        }
    }
}

extension Cloudflare.AccessOidcSaasApp2 {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case authorizationCodeWithPkce
        case refreshTokens
        case hybrid
        case implicit
        case other(String)
    }
}

extension Cloudflare.AccessOidcSaasApp2 {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case openid
        case groups
        case email
        case profile
        case other(String)
    }
}

extension Cloudflare.AccessOidcSaasApp2: Swift.CustomReflectable {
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
    public struct AccessAzureAD2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessAzureAD2.Config
        public var name: String
        public var type: Cloudflare.AccessAzureAD2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessAzureAD2.Config, name: String, type: Cloudflare.AccessAzureAD2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessAzureAD2.Config.Prompt {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "login": .login
            case "select_account": .selectAccount
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .login: "login"
        case .selectAccount: "select_account"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAzureAD2.Config {
    public enum Prompt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case login
        case selectAccount
        case none
        case other(String)
    }
}

extension Cloudflare.AccessAzureAD2.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "scopes": scopes as Any,
                "conditionalAccessEnabled": conditionalAccessEnabled as Any,
                "directoryId": directoryId as Any,
                "prompt": prompt as Any,
                "supportGroups": supportGroups as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessAzureAD2.TypeValue {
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
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessAzureAD2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var scopes: [String]?
        public var conditionalAccessEnabled: Bool?
        public var directoryId: String?
        public var prompt: Cloudflare.AccessAzureAD2.Config.Prompt?
        public var supportGroups: Bool?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            scopes: [String]? = nil,
            conditionalAccessEnabled: Bool? = nil,
            directoryId: String? = nil,
            prompt: Cloudflare.AccessAzureAD2.Config.Prompt? = nil,
            supportGroups: Bool? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.conditionalAccessEnabled = conditionalAccessEnabled
            self.directoryId = directoryId
            self.prompt = prompt
            self.supportGroups = supportGroups
        }
    }
}

extension Cloudflare.AccessAzureAD2 {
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
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCentrify2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessCentrify2.Config
        public var name: String
        public var type: Cloudflare.AccessCentrify2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessCentrify2.Config, name: String, type: Cloudflare.AccessCentrify2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessCentrify2.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "scopes": scopes as Any,
                "centrifyAccount": centrifyAccount as Any,
                "centrifyAppId": centrifyAppId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessCentrify2.TypeValue {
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
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessCentrify2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var scopes: [String]?
        public var centrifyAccount: String?
        public var centrifyAppId: String?

        public init(clientId: String? = nil, clientSecret: String? = nil, scopes: [String]? = nil, centrifyAccount: String? = nil, centrifyAppId: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.centrifyAccount = centrifyAccount
            self.centrifyAppId = centrifyAppId
        }
    }
}

extension Cloudflare.AccessCentrify2 {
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
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessFacebook2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessGenericOauthConfig2
        public var name: String
        public var type: Cloudflare.AccessFacebook2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessGenericOauthConfig2, name: String, type: Cloudflare.AccessFacebook2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessFacebook2.TypeValue {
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
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessFacebook2 {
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
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGithub2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessGenericOauthConfig2
        public var name: String
        public var type: Cloudflare.AccessGithub2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessGenericOauthConfig2, name: String, type: Cloudflare.AccessGithub2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessGithub2.TypeValue {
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
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessGithub2 {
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
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGoogle2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessGenericOauthConfig2
        public var name: String
        public var type: Cloudflare.AccessGoogle2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessGenericOauthConfig2, name: String, type: Cloudflare.AccessGoogle2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessGoogle2.TypeValue {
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
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessGoogle2 {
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
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessGoogleApps2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessGoogleApps2.Config
        public var name: String
        public var type: Cloudflare.AccessGoogleApps2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessGoogleApps2.Config, name: String, type: Cloudflare.AccessGoogleApps2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessGoogleApps2.Config.Prompt {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "consent": .consent
            case "select_account": .selectAccount
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .consent: "consent"
        case .selectAccount: "select_account"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessGoogleApps2.Config {
    public enum Prompt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case consent
        case selectAccount
        case other(String)
    }
}

extension Cloudflare.AccessGoogleApps2.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "appsDomain": appsDomain as Any,
                "prompt": prompt as Any,
                "useLoginHint": useLoginHint as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessGoogleApps2.TypeValue {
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
        case .other(let value): value
        }
    }
}

extension Cloudflare.AccessGoogleApps2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var appsDomain: String?
        public var prompt: Cloudflare.AccessGoogleApps2.Config.Prompt?
        public var useLoginHint: Bool?

        public init(clientId: String? = nil, clientSecret: String? = nil, appsDomain: String? = nil, prompt: Cloudflare.AccessGoogleApps2.Config.Prompt? = nil, useLoginHint: Bool? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.appsDomain = appsDomain
            self.prompt = prompt
            self.useLoginHint = useLoginHint
        }
    }
}

extension Cloudflare.AccessGoogleApps2 {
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
        case other(String)
    }
}
