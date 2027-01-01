public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_7
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts16.Accounts.Containers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Snapshots: Snapshots.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts16.Accounts.Containers.Snapshots.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Snapshots.Reply.List
            func get(
                accountId: String,
                snapshotId: String,
                _ query: CloudflareContracts16.Accounts.Containers.Snapshots.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Snapshots.Reply.Get
            func delete(
                accountId: String,
                snapshotId: String,
                _ query: CloudflareContracts16.Accounts.Containers.Snapshots.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts16.Accounts.Containers.Snapshots.Reply.DeleteReply>
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots: HTTP.Interface {}

extension CloudflareContracts16.Accounts.Containers.Snapshots.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "containers/snapshots"
        HTTP.Query.form(CloudflareContracts16.Accounts.Containers.Snapshots.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Snapshots.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Snapshots.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "containers/snapshots"
        \.snapshotId
        HTTP.Query.form(CloudflareContracts16.Accounts.Containers.Snapshots.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts16.Accounts.Containers.Snapshots.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Snapshots.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "containers/snapshots"
        \.snapshotId
        HTTP.Query.form(CloudflareContracts16.Accounts.Containers.Snapshots.Request.DeleteQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<CloudflareContracts16.Accounts.Containers.Snapshots.Reply.DeleteReply>>, Cloudflare.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), CloudflareContracts16.Accounts.Containers.Snapshots.Reply.DeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots {
    public enum Request {}
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var applicationId: String?
        public var perPage: Int64?
        public var pageToken: String?
        public var jurisdiction: CloudflareContracts16.Accounts.Containers.Snapshots.Request.ListQuery.Jurisdiction?

        public init(
            applicationId: String? = nil,
            perPage: Int64? = nil,
            pageToken: String? = nil,
            jurisdiction: CloudflareContracts16.Accounts.Containers.Snapshots.Request.ListQuery.Jurisdiction? = nil
        ) {
            self.applicationId = applicationId
            self.perPage = perPage
            self.pageToken = pageToken
            self.jurisdiction = jurisdiction
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var jurisdiction: CloudflareContracts16.Accounts.Containers.Snapshots.Request.GetQuery.Jurisdiction?

        public init(jurisdiction: CloudflareContracts16.Accounts.Containers.Snapshots.Request.GetQuery.Jurisdiction? = nil) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var jurisdiction: CloudflareContracts16.Accounts.Containers.Snapshots.Request.DeleteQuery.Jurisdiction?

        public init(jurisdiction: CloudflareContracts16.Accounts.Containers.Snapshots.Request.DeleteQuery.Jurisdiction? = nil) {
            self.jurisdiction = jurisdiction
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots {
    public enum Reply {}
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: [Cloudflare.CcSnapshot]
        public var resultInfo: Cloudflare.CcV4PaginatedResultInfo

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: [Cloudflare.CcSnapshot], resultInfo: Cloudflare.CcV4PaginatedResultInfo) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcSnapshot

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcSnapshot) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcDeletedSnapshot

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcDeletedSnapshot) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteAccepted: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public var success: Bool
        public var result: Cloudflare.CcSnapshotDeletionInProgress

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: Bool, result: Cloudflare.CcSnapshotDeletionInProgress) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Reply {
    public enum DeleteReply: Hashable, Sendable {
        case ok(CloudflareContracts16.Accounts.Containers.Snapshots.Reply.Delete)
        case accepted(CloudflareContracts16.Accounts.Containers.Snapshots.Reply.DeleteAccepted)
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Request.ListQuery.Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Request.ListQuery {
    public enum Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eu
        case fedramp
        case us
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Request.GetQuery.Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Request.GetQuery {
    public enum Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eu
        case fedramp
        case us
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Request.DeleteQuery.Jurisdiction {
    public var description: String { rawValue }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Request.DeleteQuery {
    public enum Jurisdiction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case eu
        case fedramp
        case us
    }
}

extension CloudflareContracts16.Accounts.Containers.Snapshots.Reply.DeleteReply {
    static var coder: HTTP.Reply.Cases<CloudflareContracts16.Accounts.Containers.Snapshots.Reply.DeleteReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Snapshots.Reply.Delete.coder).parse(&reply))
                case 202: .accepted(try HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Snapshots.Reply.DeleteAccepted.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: CloudflareContracts16.Accounts.Containers.Snapshots.Reply.DeleteReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Snapshots.Reply.Delete.coder).serialize(value, into: &reply)
                case (.accepted(let value), 202): try HTTP.Reply.JSON(CloudflareContracts16.Accounts.Containers.Snapshots.Reply.DeleteAccepted.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
