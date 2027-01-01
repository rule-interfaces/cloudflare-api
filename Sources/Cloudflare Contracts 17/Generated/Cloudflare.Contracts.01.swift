public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_13
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Secrets: Secrets.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseBasicAuthSecretResponse
            func create(
                accountId: String,
                credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseBasicAuthSecretResponse
            func get(
                accountId: String,
                credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                secretId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseBasicAuthSecretResponse
            func delete(
                accountId: String,
                credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                secretId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets: HTTP.Interface {}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/basic-auth-credentials"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "secrets"
        HTTP.Query.form(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseBasicAuthSecretResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseBasicAuthSecretResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cws/basic-auth-credentials"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "secrets"
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseBasicAuthSecretResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseBasicAuthSecretResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/basic-auth-credentials"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "secrets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseBasicAuthSecretResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseBasicAuthSecretResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cws/basic-auth-credentials"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "secrets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeletedResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeletedResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Absent(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery.Order.createdAt)
        public let order: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery.Order
        public var cursor: String?
        public var perPage: Int64?
        public var direction: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery.Direction?

        public init(cursor: String? = nil, perPage: Int64? = nil, direction: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery.Direction? = nil) {
            self.cursor = cursor
            self.perPage = perPage
            self.direction = direction
            self.order = .createdAt
        }

        private init(
            order: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery.Order,
            cursor: String?,
            perPage: Int64?,
            direction: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery.Direction?
        ) {
            self.order = order
            self.cursor = cursor
            self.perPage = perPage
            self.direction = direction
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var password: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(password: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.password = password
            self.expiresAt = expiresAt
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdAt = "created_at"
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.Create: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "password": "hidden",
                "expiresAt": expiresAt as Any,
            ],
            displayStyle: .struct
        )
    }
}

extension CloudflareContracts17.Accounts.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BasicAuthCredentials: BasicAuthCredentials.Interface, Sendable {
        public protocol Interface {
            var secrets: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseBasicAuthCredential
            func create(
                accountId: String,
                _ request: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseBasicAuthCredential
            func get(accountId: String, credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseBasicAuthCredential
            func delete(accountId: String, credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials: HTTP.Interface {}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/basic-auth-credentials"
        HTTP.Query.form(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseBasicAuthCredential.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseBasicAuthCredential.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cws/basic-auth-credentials"
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseBasicAuthCredential.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseBasicAuthCredential.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/basic-auth-credentials"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseBasicAuthCredential.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseBasicAuthCredential.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cws/basic-auth-credentials"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeletedResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeletedResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var order: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery.Order?
        public var direction: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery.Direction?
        public var username: String?
        public var deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery.Direction? = nil,
            username: String? = nil,
            deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.username = username
            self.deploymentId = deploymentId
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var username: String

        public init(username: String) {
            self.username = username
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case username
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.Cws {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseDeployment
            func create(accountId: String, _ request: CloudflareContracts17.Accounts.Cws.Deployments.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeployment
            func get(accountId: String, deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeployment
            func replace(
                accountId: String,
                deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeployment
            func delete(accountId: String, deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments: HTTP.Interface {}

extension CloudflareContracts17.Accounts.Cws.Deployments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/deployments"
        HTTP.Query.form(CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsPageResponseDeployment.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsPageResponseDeployment.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cws/deployments"
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.Deployments.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeployment.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeployment.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cws/deployments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeployment.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeployment.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "cws/deployments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeployment.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeployment.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cws/deployments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.CwsResponseDeletedResult.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.CwsResponseDeletedResult.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var perPage: Int64?
        public var order: CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery.Order?
        public var direction: CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery.Direction?
        public var name: String?

        public init(
            cursor: String? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery.Direction? = nil,
            name: String? = nil
        ) {
            self.cursor = cursor
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.name = name
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var defaultMode: CloudflareContracts17.Accounts.Cws.Deployments.Request.Create.DefaultMode
        public var name: String
        public var basicAuthCredentialIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var description: String?
        public var domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var onErrorAction: CloudflareContracts17.Accounts.Cws.Deployments.Request.Create.OnErrorAction?
        public var policySetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var regoRaiseError: Bool?
        public var tags: [String: String]?

        public init(
            defaultMode: CloudflareContracts17.Accounts.Cws.Deployments.Request.Create.DefaultMode,
            name: String,
            basicAuthCredentialIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            description: String? = nil,
            domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            onErrorAction: CloudflareContracts17.Accounts.Cws.Deployments.Request.Create.OnErrorAction? = nil,
            policySetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            regoRaiseError: Bool? = nil,
            tags: [String: String]? = nil
        ) {
            self.defaultMode = defaultMode
            self.name = name
            self.basicAuthCredentialIds = basicAuthCredentialIds
            self.description = description
            self.domainAclId = domainAclId
            self.onErrorAction = onErrorAction
            self.policySetIds = policySetIds
            self.regoRaiseError = regoRaiseError
            self.tags = tags
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var defaultMode: CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace.DefaultMode
        public var name: String
        public var basicAuthCredentialIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var description: String?
        public var domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var onErrorAction: CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace.OnErrorAction?
        public var policySetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var regoRaiseError: Bool?
        public var tags: [String: String]?

        public init(
            defaultMode: CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace.DefaultMode,
            name: String,
            basicAuthCredentialIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            description: String? = nil,
            domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            onErrorAction: CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace.OnErrorAction? = nil,
            policySetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            regoRaiseError: Bool? = nil,
            tags: [String: String]? = nil
        ) {
            self.defaultMode = defaultMode
            self.name = name
            self.basicAuthCredentialIds = basicAuthCredentialIds
            self.description = description
            self.domainAclId = domainAclId
            self.onErrorAction = onErrorAction
            self.policySetIds = policySetIds
            self.regoRaiseError = regoRaiseError
            self.tags = tags
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
        case updatedAt = "updated_at"
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request.Create.DefaultMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request.Create.OnErrorAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCK": .block
            case "SKIP": .skip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "BLOCK"
        case .skip: "SKIP"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request.Create {
    public enum DefaultMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request.Create {
    public enum OnErrorAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case skip
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace.DefaultMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ALLOW": .allow
            case "BLOCK": .block
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "ALLOW"
        case .block: "BLOCK"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace.OnErrorAction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BLOCK": .block
            case "SKIP": .skip
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "BLOCK"
        case .skip: "SKIP"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace {
    public enum DefaultMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace {
    public enum OnErrorAction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case skip
        case other(String)
    }
}
