public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts13.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditLogs: AuditLogs.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.AaaAuditLogsResponseCollection
        }
    }
}

extension CloudflareContracts13.Accounts.AuditLogs: HTTP.Interface {}

extension CloudflareContracts13.Accounts.AuditLogs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "audit_logs"
        HTTP.Query.form(CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.self)
    }
}

extension CloudflareContracts13.Accounts.AuditLogs {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.AuditLogs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var id: String?
        public var export: Bool?
        @Named("action.type")
        public var actionType: String?
        @Named("actor.ip")
        public var actorIp: String?
        @Named("actor.email")
        public var actorEmail: Coder::Coder.Text<Email::Email.Address>?
        public var since: CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.Since?
        public var before: CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.Before?
        @Named("zone.name")
        public var zoneName: String?
        public var direction: CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.Direction?
        public var perPage: Int64?
        public var page: Int64?
        public var hideUserLogs: Bool?

        public init(
            id: String? = nil,
            export: Bool? = nil,
            actionType: String? = nil,
            actorIp: String? = nil,
            actorEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            since: CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.Since? = nil,
            before: CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.Before? = nil,
            zoneName: String? = nil,
            direction: CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.Direction? = nil,
            perPage: Int64? = nil,
            page: Int64? = nil,
            hideUserLogs: Bool? = nil
        ) {
            self.id = id
            self.export = export
            self.actionType = actionType
            self.actorIp = actorIp
            self.actorEmail = actorEmail
            self.since = since
            self.before = before
            self.zoneName = zoneName
            self.direction = direction
            self.perPage = perPage
            self.page = page
            self.hideUserLogs = hideUserLogs
        }
    }
}

extension CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.Since {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.fields, node) { return .date(value) }
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields, node) { return .dateTime(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .date(let value): try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.fields.serialize(value, into: &node)
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.Before {
    public static var fields: Cloudflare.ChoicesValue<Self> {
        .init(
            read: { (node: Form.Node) throws(Form.Error) in
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.fields, node) { return .date(value) }
                if let value = Cloudflare.read(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields, node) { return .dateTime(value) }
                if case .value(let text) = node { return .other(text) }
                throw .shape(path: [], expected: "one of 2 forms")
            },
            write: { (value: Self, node: inout Form.Node) throws(Form.Error) in
                switch value {
                case .date(let value): try Coder::Coder.Text<IETF.RFC.`3339`.FullDate>.fields.serialize(value, into: &node)
                case .dateTime(let value): try Coder::Coder.Text<IETF.RFC.`3339`.DateTime>.fields.serialize(value, into: &node)
                case .other(let value): node = .value(value)
                }
            }
        )
    }
}

extension CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery {
    public indirect enum Since: Hashable, Sendable, Form.Coded {
        case date(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>)
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(String)
    }
}

extension CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery {
    public indirect enum Before: Hashable, Sendable, Form.Coded {
        case date(Coder::Coder.Text<IETF.RFC.`3339`.FullDate>)
        case dateTime(Coder::Coder.Text<IETF.RFC.`3339`.DateTime>)
        case other(String)
    }
}

extension CloudflareContracts13.Accounts.AuditLogs.Request.GetQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case desc
        case asc
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Files: Files.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                id: String,
                _ query: CloudflareContracts13.Accounts.Autorag.Rags.Files.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Autorag.Rags.Files.Reply.List
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Files: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Autorag.Rags.Files.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "autorag/rags"
        \.id
        "files"
        HTTP.Query.form(CloudflareContracts13.Accounts.Autorag.Rags.Files.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Autorag.Rags.Files.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Autorag.Rags.Files.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Files {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Files.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var search: String?
        public var status: CloudflareContracts13.Accounts.Autorag.Rags.Files.Request.ListQuery.Status?

        public init(page: Int64? = nil, perPage: Int64? = nil, search: String? = nil, status: CloudflareContracts13.Accounts.Autorag.Rags.Files.Request.ListQuery.Status? = nil) {
            self.page = page
            self.perPage = perPage
            self.search = search
            self.status = status
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Files {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Files.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [CloudflareContracts13.Accounts.Autorag.Rags.Files.Reply.List.Result]
        public var resultInfo: Cloudflare.ResultInfo9
        public var success: Bool

        public init(result: [CloudflareContracts13.Accounts.Autorag.Rags.Files.Reply.List.Result], resultInfo: Cloudflare.ResultInfo9, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Files.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Files.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case completed
        case queued
        case running
        case error
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Files.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var error: String
        public var key: String

        public init(error: String, key: String) {
            self.error = error
            self.key = key
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                id: String,
                jobId: String,
                _ query: CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Logs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.AiSearchInstanceListJobLogsReply
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Logs: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "autorag/rags"
        \.id
        "jobs"
        \.jobId
        "logs"
        HTTP.Query.form(CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Logs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AiSearchInstanceListJobLogsReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AiSearchInstanceListJobLogsReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Logs {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var logs: CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Logs { get }
            func list(
                accountId: String,
                id: String,
                _ query: CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Reply.List
            func get(accountId: String, id: String, jobId: String) async throws(Cloudflare.Failure) -> CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Reply.Get
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs: HTTP.Interface {}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "autorag/rags"
        \.id
        "jobs"
        HTTP.Query.form(CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "autorag/rags"
        \.id
        "jobs"
        \.jobId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs {
    public enum Request {}
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil) {
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs {
    public enum Reply {}
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.Result29]
        public var resultInfo: Cloudflare.ResultInfo5
        public var success: Bool

        public init(result: [Cloudflare.Result29], resultInfo: Cloudflare.ResultInfo5, success: Bool) {
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension CloudflareContracts13.Accounts.Autorag.Rags.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result29
        public var success: Bool

        public init(result: Cloudflare.Result29, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}
