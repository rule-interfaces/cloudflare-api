public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_3
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts28.Accounts.Slurper.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AbortAll: AbortAll.Interface, Sendable {
        public protocol Interface {
            func replace(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.AbortAll.Reply.Replace
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.AbortAll: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Slurper.Jobs.AbortAll.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "slurper/jobs/abortAll"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Slurper.Jobs.AbortAll.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Slurper.Jobs.AbortAll.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.AbortAll {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.AbortAll.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: String?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: String? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Abort: Abort.Interface, Sendable {
        public protocol Interface {
            func replace(accountId: String, jobId: String) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Abort.Reply.Replace
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Abort: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Abort.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "slurper/jobs"
        \.jobId
        "abort"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Slurper.Jobs.Abort.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Slurper.Jobs.Abort.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Abort {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Abort.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: String?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: String? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                jobId: String,
                _ query: CloudflareContracts28.Accounts.Slurper.Jobs.Logs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Logs.Reply.List
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Logs: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "slurper/jobs"
        \.jobId
        "logs"
        HTTP.Query.form(CloudflareContracts28.Accounts.Slurper.Jobs.Logs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Slurper.Jobs.Logs.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Slurper.Jobs.Logs.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Logs {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var offset: Int64?

        public init(limit: Int64? = nil, offset: Int64? = nil) {
            self.limit = limit
            self.offset = offset
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Logs {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Logs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: [Cloudflare.R2SlurperJobLogResponse]?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: [Cloudflare.R2SlurperJobLogResponse]? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Pause: Pause.Interface, Sendable {
        public protocol Interface {
            func replace(accountId: String, jobId: String) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Pause.Reply.Replace
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Pause: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Pause.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "slurper/jobs"
        \.jobId
        "pause"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Slurper.Jobs.Pause.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Slurper.Jobs.Pause.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Pause {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Pause.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: String?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: String? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Progress: Progress.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, jobId: String) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Progress.Reply.Get
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Progress: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Progress.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "slurper/jobs"
        \.jobId
        "progress"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Slurper.Jobs.Progress.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Slurper.Jobs.Progress.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Progress {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Progress.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.R2SlurperJobProgressResponse?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.R2SlurperJobProgressResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resume: Resume.Interface, Sendable {
        public protocol Interface {
            func replace(accountId: String, jobId: String) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Resume.Reply.Replace
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Resume: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Resume.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "slurper/jobs"
        \.jobId
        "resume"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Slurper.Jobs.Resume.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Slurper.Jobs.Resume.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Resume {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Resume.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: String?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: String? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}
