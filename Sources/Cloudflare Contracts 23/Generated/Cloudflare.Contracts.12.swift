public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts23.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Networkquality: Networkquality.Interface, Sendable {
        public protocol Interface {
            var settings: CloudflareContracts23.Accounts.Networkquality.Settings { get }
            var token: CloudflareContracts23.Accounts.Networkquality.Token { get }
        }
    }
}

extension CloudflareContracts23.Accounts.Networkquality: HTTP.Interface {}

extension CloudflareContracts23.Accounts.OauthClients {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RotateSecret: RotateSecret.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, oauthClientId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamOauthClientRotateSecretResponse
            func delete(accountId: String, oauthClientId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId
        }
    }
}

extension CloudflareContracts23.Accounts.OauthClients.RotateSecret: HTTP.Interface {}

extension CloudflareContracts23.Accounts.OauthClients.RotateSecret.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "oauth_clients"
        \.oauthClientId
        "rotate_secret"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamOauthClientRotateSecretResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamOauthClientRotateSecretResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.OauthClients.RotateSecret.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "oauth_clients"
        \.oauthClientId
        "rotate_secret"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OauthClients: OauthClients.Interface, Sendable {
        public protocol Interface {
            var rotateSecret: CloudflareContracts23.Accounts.OauthClients.RotateSecret { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionOauthClientResponse
            func create(accountId: String, _ request: CloudflareContracts23.Accounts.OauthClients.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleOauthClientCreateResponse
            func get(accountId: String, oauthClientId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleOauthClientResponse
            func update(
                accountId: String,
                oauthClientId: String,
                _ request: CloudflareContracts23.Accounts.OauthClients.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleOauthClientResponse
            func delete(accountId: String, oauthClientId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId
        }
    }
}

extension CloudflareContracts23.Accounts.OauthClients: HTTP.Interface {}

extension CloudflareContracts23.Accounts.OauthClients.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "oauth_clients"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamCollectionOauthClientResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamCollectionOauthClientResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "oauth_clients"
        HTTP.Body.json(CloudflareContracts23.Accounts.OauthClients.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleOauthClientCreateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleOauthClientCreateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "oauth_clients"
        \.oauthClientId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleOauthClientResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleOauthClientResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "oauth_clients"
        \.oauthClientId
        HTTP.Body.json(CloudflareContracts23.Accounts.OauthClients.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleOauthClientResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleOauthClientResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "oauth_clients"
        \.oauthClientId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts23.Accounts.OauthClients {
    public enum Request {}
}

extension CloudflareContracts23.Accounts.OauthClients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientName: String
        public var grantTypes: [CloudflareContracts23.Accounts.OauthClients.Request.Create.GrantTypes]
        public var redirectUris: [String]
        public var responseTypes: [CloudflareContracts23.Accounts.OauthClients.Request.Create.ResponseTypes]
        public var scopes: [String]
        public var tokenEndpointAuthMethod: CloudflareContracts23.Accounts.OauthClients.Request.Create.TokenEndpointAuthMethod
        public var allowedCorsOrigins: [String]?
        public var clientUri: String?
        public var logoUri: String?
        public var optionalScopes: [String]?
        public var policyUri: String?
        public var postLogoutRedirectUris: [String]?
        public var tosUri: String?

        public init(
            clientName: String,
            grantTypes: [CloudflareContracts23.Accounts.OauthClients.Request.Create.GrantTypes],
            redirectUris: [String],
            responseTypes: [CloudflareContracts23.Accounts.OauthClients.Request.Create.ResponseTypes],
            scopes: [String],
            tokenEndpointAuthMethod: CloudflareContracts23.Accounts.OauthClients.Request.Create.TokenEndpointAuthMethod,
            allowedCorsOrigins: [String]? = nil,
            clientUri: String? = nil,
            logoUri: String? = nil,
            optionalScopes: [String]? = nil,
            policyUri: String? = nil,
            postLogoutRedirectUris: [String]? = nil,
            tosUri: String? = nil
        ) {
            self.clientName = clientName
            self.grantTypes = grantTypes
            self.redirectUris = redirectUris
            self.responseTypes = responseTypes
            self.scopes = scopes
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.allowedCorsOrigins = allowedCorsOrigins
            self.clientUri = clientUri
            self.logoUri = logoUri
            self.optionalScopes = optionalScopes
            self.policyUri = policyUri
            self.postLogoutRedirectUris = postLogoutRedirectUris
            self.tosUri = tosUri
        }
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var allowedCorsOrigins: [String]?
        public var clientName: String?
        public var clientUri: String?
        public var grantTypes: [CloudflareContracts23.Accounts.OauthClients.Request.Update.GrantTypes]?
        public var logoUri: String?
        public var optionalScopes: [String]?
        public var policyUri: String?
        public var postLogoutRedirectUris: [String]?
        public var redirectUris: [String]?
        public var responseTypes: [CloudflareContracts23.Accounts.OauthClients.Request.Update.ResponseTypes]?
        public var scopes: [String]?
        public var tokenEndpointAuthMethod: CloudflareContracts23.Accounts.OauthClients.Request.Update.TokenEndpointAuthMethod?
        public var tosUri: String?
        public var visibility: String?

        public init(
            allowedCorsOrigins: [String]? = nil,
            clientName: String? = nil,
            clientUri: String? = nil,
            grantTypes: [CloudflareContracts23.Accounts.OauthClients.Request.Update.GrantTypes]? = nil,
            logoUri: String? = nil,
            optionalScopes: [String]? = nil,
            policyUri: String? = nil,
            postLogoutRedirectUris: [String]? = nil,
            redirectUris: [String]? = nil,
            responseTypes: [CloudflareContracts23.Accounts.OauthClients.Request.Update.ResponseTypes]? = nil,
            scopes: [String]? = nil,
            tokenEndpointAuthMethod: CloudflareContracts23.Accounts.OauthClients.Request.Update.TokenEndpointAuthMethod? = nil,
            tosUri: String? = nil,
            visibility: String? = nil
        ) {
            self.allowedCorsOrigins = allowedCorsOrigins
            self.clientName = clientName
            self.clientUri = clientUri
            self.grantTypes = grantTypes
            self.logoUri = logoUri
            self.optionalScopes = optionalScopes
            self.policyUri = policyUri
            self.postLogoutRedirectUris = postLogoutRedirectUris
            self.redirectUris = redirectUris
            self.responseTypes = responseTypes
            self.scopes = scopes
            self.tokenEndpointAuthMethod = tokenEndpointAuthMethod
            self.tosUri = tosUri
            self.visibility = visibility
        }
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request.Create.GrantTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization_code": .authorizationCode
            case "refresh_token": .refreshToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationCode: "authorization_code"
        case .refreshToken: "refresh_token"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request.Create.ResponseTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "token": .token
            case "id_token": .idToken
            case "code": .code
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .token: "token"
        case .idToken: "id_token"
        case .code: "code"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request.Create.TokenEndpointAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "client_secret_basic": .clientSecretBasic
            case "client_secret_post": .clientSecretPost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .clientSecretBasic: "client_secret_basic"
        case .clientSecretPost: "client_secret_post"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request.Create {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case refreshToken
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request.Create {
    public enum ResponseTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case token
        case idToken
        case code
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request.Create {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request.Update.GrantTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization_code": .authorizationCode
            case "refresh_token": .refreshToken
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationCode: "authorization_code"
        case .refreshToken: "refresh_token"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request.Update.ResponseTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "token": .token
            case "id_token": .idToken
            case "code": .code
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .token: "token"
        case .idToken: "id_token"
        case .code: "code"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request.Update.TokenEndpointAuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "client_secret_basic": .clientSecretBasic
            case "client_secret_post": .clientSecretPost
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .clientSecretBasic: "client_secret_basic"
        case .clientSecretPost: "client_secret_post"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request.Update {
    public enum GrantTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case refreshToken
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request.Update {
    public enum ResponseTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case token
        case idToken
        case code
        case other(String)
    }
}

extension CloudflareContracts23.Accounts.OauthClients.Request.Update {
    public enum TokenEndpointAuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case clientSecretBasic
        case clientSecretPost
        case other(String)
    }
}
