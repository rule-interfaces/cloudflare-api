public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_4
public import Cloudflare_Types_7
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

extension CloudflareContracts21.Accounts.Infrastructure {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Targets: Targets.Interface, Sendable {
        public protocol Interface {
            var batch: CloudflareContracts21.Accounts.Infrastructure.Targets.Batch { get }
            var batchDelete: CloudflareContracts21.Accounts.Infrastructure.Targets.BatchDelete { get }
            var batchTags: CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Create
            func get(accountId: String, targetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Get
            func replace(
                accountId: String,
                targetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ request: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Replace
            func delete(accountId: String, targetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets: HTTP.Interface {}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "infrastructure/targets"
        HTTP.Query.form(CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "infrastructure/targets"
        HTTP.Body.json(CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "infrastructure/targets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/infrastructure/targets/batch")
        "client/v4/accounts"
        \.accountId
        "infrastructure/targets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        HTTP.Body.json(CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("client/v4/accounts/{}/infrastructure/targets/batch")
        "client/v4/accounts"
        \.accountId
        "infrastructure/targets"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets {
    public enum Request {}
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var hostname: String?
        public var hostnameContains: String?
        public var virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var ipV4: String?
        public var ipV6: String?
        public var createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var ips: [String]?
        public var targetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]?
        public var ipLike: String?
        public var ipv4Start: String?
        public var ipv4End: String?
        public var ipv6Start: String?
        public var ipv6End: String?
        public var tag: [String]?
        public var targetType: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.TargetType?
        public var hostnameSuffix: String?
        public var page: Int32?
        public var perPage: Int32?
        public var order: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.Order?
        public var direction: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.Direction?

        public init(
            hostname: String? = nil,
            hostnameContains: String? = nil,
            virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            ipV4: String? = nil,
            ipV6: String? = nil,
            createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            ips: [String]? = nil,
            targetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
            ipLike: String? = nil,
            ipv4Start: String? = nil,
            ipv4End: String? = nil,
            ipv6Start: String? = nil,
            ipv6End: String? = nil,
            tag: [String]? = nil,
            targetType: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.TargetType? = nil,
            hostnameSuffix: String? = nil,
            page: Int32? = nil,
            perPage: Int32? = nil,
            order: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.Direction? = nil
        ) {
            self.hostname = hostname
            self.hostnameContains = hostnameContains
            self.virtualNetworkId = virtualNetworkId
            self.ipV4 = ipV4
            self.ipV6 = ipV6
            self.createdBefore = createdBefore
            self.createdAfter = createdAfter
            self.modifiedBefore = modifiedBefore
            self.modifiedAfter = modifiedAfter
            self.ips = ips
            self.targetIds = targetIds
            self.ipLike = ipLike
            self.ipv4Start = ipv4Start
            self.ipv4End = ipv4End
            self.ipv6Start = ipv6Start
            self.ipv6End = ipv6End
            self.tag = tag
            self.targetType = targetType
            self.hostnameSuffix = hostnameSuffix
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var ip: Cloudflare.InfraIPInfo?
        public var tags: [String: String]?
        public var targetType: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Create.TargetType?

        public init(
            hostname: String,
            ip: Cloudflare.InfraIPInfo? = nil,
            tags: [String: String]? = nil,
            targetType: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Create.TargetType? = nil
        ) {
            self.hostname = hostname
            self.ip = ip
            self.tags = tags
            self.targetType = targetType
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var hostname: String
        public var ip: Cloudflare.InfraIPInfo?
        public var tags: [String: String]?
        public var targetType: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Replace.TargetType?

        public init(
            hostname: String,
            ip: Cloudflare.InfraIPInfo? = nil,
            tags: [String: String]? = nil,
            targetType: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Replace.TargetType? = nil
        ) {
            self.hostname = hostname
            self.ip = ip
            self.tags = tags
            self.targetType = targetType
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets {
    public enum Reply {}
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.List.Success
        public var resultInfo: Cloudflare.ResultInfo?
        public var result: [Cloudflare.InfraTarget]?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], resultInfo: Cloudflare.ResultInfo? = nil, result: [Cloudflare.InfraTarget]? = nil) {
            self.errors = errors
            self.messages = messages
            self.resultInfo = resultInfo
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.List.Success,
            resultInfo: Cloudflare.ResultInfo?,
            result: [Cloudflare.InfraTarget]?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.resultInfo = resultInfo
            self.result = result
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Create.Success
        public var result: Cloudflare.InfraTarget?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.InfraTarget? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Create.Success,
            result: Cloudflare.InfraTarget?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Get.Success
        public var result: Cloudflare.InfraTarget?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.InfraTarget? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Get.Success, result: Cloudflare.InfraTarget?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Replace.Success
        public var result: Cloudflare.InfraTarget?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.InfraTarget? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Replace.Success,
            result: Cloudflare.InfraTarget?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.TargetType {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery {
    public enum TargetType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case ip
        case hostname
        case all
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case hostname
        case createdAt = "created_at"
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.List.Success {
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

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Create.TargetType {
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

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Create {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ip
        case hostname
        case other(String)
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Create.Success {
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

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Get.Success {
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

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Replace.TargetType {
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

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Replace {
    public enum TargetType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ip
        case hostname
        case other(String)
    }
}

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Replace.Success {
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

extension CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Replace {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
