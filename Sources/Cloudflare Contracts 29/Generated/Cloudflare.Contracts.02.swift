public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import Form
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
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

extension CloudflareContracts29.Accounts.Tokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PermissionGroups: PermissionGroups.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts29.Accounts.Tokens.PermissionGroups.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.IamPermissionsGroupResponseCollection
        }
    }
}

extension CloudflareContracts29.Accounts.Tokens.PermissionGroups: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Tokens.PermissionGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "tokens/permission_groups"
        HTTP.Query.form(CloudflareContracts29.Accounts.Tokens.PermissionGroups.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamPermissionsGroupResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamPermissionsGroupResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Tokens.PermissionGroups {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Tokens.PermissionGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var scope: String?

        public init(name: String? = nil, scope: String? = nil) {
            self.name = name
            self.scope = scope
        }
    }
}

extension CloudflareContracts29.Accounts.Tokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Verify: Verify.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamTokenVerifyResponseSingleSegment
        }
    }
}

extension CloudflareContracts29.Accounts.Tokens.Verify: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Tokens.Verify.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "tokens/verify"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamTokenVerifyResponseSingleSegment.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamTokenVerifyResponseSingleSegment.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Tokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Value: Value.Interface, Sendable {
        public protocol Interface {
            func replace(accountId: String, tokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamResponseSingleValue
        }
    }
}

extension CloudflareContracts29.Accounts.Tokens.Value: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Tokens.Value.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "tokens"
        \.tokenId
        "value"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamResponseSingleValue.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamResponseSingleValue.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            var permissionGroups: CloudflareContracts29.Accounts.Tokens.PermissionGroups { get }
            var verify: CloudflareContracts29.Accounts.Tokens.Verify { get }
            var value: CloudflareContracts29.Accounts.Tokens.Value { get }
            func list(accountId: String, _ query: CloudflareContracts29.Accounts.Tokens.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionTokensResponse
            func create(accountId: String, _ request: CloudflareContracts29.Accounts.Tokens.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleTokenCreateResponse
            func get(accountId: String, tokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleTokenResponse
            func replace(accountId: String, tokenId: String, _ request: CloudflareContracts29.Accounts.Tokens.Request.Replace) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleTokenResponse
            func delete(accountId: String, tokenId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId
        }
    }
}

extension CloudflareContracts29.Accounts.Tokens: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Tokens.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "tokens"
        HTTP.Query.form(CloudflareContracts29.Accounts.Tokens.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamCollectionTokensResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamCollectionTokensResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Tokens.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "tokens"
        HTTP.Body.json(CloudflareContracts29.Accounts.Tokens.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleTokenCreateResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleTokenCreateResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Tokens.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/tokens/permission_groups", "client/v4/accounts/{}/tokens/verify")
        "client/v4/accounts"
        \.accountId
        "tokens"
        \.tokenId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleTokenResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleTokenResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Tokens.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "tokens"
        \.tokenId
        HTTP.Body.json(CloudflareContracts29.Accounts.Tokens.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleTokenResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleTokenResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Tokens.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "tokens"
        \.tokenId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamApiResponseSingleId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamApiResponseSingleId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Tokens {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Tokens.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var direction: CloudflareContracts29.Accounts.Tokens.Request.ListQuery.Direction?
        public var includeExpired: Bool?

        public init(page: Int64? = nil, perPage: Int64? = nil, direction: CloudflareContracts29.Accounts.Tokens.Request.ListQuery.Direction? = nil, includeExpired: Bool? = nil) {
            self.page = page
            self.perPage = perPage
            self.direction = direction
            self.includeExpired = includeExpired
        }
    }
}

extension CloudflareContracts29.Accounts.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources]
        public var condition: Cloudflare.IamCondition?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            name: String,
            policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources],
            condition: Cloudflare.IamCondition? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.name = name
            self.policies = policies
            self.condition = condition
            self.expiresOn = expiresOn
            self.notBefore = notBefore
        }
    }
}

extension CloudflareContracts29.Accounts.Tokens.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources]
        public var condition: Cloudflare.IamCondition?
        public var creatorEmailAtCreation: String?
        public var expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: String?
        public var issuedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var lastUsedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var provisionerId: String?
        public var provisionerType: String?
        public var status: CloudflareContracts29.Accounts.Tokens.Request.Replace.Status?
        public var tokenPrefix: String?
        public var tokenSuffix: String?

        public init(
            name: String,
            policies: [Cloudflare.IamPolicyWithPermissionGroupsAndResources],
            condition: Cloudflare.IamCondition? = nil,
            creatorEmailAtCreation: String? = nil,
            expiresOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: String? = nil,
            issuedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            lastUsedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            provisionerId: String? = nil,
            provisionerType: String? = nil,
            status: CloudflareContracts29.Accounts.Tokens.Request.Replace.Status? = nil,
            tokenPrefix: String? = nil,
            tokenSuffix: String? = nil
        ) {
            self.name = name
            self.policies = policies
            self.condition = condition
            self.creatorEmailAtCreation = creatorEmailAtCreation
            self.expiresOn = expiresOn
            self.id = id
            self.issuedOn = issuedOn
            self.lastUsedOn = lastUsedOn
            self.modifiedOn = modifiedOn
            self.notBefore = notBefore
            self.provisionerId = provisionerId
            self.provisionerType = provisionerType
            self.status = status
            self.tokenPrefix = tokenPrefix
            self.tokenSuffix = tokenSuffix
        }
    }
}

extension CloudflareContracts29.Accounts.Tokens.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts29.Accounts.Tokens.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts29.Accounts.Tokens.Request.Replace.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "disabled": .disabled
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .disabled: "disabled"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts29.Accounts.Tokens.Request.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case disabled
        case expired
        case other(String)
    }
}

extension CloudflareContracts29.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Triggers: Triggers.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> Cloudflare.WorGetScriptTriggersReply
            func replace(accountId: String, scriptName: String, _ request: [Cloudflare.Triggers]) async throws(Cloudflare.Failure) -> Cloudflare.WorGetScriptTriggersReply
            func update(accountId: String, scriptName: String, _ request: [Cloudflare.Triggers]) async throws(Cloudflare.Failure) -> Cloudflare.WorGetScriptTriggersReply
            func delete(accountId: String, scriptName: String) async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Triggers.Reply.Delete
        }
    }
}

extension CloudflareContracts29.Accounts.Triggers: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Triggers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "triggers"
        \.scriptName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorGetScriptTriggersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorGetScriptTriggersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Triggers.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "triggers"
        \.scriptName
        HTTP.Body.json([Cloudflare.Triggers].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorGetScriptTriggersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorGetScriptTriggersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Triggers.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "triggers"
        \.scriptName
        HTTP.Body.json([Cloudflare.Triggers].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorGetScriptTriggersReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorGetScriptTriggersReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Triggers.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "triggers"
        \.scriptName
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts29.Accounts.Triggers.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts29.Accounts.Triggers.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Triggers {
    public enum Reply {}
}

extension CloudflareContracts29.Accounts.Triggers.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors3]
        public var messages: [Cloudflare.Errors3]
        public var result: CloudflareContracts29.Accounts.Triggers.Reply.Delete.Result
        public let success: CloudflareContracts29.Accounts.Triggers.Reply.Delete.Success
        public var resultInfo: Cloudflare.ResultInfo12?

        public init(errors: [Cloudflare.Errors3], messages: [Cloudflare.Errors3], result: CloudflareContracts29.Accounts.Triggers.Reply.Delete.Result, resultInfo: Cloudflare.ResultInfo12? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors3],
            messages: [Cloudflare.Errors3],
            result: CloudflareContracts29.Accounts.Triggers.Reply.Delete.Result,
            success: CloudflareContracts29.Accounts.Triggers.Reply.Delete.Success,
            resultInfo: Cloudflare.ResultInfo12?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts29.Accounts.Triggers.Reply.Delete.Success {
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

extension CloudflareContracts29.Accounts.Triggers.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deleted: Int64

        public init(deleted: Int64) {
            self.deleted = deleted
        }
    }
}

extension CloudflareContracts29.Accounts.Triggers.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts29.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tunnels: Tunnels.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, _ query: CloudflareContracts29.Accounts.Tunnels.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.TunnelTunnelResponseCollection
        }
    }
}

extension CloudflareContracts29.Accounts.Tunnels: HTTP.Interface {}

extension CloudflareContracts29.Accounts.Tunnels.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "tunnels"
        HTTP.Query.form(CloudflareContracts29.Accounts.Tunnels.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelTunnelResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelTunnelResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts29.Accounts.Tunnels {
    public enum Request {}
}

extension CloudflareContracts29.Accounts.Tunnels.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var isDeleted: Bool?
        public var existedAt: String?
        public var uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var wasActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var wasInactiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var includePrefix: String?
        public var excludePrefix: String?
        public var tunTypes: [CloudflareContracts29.Accounts.Tunnels.Request.ListQuery.TunTypes]?
        public var status: CloudflareContracts29.Accounts.Tunnels.Request.ListQuery.Status?
        public var perPage: Int64?
        public var page: Double?

        public init(
            name: String? = nil,
            isDeleted: Bool? = nil,
            existedAt: String? = nil,
            uuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            wasActiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            wasInactiveAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            includePrefix: String? = nil,
            excludePrefix: String? = nil,
            tunTypes: [CloudflareContracts29.Accounts.Tunnels.Request.ListQuery.TunTypes]? = nil,
            status: CloudflareContracts29.Accounts.Tunnels.Request.ListQuery.Status? = nil,
            perPage: Int64? = nil,
            page: Double? = nil
        ) {
            self.name = name
            self.isDeleted = isDeleted
            self.existedAt = existedAt
            self.uuid = uuid
            self.wasActiveAt = wasActiveAt
            self.wasInactiveAt = wasInactiveAt
            self.includePrefix = includePrefix
            self.excludePrefix = excludePrefix
            self.tunTypes = tunTypes
            self.status = status
            self.perPage = perPage
            self.page = page
        }
    }
}

extension CloudflareContracts29.Accounts.Tunnels.Request.ListQuery.TunTypes {
    public var description: String { rawValue }
}

extension CloudflareContracts29.Accounts.Tunnels.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts29.Accounts.Tunnels.Request.ListQuery {
    public enum TunTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cfdTunnel = "cfd_tunnel"
        case warpConnector = "warp_connector"
        case warp
        case magic
        case ipSec = "ip_sec"
        case gre
        case cni
    }
}

extension CloudflareContracts29.Accounts.Tunnels.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case inactive
        case degraded
        case healthy
        case down
    }
}
