public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts21.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Images: Images.Interface, Sendable {
        public protocol Interface {
            var v1: CloudflareContracts21.Accounts.Images.V1 { get }
            var v2: CloudflareContracts21.Accounts.Images.V2 { get }
        }
    }
}

extension CloudflareContracts21.Accounts.Images: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Infrastructure.Targets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Batch: Batch.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                _ request: [CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Request.ReplaceBody]
            ) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Reply.Replace
            func delete(accountId: String, _ request: CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Request.Delete) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Batch: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "infrastructure/targets/batch"
        HTTP.Body.json([CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Request.ReplaceBody].self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "infrastructure/targets/batch"
        HTTP.Body.json(CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Request.Delete.self)
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Batch {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceBody: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var ip: Cloudflare.InfraIPInfo?
        public var tags: [String: String]?
        public var targetType: CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Request.ReplaceBody.TargetType?

        public init(
            hostname: String,
            ip: Cloudflare.InfraIPInfo? = nil,
            tags: [String: String]? = nil,
            targetType: CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Request.ReplaceBody.TargetType? = nil
        ) {
            self.hostname = hostname
            self.ip = ip
            self.tags = tags
            self.targetType = targetType
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var targetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(targetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.targetIds = targetIds
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Batch {
    public enum Reply {}
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Reply.Replace.Success
        public var result: [Cloudflare.InfraTarget]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.InfraTarget]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Reply.Replace.Success,
            result: [Cloudflare.InfraTarget]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Request.ReplaceBody.TargetType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ip": .ip
            case "hostname": .hostname
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ip: "ip"
        case .hostname: "hostname"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Request.ReplaceBody {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ip
        case hostname
        case other(String)
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Reply.Replace.Success {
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

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BatchDelete: BatchDelete.Interface, Sendable {
        public protocol Interface {
            func create(accountId: String, _ request: CloudflareContracts21.Accounts.Infrastructure.Targets.BatchDelete.Request.Create) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.BatchDelete: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.BatchDelete.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "infrastructure/targets/batch_delete"
        HTTP.Body.json(CloudflareContracts21.Accounts.Infrastructure.Targets.BatchDelete.Request.Create.self)
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.BatchDelete {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.BatchDelete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var targetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]

        public init(targetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) {
            self.targetIds = targetIds
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BatchTags: BatchTags.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Reply.Create
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "infrastructure/targets/batch_tags"
        HTTP.Body.json(CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var items: [Cloudflare.InfraBatchReplaceTargetTagsItem]

        public init(items: [Cloudflare.InfraBatchReplaceTargetTagsItem]) {
            self.items = items
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags {
    public enum Reply {}
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Reply.Create.Success
        public var result: [Cloudflare.InfraTarget]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: [Cloudflare.InfraTarget]? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Reply.Create.Success,
            result: [Cloudflare.InfraTarget]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Reply.Create.Success {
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

extension CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
