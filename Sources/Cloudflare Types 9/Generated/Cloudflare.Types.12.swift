public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessDuo: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.Config2
        public var name: String
        public let type: Cloudflare.AccessDuo.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.Config2,
            name: String,
            id: String? = nil,
            readOnly: Bool? = nil,
            samlCertificateSet: Cloudflare.AccessSamlCertificateSet? = nil,
            samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            scimConfig: Cloudflare.ScimConfig? = nil
        ) {
            self.config = config
            self.name = name
            self.id = id
            self.readOnly = readOnly
            self.samlCertificateSet = samlCertificateSet
            self.samlCertificateSetId = samlCertificateSetId
            self.scimConfig = scimConfig
            self.type = .duo
        }

        private init(
            config: Cloudflare.Config2,
            name: String,
            type: Cloudflare.AccessDuo.TypeValue,
            id: String?,
            readOnly: Bool?,
            samlCertificateSet: Cloudflare.AccessSamlCertificateSet?,
            samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            scimConfig: Cloudflare.ScimConfig?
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

extension Cloudflare.AccessDuo.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessDuo {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duo
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessOkta: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessOkta.Config
        public var name: String
        public var type: Cloudflare.AccessOkta.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessOkta.Config,
            name: String,
            type: Cloudflare.AccessOkta.TypeValue,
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

extension Cloudflare.AccessOkta.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "scopes": scopes as Any,
                "claims": claims as Any,
                "emailClaimName": emailClaimName as Any,
                "authorizationServerId": authorizationServerId as Any,
                "oktaAccount": oktaAccount as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessOkta.TypeValue {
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

extension Cloudflare.AccessOkta {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var scopes: [String]?
        public var claims: [String]?
        public var emailClaimName: String?
        public var authorizationServerId: String?
        public var oktaAccount: String?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            scopes: [String]? = nil,
            claims: [String]? = nil,
            emailClaimName: String? = nil,
            authorizationServerId: String? = nil,
            oktaAccount: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.claims = claims
            self.emailClaimName = emailClaimName
            self.authorizationServerId = authorizationServerId
            self.oktaAccount = oktaAccount
        }
    }
}

extension Cloudflare.AccessOkta {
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
    public struct AccessOnelogin: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessOnelogin.Config
        public var name: String
        public var type: Cloudflare.AccessOnelogin.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessOnelogin.Config,
            name: String,
            type: Cloudflare.AccessOnelogin.TypeValue,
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

extension Cloudflare.AccessOnelogin.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "scopes": scopes as Any,
                "claims": claims as Any,
                "emailClaimName": emailClaimName as Any,
                "oneloginAccount": oneloginAccount as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessOnelogin.TypeValue {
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

extension Cloudflare.AccessOnelogin {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var scopes: [String]?
        public var claims: [String]?
        public var emailClaimName: String?
        public var oneloginAccount: String?

        public init(clientId: String? = nil, clientSecret: String? = nil, scopes: [String]? = nil, claims: [String]? = nil, emailClaimName: String? = nil, oneloginAccount: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.claims = claims
            self.emailClaimName = emailClaimName
            self.oneloginAccount = oneloginAccount
        }
    }
}

extension Cloudflare.AccessOnelogin {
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
    public struct AccessPingone: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessPingone.Config
        public var name: String
        public var type: Cloudflare.AccessPingone.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessPingone.Config,
            name: String,
            type: Cloudflare.AccessPingone.TypeValue,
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

extension Cloudflare.AccessPingone.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "scopes": scopes as Any,
                "claims": claims as Any,
                "emailClaimName": emailClaimName as Any,
                "pingEnvId": pingEnvId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessPingone.TypeValue {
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

extension Cloudflare.AccessPingone {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var scopes: [String]?
        public var claims: [String]?
        public var emailClaimName: String?
        public var pingEnvId: String?

        public init(clientId: String? = nil, clientSecret: String? = nil, scopes: [String]? = nil, claims: [String]? = nil, emailClaimName: String? = nil, pingEnvId: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.claims = claims
            self.emailClaimName = emailClaimName
            self.pingEnvId = pingEnvId
        }
    }
}

extension Cloudflare.AccessPingone {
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
    public struct AccessOnetimepin: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.Config3
        public var name: String
        public let type: Cloudflare.AccessOnetimepin.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.Config3,
            name: String,
            id: String? = nil,
            readOnly: Bool? = nil,
            samlCertificateSet: Cloudflare.AccessSamlCertificateSet? = nil,
            samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            scimConfig: Cloudflare.ScimConfig? = nil
        ) {
            self.config = config
            self.name = name
            self.id = id
            self.readOnly = readOnly
            self.samlCertificateSet = samlCertificateSet
            self.samlCertificateSetId = samlCertificateSetId
            self.scimConfig = scimConfig
            self.type = .onetimepin
        }

        private init(
            config: Cloudflare.Config3,
            name: String,
            type: Cloudflare.AccessOnetimepin.TypeValue,
            id: String?,
            readOnly: Bool?,
            samlCertificateSet: Cloudflare.AccessSamlCertificateSet?,
            samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            scimConfig: Cloudflare.ScimConfig?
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

extension Cloudflare.AccessOnetimepin.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessOnetimepin {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case onetimepin
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessCloudflare: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.Config
        public var name: String
        public let type: Cloudflare.AccessCloudflare.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.Config,
            name: String,
            id: String? = nil,
            readOnly: Bool? = nil,
            samlCertificateSet: Cloudflare.AccessSamlCertificateSet? = nil,
            samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            scimConfig: Cloudflare.ScimConfig? = nil
        ) {
            self.config = config
            self.name = name
            self.id = id
            self.readOnly = readOnly
            self.samlCertificateSet = samlCertificateSet
            self.samlCertificateSetId = samlCertificateSetId
            self.scimConfig = scimConfig
            self.type = .cloudflare
        }

        private init(
            config: Cloudflare.Config,
            name: String,
            type: Cloudflare.AccessCloudflare.TypeValue,
            id: String?,
            readOnly: Bool?,
            samlCertificateSet: Cloudflare.AccessSamlCertificateSet?,
            samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            scimConfig: Cloudflare.ScimConfig?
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

extension Cloudflare.AccessCloudflare.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessCloudflare {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudflare
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessPasskeys: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessPasskeys.Config
        public var name: String
        public let type: Cloudflare.AccessPasskeys.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessPasskeys.Config,
            name: String,
            id: String? = nil,
            readOnly: Bool? = nil,
            samlCertificateSet: Cloudflare.AccessSamlCertificateSet? = nil,
            samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            scimConfig: Cloudflare.ScimConfig? = nil
        ) {
            self.config = config
            self.name = name
            self.id = id
            self.readOnly = readOnly
            self.samlCertificateSet = samlCertificateSet
            self.samlCertificateSetId = samlCertificateSetId
            self.scimConfig = scimConfig
            self.type = .passkeys
        }

        private init(
            config: Cloudflare.AccessPasskeys.Config,
            name: String,
            type: Cloudflare.AccessPasskeys.TypeValue,
            id: String?,
            readOnly: Bool?,
            samlCertificateSet: Cloudflare.AccessSamlCertificateSet?,
            samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            scimConfig: Cloudflare.ScimConfig?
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

extension Cloudflare.AccessPasskeys.TypeValue {
    public var description: String { rawValue }
}

extension Cloudflare.AccessPasskeys {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var loginPageAutoPrompt: Bool?
        public var redirectUrl: String?

        public init(loginPageAutoPrompt: Bool? = nil, redirectUrl: String? = nil) {
            self.loginPageAutoPrompt = loginPageAutoPrompt
            self.redirectUrl = redirectUrl
        }
    }
}

extension Cloudflare.AccessPasskeys {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkeys
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebCrawler: Hashable, Sendable, JSON.Coded {
        public var discoverOptions: Cloudflare.WebCrawler.DiscoverOptions?
        public var parseOptions: Cloudflare.ParseOptions?
        public var parseType: Cloudflare.WebCrawler.ParseType?

        public init(discoverOptions: Cloudflare.WebCrawler.DiscoverOptions? = nil, parseOptions: Cloudflare.ParseOptions? = nil, parseType: Cloudflare.WebCrawler.ParseType? = nil) {
            self.discoverOptions = discoverOptions
            self.parseOptions = parseOptions
            self.parseType = parseType
        }
    }
}

extension Cloudflare.WebCrawler.DiscoverOptions.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "all": .all
            case "sitemaps": .sitemaps
            case "links": .links
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .all: "all"
        case .sitemaps: "sitemaps"
        case .links: "links"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WebCrawler.DiscoverOptions {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case all
        case sitemaps
        case links
        case other(String)
    }
}

extension Cloudflare.WebCrawler.ParseType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sitemap": .sitemap
            case "discover": .discover
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sitemap: "sitemap"
        case .discover: "discover"
        case .other(let value): value
        }
    }
}

extension Cloudflare.WebCrawler {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DiscoverOptions: Hashable, Sendable, JSON.Coded {
        public var depth: Int64?
        public var includeExternalLinks: Bool?
        public var includeSubdomains: Bool?
        public var limit: Int64?
        public var maxAge: Int64?
        public var source: Cloudflare.WebCrawler.DiscoverOptions.Source?

        public init(
            depth: Int64? = nil,
            includeExternalLinks: Bool? = nil,
            includeSubdomains: Bool? = nil,
            limit: Int64? = nil,
            maxAge: Int64? = nil,
            source: Cloudflare.WebCrawler.DiscoverOptions.Source? = nil
        ) {
            self.depth = depth
            self.includeExternalLinks = includeExternalLinks
            self.includeSubdomains = includeSubdomains
            self.limit = limit
            self.maxAge = maxAge
            self.source = source
        }
    }
}

extension Cloudflare.WebCrawler {
    public enum ParseType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sitemap
        case discover
        case other(String)
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AaaPolicies: Hashable, Sendable, JSON.Coded {
        public var alertInterval: String?
        public var alertType: Cloudflare.AaaPolicies.AlertType?
        public var created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var enabled: Bool?
        public var filters: Cloudflare.AaaFilters?
        public var id: String?
        public var mechanisms: Cloudflare.AaaMechanisms?
        public var modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?

        @inline(never)
        public init(
            alertInterval: String? = nil,
            alertType: Cloudflare.AaaPolicies.AlertType? = nil,
            created: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            filters: Cloudflare.AaaFilters? = nil,
            id: String? = nil,
            mechanisms: Cloudflare.AaaMechanisms? = nil,
            modified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil
        ) {
            self.alertInterval = alertInterval
            self.alertType = alertType
            self.created = created
            self.description = description
            self.enabled = enabled
            self.filters = filters
            self.id = id
            self.mechanisms = mechanisms
            self.modified = modified
            self.name = name
        }
    }
}

extension Cloudflare.AaaPolicies.AlertType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abuse_report_alert": .abuseReportAlert
            case "access_custom_certificate_expiration_type": .accessCustomCertificateExpirationType
            case "advanced_ddos_attack_l4_alert": .advancedDdosAttackL4Alert
            case "advanced_ddos_attack_l7_alert": .advancedDdosAttackL7Alert
            case "advanced_http_alert_error": .advancedHttpAlertError
            case "attack_lifecycle": .attackLifecycle
            case "bgp_advertisement_change": .bgpAdvertisementChange
            case "bgp_hijack_notification": .bgpHijackNotification
            case "billing_budget_alert": .billingBudgetAlert
            case "billing_usage_alert": .billingUsageAlert
            case "block_notification_block_removed": .blockNotificationBlockRemoved
            case "block_notification_new_block": .blockNotificationNewBlock
            case "block_notification_review_rejected": .blockNotificationReviewRejected
            case "bot_traffic_basic_alert": .botTrafficBasicAlert
            case "brand_protection_alert": .brandProtectionAlert
            case "brand_protection_digest": .brandProtectionDigest
            case "casb_weekly_digest": .casbWeeklyDigest
            case "clickhouse_alert_fw_anomaly": .clickhouseAlertFwAnomaly
            case "clickhouse_alert_fw_ent_anomaly": .clickhouseAlertFwEntAnomaly
            case "closed_port_scan_alert": .closedPortScanAlert
            case "cloudforce_one_request_notification": .cloudforceOneRequestNotification
            case "cmd_managed_defense_notification": .cmdManagedDefenseNotification
            case "cni_maintenance_notification": .cniMaintenanceNotification
            case "containers_security_alert": .containersSecurityAlert
            case "custom_analytics": .customAnalytics
            case "custom_bot_detection_alert": .customBotDetectionAlert
            case "custom_ssl_certificate_event_type": .customSslCertificateEventType
            case "dedicated_ssl_certificate_event_type": .dedicatedSslCertificateEventType
            case "device_connectivity_anomaly_alert": .deviceConnectivityAnomalyAlert
            case "dex_device_connectivity_alert": .dexDeviceConnectivityAlert
            case "dex_synthetic_test_availability_alert": .dexSyntheticTestAvailabilityAlert
            case "dex_synthetic_test_latency_alert": .dexSyntheticTestLatencyAlert
            case "dos_attack_l4": .dosAttackL4
            case "dos_attack_l7": .dosAttackL7
            case "executive_communications": .executiveCommunications
            case "expiring_service_token_alert": .expiringServiceTokenAlert
            case "failing_logpush_job_disabled_alert": .failingLogpushJobDisabledAlert
            case "fbm_auto_advertisement": .fbmAutoAdvertisement
            case "fbm_dosd_attack": .fbmDosdAttack
            case "fbm_volumetric_attack": .fbmVolumetricAttack
            case "health_check_status_notification": .healthCheckStatusNotification
            case "hostname_aop_custom_certificate_expiration_type": .hostnameAopCustomCertificateExpirationType
            case "http_alert_edge_error": .httpAlertEdgeError
            case "http_alert_origin_error": .httpAlertOriginError
            case "image_notification": .imageNotification
            case "image_resizing_notification": .imageResizingNotification
            case "incident_alert": .incidentAlert
            case "leaked_service_token_alert": .leakedServiceTokenAlert
            case "load_balancing_health_alert": .loadBalancingHealthAlert
            case "load_balancing_pool_enablement_alert": .loadBalancingPoolEnablementAlert
            case "log_explorer_ingest_rate_limit": .logExplorerIngestRateLimit
            case "log_explorer_scheduled_query_results_alert": .logExplorerScheduledQueryResultsAlert
            case "logo_match_alert": .logoMatchAlert
            case "magic_endpoint_healthcheck_alert": .magicEndpointHealthcheckAlert
            case "magic_tunnel_health_check_event": .magicTunnelHealthCheckEvent
            case "magic_wan_tunnel_health": .magicWanTunnelHealth
            case "maintenance_event_notification": .maintenanceEventNotification
            case "mtls_certificate_store_certificate_expiration_type": .mtlsCertificateStoreCertificateExpirationType
            case "open_port_scan_alert": .openPortScanAlert
            case "pages_event_alert": .pagesEventAlert
            case "radar_notification": .radarNotification
            case "real_origin_monitoring": .realOriginMonitoring
            case "scriptmonitor_alert_new_code_change_detections": .scriptmonitorAlertNewCodeChangeDetections
            case "scriptmonitor_alert_new_hosts": .scriptmonitorAlertNewHosts
            case "scriptmonitor_alert_new_malicious_hosts": .scriptmonitorAlertNewMaliciousHosts
            case "scriptmonitor_alert_new_malicious_scripts": .scriptmonitorAlertNewMaliciousScripts
            case "scriptmonitor_alert_new_malicious_url": .scriptmonitorAlertNewMaliciousUrl
            case "scriptmonitor_alert_new_max_length_resource_url": .scriptmonitorAlertNewMaxLengthResourceUrl
            case "scriptmonitor_alert_new_resources": .scriptmonitorAlertNewResources
            case "secondary_dns_all_primaries_failing": .secondaryDnsAllPrimariesFailing
            case "secondary_dns_primaries_failing": .secondaryDnsPrimariesFailing
            case "secondary_dns_warning": .secondaryDnsWarning
            case "secondary_dns_zone_successfully_updated": .secondaryDnsZoneSuccessfullyUpdated
            case "secondary_dns_zone_validation_warning": .secondaryDnsZoneValidationWarning
            case "security_insights_alert": .securityInsightsAlert
            case "sentinel_alert": .sentinelAlert
            case "stakeout_credential_leak_alert": .stakeoutCredentialLeakAlert
            case "stakeout_saved_query_daily_digest_alert": .stakeoutSavedQueryDailyDigestAlert
            case "stakeout_saved_query_immediate_alert": .stakeoutSavedQueryImmediateAlert
            case "stream_live_notifications": .streamLiveNotifications
            case "synthetic_test_latency_alert": .syntheticTestLatencyAlert
            case "synthetic_test_low_availability_alert": .syntheticTestLowAvailabilityAlert
            case "traffic_anomalies_alert": .trafficAnomaliesAlert
            case "tunnel_health_event": .tunnelHealthEvent
            case "tunnel_update_event": .tunnelUpdateEvent
            case "universal_ssl_event_type": .universalSslEventType
            case "web_analytics_metrics_update": .webAnalyticsMetricsUpdate
            case "workers_for_platforms_security_alert": .workersForPlatformsSecurityAlert
            case "workers_observability_alert": .workersObservabilityAlert
            case "workers_observability_real_time_issue": .workersObservabilityRealTimeIssue
            case "zone_aop_custom_certificate_expiration_type": .zoneAopCustomCertificateExpirationType
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abuseReportAlert: "abuse_report_alert"
        case .accessCustomCertificateExpirationType: "access_custom_certificate_expiration_type"
        case .advancedDdosAttackL4Alert: "advanced_ddos_attack_l4_alert"
        case .advancedDdosAttackL7Alert: "advanced_ddos_attack_l7_alert"
        case .advancedHttpAlertError: "advanced_http_alert_error"
        case .attackLifecycle: "attack_lifecycle"
        case .bgpAdvertisementChange: "bgp_advertisement_change"
        case .bgpHijackNotification: "bgp_hijack_notification"
        case .billingBudgetAlert: "billing_budget_alert"
        case .billingUsageAlert: "billing_usage_alert"
        case .blockNotificationBlockRemoved: "block_notification_block_removed"
        case .blockNotificationNewBlock: "block_notification_new_block"
        case .blockNotificationReviewRejected: "block_notification_review_rejected"
        case .botTrafficBasicAlert: "bot_traffic_basic_alert"
        case .brandProtectionAlert: "brand_protection_alert"
        case .brandProtectionDigest: "brand_protection_digest"
        case .casbWeeklyDigest: "casb_weekly_digest"
        case .clickhouseAlertFwAnomaly: "clickhouse_alert_fw_anomaly"
        case .clickhouseAlertFwEntAnomaly: "clickhouse_alert_fw_ent_anomaly"
        case .closedPortScanAlert: "closed_port_scan_alert"
        case .cloudforceOneRequestNotification: "cloudforce_one_request_notification"
        case .cmdManagedDefenseNotification: "cmd_managed_defense_notification"
        case .cniMaintenanceNotification: "cni_maintenance_notification"
        case .containersSecurityAlert: "containers_security_alert"
        case .customAnalytics: "custom_analytics"
        case .customBotDetectionAlert: "custom_bot_detection_alert"
        case .customSslCertificateEventType: "custom_ssl_certificate_event_type"
        case .dedicatedSslCertificateEventType: "dedicated_ssl_certificate_event_type"
        case .deviceConnectivityAnomalyAlert: "device_connectivity_anomaly_alert"
        case .dexDeviceConnectivityAlert: "dex_device_connectivity_alert"
        case .dexSyntheticTestAvailabilityAlert: "dex_synthetic_test_availability_alert"
        case .dexSyntheticTestLatencyAlert: "dex_synthetic_test_latency_alert"
        case .dosAttackL4: "dos_attack_l4"
        case .dosAttackL7: "dos_attack_l7"
        case .executiveCommunications: "executive_communications"
        case .expiringServiceTokenAlert: "expiring_service_token_alert"
        case .failingLogpushJobDisabledAlert: "failing_logpush_job_disabled_alert"
        case .fbmAutoAdvertisement: "fbm_auto_advertisement"
        case .fbmDosdAttack: "fbm_dosd_attack"
        case .fbmVolumetricAttack: "fbm_volumetric_attack"
        case .healthCheckStatusNotification: "health_check_status_notification"
        case .hostnameAopCustomCertificateExpirationType: "hostname_aop_custom_certificate_expiration_type"
        case .httpAlertEdgeError: "http_alert_edge_error"
        case .httpAlertOriginError: "http_alert_origin_error"
        case .imageNotification: "image_notification"
        case .imageResizingNotification: "image_resizing_notification"
        case .incidentAlert: "incident_alert"
        case .leakedServiceTokenAlert: "leaked_service_token_alert"
        case .loadBalancingHealthAlert: "load_balancing_health_alert"
        case .loadBalancingPoolEnablementAlert: "load_balancing_pool_enablement_alert"
        case .logExplorerIngestRateLimit: "log_explorer_ingest_rate_limit"
        case .logExplorerScheduledQueryResultsAlert: "log_explorer_scheduled_query_results_alert"
        case .logoMatchAlert: "logo_match_alert"
        case .magicEndpointHealthcheckAlert: "magic_endpoint_healthcheck_alert"
        case .magicTunnelHealthCheckEvent: "magic_tunnel_health_check_event"
        case .magicWanTunnelHealth: "magic_wan_tunnel_health"
        case .maintenanceEventNotification: "maintenance_event_notification"
        case .mtlsCertificateStoreCertificateExpirationType: "mtls_certificate_store_certificate_expiration_type"
        case .openPortScanAlert: "open_port_scan_alert"
        case .pagesEventAlert: "pages_event_alert"
        case .radarNotification: "radar_notification"
        case .realOriginMonitoring: "real_origin_monitoring"
        case .scriptmonitorAlertNewCodeChangeDetections: "scriptmonitor_alert_new_code_change_detections"
        case .scriptmonitorAlertNewHosts: "scriptmonitor_alert_new_hosts"
        case .scriptmonitorAlertNewMaliciousHosts: "scriptmonitor_alert_new_malicious_hosts"
        case .scriptmonitorAlertNewMaliciousScripts: "scriptmonitor_alert_new_malicious_scripts"
        case .scriptmonitorAlertNewMaliciousUrl: "scriptmonitor_alert_new_malicious_url"
        case .scriptmonitorAlertNewMaxLengthResourceUrl: "scriptmonitor_alert_new_max_length_resource_url"
        case .scriptmonitorAlertNewResources: "scriptmonitor_alert_new_resources"
        case .secondaryDnsAllPrimariesFailing: "secondary_dns_all_primaries_failing"
        case .secondaryDnsPrimariesFailing: "secondary_dns_primaries_failing"
        case .secondaryDnsWarning: "secondary_dns_warning"
        case .secondaryDnsZoneSuccessfullyUpdated: "secondary_dns_zone_successfully_updated"
        case .secondaryDnsZoneValidationWarning: "secondary_dns_zone_validation_warning"
        case .securityInsightsAlert: "security_insights_alert"
        case .sentinelAlert: "sentinel_alert"
        case .stakeoutCredentialLeakAlert: "stakeout_credential_leak_alert"
        case .stakeoutSavedQueryDailyDigestAlert: "stakeout_saved_query_daily_digest_alert"
        case .stakeoutSavedQueryImmediateAlert: "stakeout_saved_query_immediate_alert"
        case .streamLiveNotifications: "stream_live_notifications"
        case .syntheticTestLatencyAlert: "synthetic_test_latency_alert"
        case .syntheticTestLowAvailabilityAlert: "synthetic_test_low_availability_alert"
        case .trafficAnomaliesAlert: "traffic_anomalies_alert"
        case .tunnelHealthEvent: "tunnel_health_event"
        case .tunnelUpdateEvent: "tunnel_update_event"
        case .universalSslEventType: "universal_ssl_event_type"
        case .webAnalyticsMetricsUpdate: "web_analytics_metrics_update"
        case .workersForPlatformsSecurityAlert: "workers_for_platforms_security_alert"
        case .workersObservabilityAlert: "workers_observability_alert"
        case .workersObservabilityRealTimeIssue: "workers_observability_real_time_issue"
        case .zoneAopCustomCertificateExpirationType: "zone_aop_custom_certificate_expiration_type"
        case .other(let value): value
        }
    }
}

extension Cloudflare.AaaPolicies {
    public enum AlertType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abuseReportAlert
        case accessCustomCertificateExpirationType
        case advancedDdosAttackL4Alert
        case advancedDdosAttackL7Alert
        case advancedHttpAlertError
        case attackLifecycle
        case bgpAdvertisementChange
        case bgpHijackNotification
        case billingBudgetAlert
        case billingUsageAlert
        case blockNotificationBlockRemoved
        case blockNotificationNewBlock
        case blockNotificationReviewRejected
        case botTrafficBasicAlert
        case brandProtectionAlert
        case brandProtectionDigest
        case casbWeeklyDigest
        case clickhouseAlertFwAnomaly
        case clickhouseAlertFwEntAnomaly
        case closedPortScanAlert
        case cloudforceOneRequestNotification
        case cmdManagedDefenseNotification
        case cniMaintenanceNotification
        case containersSecurityAlert
        case customAnalytics
        case customBotDetectionAlert
        case customSslCertificateEventType
        case dedicatedSslCertificateEventType
        case deviceConnectivityAnomalyAlert
        case dexDeviceConnectivityAlert
        case dexSyntheticTestAvailabilityAlert
        case dexSyntheticTestLatencyAlert
        case dosAttackL4
        case dosAttackL7
        case executiveCommunications
        case expiringServiceTokenAlert
        case failingLogpushJobDisabledAlert
        case fbmAutoAdvertisement
        case fbmDosdAttack
        case fbmVolumetricAttack
        case healthCheckStatusNotification
        case hostnameAopCustomCertificateExpirationType
        case httpAlertEdgeError
        case httpAlertOriginError
        case imageNotification
        case imageResizingNotification
        case incidentAlert
        case leakedServiceTokenAlert
        case loadBalancingHealthAlert
        case loadBalancingPoolEnablementAlert
        case logExplorerIngestRateLimit
        case logExplorerScheduledQueryResultsAlert
        case logoMatchAlert
        case magicEndpointHealthcheckAlert
        case magicTunnelHealthCheckEvent
        case magicWanTunnelHealth
        case maintenanceEventNotification
        case mtlsCertificateStoreCertificateExpirationType
        case openPortScanAlert
        case pagesEventAlert
        case radarNotification
        case realOriginMonitoring
        case scriptmonitorAlertNewCodeChangeDetections
        case scriptmonitorAlertNewHosts
        case scriptmonitorAlertNewMaliciousHosts
        case scriptmonitorAlertNewMaliciousScripts
        case scriptmonitorAlertNewMaliciousUrl
        case scriptmonitorAlertNewMaxLengthResourceUrl
        case scriptmonitorAlertNewResources
        case secondaryDnsAllPrimariesFailing
        case secondaryDnsPrimariesFailing
        case secondaryDnsWarning
        case secondaryDnsZoneSuccessfullyUpdated
        case secondaryDnsZoneValidationWarning
        case securityInsightsAlert
        case sentinelAlert
        case stakeoutCredentialLeakAlert
        case stakeoutSavedQueryDailyDigestAlert
        case stakeoutSavedQueryImmediateAlert
        case streamLiveNotifications
        case syntheticTestLatencyAlert
        case syntheticTestLowAvailabilityAlert
        case trafficAnomaliesAlert
        case tunnelHealthEvent
        case tunnelUpdateEvent
        case universalSslEventType
        case webAnalyticsMetricsUpdate
        case workersForPlatformsSecurityAlert
        case workersObservabilityAlert
        case workersObservabilityRealTimeIssue
        case zoneAopCustomCertificateExpirationType
        case other(String)
    }
}
