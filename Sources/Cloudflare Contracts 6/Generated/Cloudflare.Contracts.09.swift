public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Coder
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply.Create
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/settings/content_policies/batch"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Deletes]
        public var patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Patches]
        public var posts: [Cloudflare.EmailSecurityCreateContentPolicy]
        public var puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Puts]

        public init(
            deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Deletes],
            patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Patches],
            posts: [Cloudflare.EmailSecurityCreateContentPolicy],
            puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Puts]
        ) {
            self.deletes = deletes
            self.patches = patches
            self.posts = posts
            self.puts = puts
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply.Create.Success
        public var result: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply.Create.Result?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply.Create.Result? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply.Create.Success,
            result: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply.Create.Result?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Patches.Targets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUBJECT": .subject
            case "BODY": .body
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subject: "SUBJECT"
        case .body: "BODY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Patches {
    public enum Targets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subject
        case body
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Puts.Targets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUBJECT": .subject
            case "BODY": .body
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subject: "SUBJECT"
        case .body: "BODY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Puts {
    public enum Targets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subject
        case body
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deletes: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Patches: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var notes: String?
        public var pattern: String?
        public var targets: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Patches.Targets]?

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            notes: String? = nil,
            pattern: String? = nil,
            targets: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Patches.Targets]? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.enabled = enabled
            self.expiresAt = expiresAt
            self.modifiedAt = modifiedAt
            self.name = name
            self.notes = notes
            self.pattern = pattern
            self.targets = targets
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Puts: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var pattern: String
        public var targets: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Puts.Targets]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notes: String?

        public init(
            enabled: Bool,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            pattern: String,
            targets: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Puts.Targets],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notes: String? = nil
        ) {
            self.enabled = enabled
            self.id = id
            self.name = name
            self.pattern = pattern
            self.targets = targets
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.modifiedAt = modifiedAt
            self.notes = notes
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deletes: [Cloudflare.EmailSecurityDeletedContentPolicy]?
        public var patches: [Cloudflare.EmailSecurityContentPolicy]?
        public var posts: [Cloudflare.EmailSecurityContentPolicy]?
        public var puts: [Cloudflare.EmailSecurityContentPolicy]?

        public init(
            deletes: [Cloudflare.EmailSecurityDeletedContentPolicy]? = nil,
            patches: [Cloudflare.EmailSecurityContentPolicy]? = nil,
            posts: [Cloudflare.EmailSecurityContentPolicy]? = nil,
            puts: [Cloudflare.EmailSecurityContentPolicy]? = nil
        ) {
            self.deletes = deletes
            self.patches = patches
            self.posts = posts
            self.puts = puts
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ContentPolicies: ContentPolicies.Interface, Sendable {
        public protocol Interface {
            var batch: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Create
            func get(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Get
            func update(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Update
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Update
            func delete(
                accountId: String,
                policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Delete
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies: HTTP.Interface {}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/content_policies"
        HTTP.Query.form(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "email-security/settings/content_policies"
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "email-security/settings/content_policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "email-security/settings/content_policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Update.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Update.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "email-security/settings/content_policies"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies {
    public enum Request {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var order: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery.Order?
        public var direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery.Direction?
        public var enabled: Bool?
        public var name: String?
        public var expired: Bool?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            search: String? = nil,
            order: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery.Direction? = nil,
            enabled: Bool? = nil,
            name: String? = nil,
            expired: Bool? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.search = search
            self.order = order
            self.direction = direction
            self.enabled = enabled
            self.name = name
            self.expired = expired
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var name: String
        public var pattern: String
        public var targets: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Create.Targets]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notes: String?

        public init(
            enabled: Bool,
            name: String,
            pattern: String,
            targets: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Create.Targets],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notes: String? = nil
        ) {
            self.enabled = enabled
            self.name = name
            self.pattern = pattern
            self.targets = targets
            self.createdAt = createdAt
            self.expiresAt = expiresAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.notes = notes
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var enabled: Bool?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var name: String?
        public var notes: String?
        public var pattern: String?
        public var targets: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Update.Targets]?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            enabled: Bool? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            name: String? = nil,
            notes: String? = nil,
            pattern: String? = nil,
            targets: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Update.Targets]? = nil
        ) {
            self.createdAt = createdAt
            self.enabled = enabled
            self.expiresAt = expiresAt
            self.id = id
            self.modifiedAt = modifiedAt
            self.name = name
            self.notes = notes
            self.pattern = pattern
            self.targets = targets
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies {
    public enum Reply {}
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo3?
        public var result: [Cloudflare.EmailSecurityContentPolicy]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo3? = nil, result: [Cloudflare.EmailSecurityContentPolicy]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo3?,
            result: [Cloudflare.EmailSecurityContentPolicy]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Create.Success
        public var result: Cloudflare.EmailSecurityContentPolicy?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityContentPolicy? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Create.Success,
            result: Cloudflare.EmailSecurityContentPolicy?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Get.Success
        public var result: Cloudflare.EmailSecurityContentPolicy?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityContentPolicy? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Get.Success,
            result: Cloudflare.EmailSecurityContentPolicy?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Update.Success
        public var result: Cloudflare.EmailSecurityContentPolicy?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityContentPolicy? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Update.Success,
            result: Cloudflare.EmailSecurityContentPolicy?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Delete.Success
        public var result: Cloudflare.EmailSecurityDeletedContentPolicy?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.EmailSecurityDeletedContentPolicy? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Delete.Success,
            result: Cloudflare.EmailSecurityDeletedContentPolicy?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case name
        case createdAt = "created_at"
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.List.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Create.Targets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUBJECT": .subject
            case "BODY": .body
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subject: "SUBJECT"
        case .body: "BODY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Create {
    public enum Targets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subject
        case body
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Create.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Get.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Update.Targets {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SUBJECT": .subject
            case "BODY": .body
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .subject: "SUBJECT"
        case .body: "BODY"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Update {
    public enum Targets: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case subject
        case body
        case other(String)
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Update.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Delete.Success {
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

extension CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
