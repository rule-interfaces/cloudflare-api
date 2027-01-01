public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessLinkedin2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessGenericOauthConfig2
        public var name: String
        public var type: Cloudflare.AccessLinkedin2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessGenericOauthConfig2, name: String, type: Cloudflare.AccessLinkedin2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessLinkedin2.TypeValue {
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

extension Cloudflare.AccessLinkedin2 {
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
    public struct AccessOidc2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessOidc2.Config
        public var name: String
        public var type: Cloudflare.AccessOidc2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessOidc2.Config, name: String, type: Cloudflare.AccessOidc2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessOidc2.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "authUrl": authUrl as Any,
                "certsUrl": certsUrl as Any,
                "claims": claims as Any,
                "pkceEnabled": pkceEnabled as Any,
                "publicClient": publicClient as Any,
                "scopes": scopes as Any,
                "tokenUrl": tokenUrl as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessOidc2.TypeValue {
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

extension Cloudflare.AccessOidc2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var authUrl: String?
        public var certsUrl: String?
        public var claims: [String]?
        public var pkceEnabled: Bool?
        public var publicClient: Bool?
        public var scopes: [String]?
        public var tokenUrl: String?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            authUrl: String? = nil,
            certsUrl: String? = nil,
            claims: [String]? = nil,
            pkceEnabled: Bool? = nil,
            publicClient: Bool? = nil,
            scopes: [String]? = nil,
            tokenUrl: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.authUrl = authUrl
            self.certsUrl = certsUrl
            self.claims = claims
            self.pkceEnabled = pkceEnabled
            self.publicClient = publicClient
            self.scopes = scopes
            self.tokenUrl = tokenUrl
        }
    }
}

extension Cloudflare.AccessOidc2 {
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
    public struct AccessDuo2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.Config2
        public var name: String
        public let type: Cloudflare.AccessDuo2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.Config2, name: String, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.id = id
            self.scimConfig = scimConfig
            self.type = .duo
        }

        private init(config: Cloudflare.Config2, name: String, type: Cloudflare.AccessDuo2.TypeValue, id: String?, scimConfig: Cloudflare.ScimConfig?) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessDuo2.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessDuo2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duo
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessOkta2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessOkta2.Config
        public var name: String
        public var type: Cloudflare.AccessOkta2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessOkta2.Config, name: String, type: Cloudflare.AccessOkta2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessOkta2.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "scopes": scopes as Any,
                "oktaAccount": oktaAccount as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessOkta2.TypeValue {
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

extension Cloudflare.AccessOkta2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var scopes: [String]?
        public var oktaAccount: String?

        public init(clientId: String? = nil, clientSecret: String? = nil, scopes: [String]? = nil, oktaAccount: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.oktaAccount = oktaAccount
        }
    }
}

extension Cloudflare.AccessOkta2 {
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
    public struct AccessOnelogin2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessOnelogin2.Config
        public var name: String
        public var type: Cloudflare.AccessOnelogin2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessOnelogin2.Config, name: String, type: Cloudflare.AccessOnelogin2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessOnelogin2.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "scopes": scopes as Any,
                "oneloginAccount": oneloginAccount as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessOnelogin2.TypeValue {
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

extension Cloudflare.AccessOnelogin2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var scopes: [String]?
        public var oneloginAccount: String?

        public init(clientId: String? = nil, clientSecret: String? = nil, scopes: [String]? = nil, oneloginAccount: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.oneloginAccount = oneloginAccount
        }
    }
}

extension Cloudflare.AccessOnelogin2 {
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
    public struct AccessPingone2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessPingone2.Config
        public var name: String
        public var type: Cloudflare.AccessPingone2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessPingone2.Config, name: String, type: Cloudflare.AccessPingone2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessPingone2.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "scopes": scopes as Any,
                "pingEnvId": pingEnvId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessPingone2.TypeValue {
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

extension Cloudflare.AccessPingone2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var scopes: [String]?
        public var pingEnvId: String?

        public init(clientId: String? = nil, clientSecret: String? = nil, scopes: [String]? = nil, pingEnvId: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.pingEnvId = pingEnvId
        }
    }
}

extension Cloudflare.AccessPingone2 {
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
    public struct AccessSaml2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessSaml2.Config
        public var name: String
        public var type: Cloudflare.AccessSaml2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessSaml2.Config, name: String, type: Cloudflare.AccessSaml2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessSaml2.TypeValue {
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

extension Cloudflare.AccessSaml2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var attributes: [String]?
        public var emailAttributeName: String?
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

extension Cloudflare.AccessSaml2 {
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
    public struct AccessYandex2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessGenericOauthConfig2
        public var name: String
        public var type: Cloudflare.AccessYandex2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.AccessGenericOauthConfig2, name: String, type: Cloudflare.AccessYandex2.TypeValue, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessYandex2.TypeValue {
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

extension Cloudflare.AccessYandex2 {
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
    public struct AccessOnetimepin2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.Config3
        public var name: String
        public let type: Cloudflare.AccessOnetimepin2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.Config3, name: String, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.id = id
            self.scimConfig = scimConfig
            self.type = .onetimepin
        }

        private init(config: Cloudflare.Config3, name: String, type: Cloudflare.AccessOnetimepin2.TypeValue, id: String?, scimConfig: Cloudflare.ScimConfig?) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessOnetimepin2.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessOnetimepin2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onetimepin
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCloudflare2: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.Config
        public var name: String
        public let type: Cloudflare.AccessCloudflare2.TypeValue
        public var id: String?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(config: Cloudflare.Config, name: String, id: String? = nil, scimConfig: Cloudflare.ScimConfig? = nil) {
            self.config = config
            self.name = name
            self.id = id
            self.scimConfig = scimConfig
            self.type = .cloudflare
        }

        private init(config: Cloudflare.Config, name: String, type: Cloudflare.AccessCloudflare2.TypeValue, id: String?, scimConfig: Cloudflare.ScimConfig?) {
            self.config = config
            self.name = name
            self.type = type
            self.id = id
            self.scimConfig = scimConfig
        }
    }
}

extension Cloudflare.AccessCloudflare2.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessCloudflare2 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflare
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessOrganizations2: Hashable, Sendable, JSON.Coded {
        public var authDomain: String?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var denyUnmatchedRequests: Bool?
        public var denyUnmatchedRequestsExemptedZoneNames: [String]?
        public var isUiReadOnly: Bool?
        public var loginDesign: Cloudflare.AccessLoginDesign?
        public var name: String?
        public var strictServiceTokenAuth: Bool?
        public var uiReadOnlyToggleReason: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var userSeatExpirationInactiveTime: String?

        public init(
            authDomain: String? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            denyUnmatchedRequests: Bool? = nil,
            denyUnmatchedRequestsExemptedZoneNames: [String]? = nil,
            isUiReadOnly: Bool? = nil,
            loginDesign: Cloudflare.AccessLoginDesign? = nil,
            name: String? = nil,
            strictServiceTokenAuth: Bool? = nil,
            uiReadOnlyToggleReason: String? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            userSeatExpirationInactiveTime: String? = nil
        ) {
            self.authDomain = authDomain
            self.createdAt = createdAt
            self.denyUnmatchedRequests = denyUnmatchedRequests
            self.denyUnmatchedRequestsExemptedZoneNames = denyUnmatchedRequestsExemptedZoneNames
            self.isUiReadOnly = isUiReadOnly
            self.loginDesign = loginDesign
            self.name = name
            self.strictServiceTokenAuth = strictServiceTokenAuth
            self.uiReadOnlyToggleReason = uiReadOnlyToggleReason
            self.updatedAt = updatedAt
            self.userSeatExpirationInactiveTime = userSeatExpirationInactiveTime
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiAuditUserAgentRules: Hashable, Sendable, JSON.Coded {
        public var allow: [String]
        public var disallow: [String]
        @Named("contentSignals")
        public var contentSignals: Cloudflare.AiAuditContentSignal?
        @Named("crawlDelay")
        public var crawlDelay: Double?

        public init(allow: [String], disallow: [String], contentSignals: Cloudflare.AiAuditContentSignal? = nil, crawlDelay: Double? = nil) {
            self.allow = allow
            self.disallow = disallow
            self.contentSignals = contentSignals
            self.crawlDelay = crawlDelay
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldConfiguration: Hashable, Sendable, JSON.Coded {
        public var authIdCharacteristics: [Cloudflare.ApiShieldConfiguration.AuthIdCharacteristics]

        public init(authIdCharacteristics: [Cloudflare.ApiShieldConfiguration.AuthIdCharacteristics]) {
            self.authIdCharacteristics = authIdCharacteristics
        }
    }
}

extension Cloudflare.ApiShieldConfiguration.AuthIdCharacteristics {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("jwt") { return .apiShieldAuthIdCharacteristicJwtClaim(try Cloudflare.ApiShieldAuthIdCharacteristicJwtClaim.coder.parse(json: json)) }
                if json.isObject && Cloudflare.has(json, ["type", "name"]) { return .apiShieldAuthIdCharacteristic(try Cloudflare.ApiShieldAuthIdCharacteristic.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiShieldAuthIdCharacteristic(let value): try Cloudflare.ApiShieldAuthIdCharacteristic.coder.json(value)
                case .apiShieldAuthIdCharacteristicJwtClaim(let value): try Cloudflare.ApiShieldAuthIdCharacteristicJwtClaim.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.ApiShieldConfiguration {
    public enum AuthIdCharacteristics: Hashable, Sendable, JSON.Coded {
        indirect case apiShieldAuthIdCharacteristic(Cloudflare.ApiShieldAuthIdCharacteristic)
        indirect case apiShieldAuthIdCharacteristicJwtClaim(Cloudflare.ApiShieldAuthIdCharacteristicJwtClaim)
        case other(JSON)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOperationSchemas: Hashable, Sendable, JSON.Coded {
        public var learned: Cloudflare.ApiShieldOperationSchemaFragment?
        public var uploaded: Cloudflare.ApiShieldOperationSchemaFragment?

        public init(learned: Cloudflare.ApiShieldOperationSchemaFragment? = nil, uploaded: Cloudflare.ApiShieldOperationSchemaFragment? = nil) {
            self.learned = learned
            self.uploaded = uploaded
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiShieldOldSchemaUploadDetailsWarningsOnly: Hashable, Sendable, JSON.Coded {
        public var warnings: [Cloudflare.ApiShieldOldSchemaUploadLogEvent]?

        public init(warnings: [Cloudflare.ApiShieldOldSchemaUploadLogEvent]? = nil) {
            self.warnings = warnings
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsSchemasRatePlan: Hashable, Sendable, JSON.Coded {
        public var components: [Cloudflare.BillSubsPlanComponentValue]?
        public var currency: String?
        public var duration: Double?
        public var frequency: Cloudflare.BillSubsSchemasRatePlan.Frequency?
        public var id: String?
        public var name: String?

        public init(
            components: [Cloudflare.BillSubsPlanComponentValue]? = nil,
            currency: String? = nil,
            duration: Double? = nil,
            frequency: Cloudflare.BillSubsSchemasRatePlan.Frequency? = nil,
            id: String? = nil,
            name: String? = nil
        ) {
            self.components = components
            self.currency = currency
            self.duration = duration
            self.frequency = frequency
            self.id = id
            self.name = name
        }
    }
}

extension Cloudflare.BillSubsSchemasRatePlan.Frequency {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "weekly": .weekly
            case "monthly": .monthly
            case "quarterly": .quarterly
            case "yearly": .yearly
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .weekly: "weekly"
        case .monthly: "monthly"
        case .quarterly: "quarterly"
        case .yearly: "yearly"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BillSubsSchemasRatePlan {
    public enum Frequency: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case weekly
        case monthly
        case quarterly
        case yearly
        case other(String)
    }
}
