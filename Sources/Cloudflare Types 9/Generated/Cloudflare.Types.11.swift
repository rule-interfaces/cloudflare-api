public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ZonesApiResponseSingleId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var success: Bool
        public var result: Cloudflare.ZonesApiResponseSingleId.Result?

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], success: Bool, result: Cloudflare.ZonesApiResponseSingleId.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.ZonesApiResponseSingleId {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: String

        public init(id: String) {
            self.id = id
        }
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessAzureAD: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessAzureAD.Config
        public var name: String
        public var type: Cloudflare.AccessAzureAD.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessAzureAD.Config,
            name: String,
            type: Cloudflare.AccessAzureAD.TypeValue,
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

extension Cloudflare.AccessAzureAD.Config.Prompt {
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

extension Cloudflare.AccessAzureAD.Config {
    public enum Prompt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case login
        case selectAccount
        case none
        case other(String)
    }
}

extension Cloudflare.AccessAzureAD.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "scopes": scopes as Any,
                "claims": claims as Any,
                "emailClaimName": emailClaimName as Any,
                "conditionalAccessEnabled": conditionalAccessEnabled as Any,
                "directoryId": directoryId as Any,
                "prompt": prompt as Any,
                "supportGroups": supportGroups as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessAzureAD.TypeValue {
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

extension Cloudflare.AccessAzureAD {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var scopes: [String]?
        public var claims: [String]?
        public var emailClaimName: String?
        public var conditionalAccessEnabled: Bool?
        public var directoryId: String?
        public var prompt: Cloudflare.AccessAzureAD.Config.Prompt?
        public var supportGroups: Bool?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            scopes: [String]? = nil,
            claims: [String]? = nil,
            emailClaimName: String? = nil,
            conditionalAccessEnabled: Bool? = nil,
            directoryId: String? = nil,
            prompt: Cloudflare.AccessAzureAD.Config.Prompt? = nil,
            supportGroups: Bool? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.claims = claims
            self.emailClaimName = emailClaimName
            self.conditionalAccessEnabled = conditionalAccessEnabled
            self.directoryId = directoryId
            self.prompt = prompt
            self.supportGroups = supportGroups
        }
    }
}

extension Cloudflare.AccessAzureAD {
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
    public struct AccessCentrify: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessCentrify.Config
        public var name: String
        public var type: Cloudflare.AccessCentrify.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessCentrify.Config,
            name: String,
            type: Cloudflare.AccessCentrify.TypeValue,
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

extension Cloudflare.AccessCentrify.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "scopes": scopes as Any,
                "claims": claims as Any,
                "emailClaimName": emailClaimName as Any,
                "centrifyAccount": centrifyAccount as Any,
                "centrifyAppId": centrifyAppId as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessCentrify.TypeValue {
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

extension Cloudflare.AccessCentrify {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var scopes: [String]?
        public var claims: [String]?
        public var emailClaimName: String?
        public var centrifyAccount: String?
        public var centrifyAppId: String?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            scopes: [String]? = nil,
            claims: [String]? = nil,
            emailClaimName: String? = nil,
            centrifyAccount: String? = nil,
            centrifyAppId: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.scopes = scopes
            self.claims = claims
            self.emailClaimName = emailClaimName
            self.centrifyAccount = centrifyAccount
            self.centrifyAppId = centrifyAppId
        }
    }
}

extension Cloudflare.AccessCentrify {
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
    public struct AccessFacebook: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessGenericOauthConfig
        public var name: String
        public var type: Cloudflare.AccessFacebook.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessGenericOauthConfig,
            name: String,
            type: Cloudflare.AccessFacebook.TypeValue,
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

extension Cloudflare.AccessFacebook.TypeValue {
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

extension Cloudflare.AccessFacebook {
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
    public struct AccessGithub: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessGenericOauthConfig
        public var name: String
        public var type: Cloudflare.AccessGithub.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessGenericOauthConfig,
            name: String,
            type: Cloudflare.AccessGithub.TypeValue,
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

extension Cloudflare.AccessGithub.TypeValue {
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

extension Cloudflare.AccessGithub {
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
    public struct AccessGoogle: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessGoogle.Config
        public var name: String
        public var type: Cloudflare.AccessGoogle.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessGoogle.Config,
            name: String,
            type: Cloudflare.AccessGoogle.TypeValue,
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

extension Cloudflare.AccessGoogle.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "claims": claims as Any,
                "emailClaimName": emailClaimName as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessGoogle.TypeValue {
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

extension Cloudflare.AccessGoogle {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var claims: [String]?
        public var emailClaimName: String?

        public init(clientId: String? = nil, clientSecret: String? = nil, claims: [String]? = nil, emailClaimName: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.claims = claims
            self.emailClaimName = emailClaimName
        }
    }
}

extension Cloudflare.AccessGoogle {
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
    public struct AccessGoogleApps: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessGoogleApps.Config
        public var name: String
        public var type: Cloudflare.AccessGoogleApps.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessGoogleApps.Config,
            name: String,
            type: Cloudflare.AccessGoogleApps.TypeValue,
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

extension Cloudflare.AccessGoogleApps.Config.Prompt {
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

extension Cloudflare.AccessGoogleApps.Config {
    public enum Prompt: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case consent
        case selectAccount
        case other(String)
    }
}

extension Cloudflare.AccessGoogleApps.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "claims": claims as Any,
                "emailClaimName": emailClaimName as Any,
                "appsDomain": appsDomain as Any,
                "prompt": prompt as Any,
                "useLoginHint": useLoginHint as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessGoogleApps.TypeValue {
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

extension Cloudflare.AccessGoogleApps {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var claims: [String]?
        public var emailClaimName: String?
        public var appsDomain: String?
        public var prompt: Cloudflare.AccessGoogleApps.Config.Prompt?
        public var useLoginHint: Bool?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            claims: [String]? = nil,
            emailClaimName: String? = nil,
            appsDomain: String? = nil,
            prompt: Cloudflare.AccessGoogleApps.Config.Prompt? = nil,
            useLoginHint: Bool? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.claims = claims
            self.emailClaimName = emailClaimName
            self.appsDomain = appsDomain
            self.prompt = prompt
            self.useLoginHint = useLoginHint
        }
    }
}

extension Cloudflare.AccessGoogleApps {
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
    public struct AccessLinkedin: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessGenericOauthConfig
        public var name: String
        public var type: Cloudflare.AccessLinkedin.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessGenericOauthConfig,
            name: String,
            type: Cloudflare.AccessLinkedin.TypeValue,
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

extension Cloudflare.AccessLinkedin.TypeValue {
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

extension Cloudflare.AccessLinkedin {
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
    public struct AccessOidc: Hashable, Sendable, JSON.Coded {
        public var config: Cloudflare.AccessOidc.Config
        public var name: String
        public var type: Cloudflare.AccessOidc.TypeValue
        public var id: String?
        public var readOnly: Bool?
        public var samlCertificateSet: Cloudflare.AccessSamlCertificateSet?
        public var samlCertificateSetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var scimConfig: Cloudflare.ScimConfig?

        public init(
            config: Cloudflare.AccessOidc.Config,
            name: String,
            type: Cloudflare.AccessOidc.TypeValue,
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

extension Cloudflare.AccessOidc.Config: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "clientId": clientId as Any,
                "clientSecret": clientSecret.map { _ in "hidden" } as Any,
                "claims": claims as Any,
                "emailClaimName": emailClaimName as Any,
                "authUrl": authUrl as Any,
                "certsUrl": certsUrl as Any,
                "pkceEnabled": pkceEnabled as Any,
                "publicClient": publicClient as Any,
                "scopes": scopes as Any,
                "tokenUrl": tokenUrl as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension Cloudflare.AccessOidc.TypeValue {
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

extension Cloudflare.AccessOidc {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var clientId: String?
        public var clientSecret: String?
        public var claims: [String]?
        public var emailClaimName: String?
        public var authUrl: String?
        public var certsUrl: String?
        public var pkceEnabled: Bool?
        public var publicClient: Bool?
        public var scopes: [String]?
        public var tokenUrl: String?

        public init(
            clientId: String? = nil,
            clientSecret: String? = nil,
            claims: [String]? = nil,
            emailClaimName: String? = nil,
            authUrl: String? = nil,
            certsUrl: String? = nil,
            pkceEnabled: Bool? = nil,
            publicClient: Bool? = nil,
            scopes: [String]? = nil,
            tokenUrl: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.claims = claims
            self.emailClaimName = emailClaimName
            self.authUrl = authUrl
            self.certsUrl = certsUrl
            self.pkceEnabled = pkceEnabled
            self.publicClient = publicClient
            self.scopes = scopes
            self.tokenUrl = tokenUrl
        }
    }
}

extension Cloudflare.AccessOidc {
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
