public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_8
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

extension CloudflareContracts28.Accounts.Slurper {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jobs: Jobs.Interface, Sendable {
        public protocol Interface {
            var abortAll: CloudflareContracts28.Accounts.Slurper.Jobs.AbortAll { get }
            var abort: CloudflareContracts28.Accounts.Slurper.Jobs.Abort { get }
            var logs: CloudflareContracts28.Accounts.Slurper.Jobs.Logs { get }
            var pause: CloudflareContracts28.Accounts.Slurper.Jobs.Pause { get }
            var progress: CloudflareContracts28.Accounts.Slurper.Jobs.Progress { get }
            var resume: CloudflareContracts28.Accounts.Slurper.Jobs.Resume { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts28.Accounts.Slurper.Jobs.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Reply.List
            func create(
                accountId: String,
                _ request: CloudflareContracts28.Accounts.Slurper.Jobs.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Reply.Create
            func get(accountId: String, jobId: String) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Reply.Get
            func delete(accountId: String, jobId: String) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Jobs.Reply.Delete
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Slurper.Jobs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "slurper/jobs"
        HTTP.Query.form(CloudflareContracts28.Accounts.Slurper.Jobs.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Slurper.Jobs.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Slurper.Jobs.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "slurper/jobs"
        HTTP.Body.json(CloudflareContracts28.Accounts.Slurper.Jobs.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Slurper.Jobs.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Slurper.Jobs.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "slurper/jobs"
        \.jobId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Slurper.Jobs.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Slurper.Jobs.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "slurper/jobs"
        \.jobId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Slurper.Jobs.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Slurper.Jobs.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Request {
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

extension CloudflareContracts28.Accounts.Slurper.Jobs.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var overwrite: Bool?
        public var source: Cloudflare.R2SlurperSourceJobSchema?
        public var target: Cloudflare.R2SlurperR2TargetSchema?

        public init(overwrite: Bool? = nil, source: Cloudflare.R2SlurperSourceJobSchema? = nil, target: Cloudflare.R2SlurperR2TargetSchema? = nil) {
            self.overwrite = overwrite
            self.source = source
            self.target = target
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: [Cloudflare.R2SlurperJobResponse]?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: [Cloudflare.R2SlurperJobResponse]? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.Organization?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.Organization? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.R2SlurperJobResponse?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.R2SlurperJobResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Jobs.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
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

extension CloudflareContracts28.Accounts.Slurper.Source {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectivityPrecheck: ConnectivityPrecheck.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                _ request: Cloudflare.R2SlurperSourceJobSchema
            ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Source.ConnectivityPrecheck.Reply.Replace
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Source.ConnectivityPrecheck: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Slurper.Source.ConnectivityPrecheck.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "slurper/source/connectivity-precheck"
        HTTP.Body.json(Cloudflare.R2SlurperSourceJobSchema.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Slurper.Source.ConnectivityPrecheck.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Slurper.Source.ConnectivityPrecheck.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Slurper.Source.ConnectivityPrecheck {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Slurper.Source.ConnectivityPrecheck.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.R2SlurperConnectivityResponse?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.R2SlurperConnectivityResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Source: Source.Interface, Sendable {
        public protocol Interface {
            var connectivityPrecheck: CloudflareContracts28.Accounts.Slurper.Source.ConnectivityPrecheck { get }
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Source: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Slurper.Target {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectivityPrecheck: ConnectivityPrecheck.Interface, Sendable {
        public protocol Interface {
            func replace(
                accountId: String,
                _ request: CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace
            ) async throws(Cloudflare.Failure) -> CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Reply.Replace
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck: HTTP.Interface {}

extension CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "slurper/target/connectivity-precheck"
        HTTP.Body.json(CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Reply.Replace.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Reply.Replace.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck {
    public enum Request {}
}

extension CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var secret: Cloudflare.R2SlurperS3LikeCredsSchema
        public let vendor: CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace.Vendor
        public var jurisdiction: CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace.Jurisdiction?

        public init(
            bucket: String,
            secret: Cloudflare.R2SlurperS3LikeCredsSchema,
            jurisdiction: CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace.Jurisdiction? = nil
        ) {
            self.bucket = bucket
            self.secret = secret
            self.jurisdiction = jurisdiction
            self.vendor = .r2
        }

        private init(
            bucket: String,
            secret: Cloudflare.R2SlurperS3LikeCredsSchema,
            vendor: CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace.Vendor,
            jurisdiction: CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace.Jurisdiction?
        ) {
            self.bucket = bucket
            self.secret = secret
            self.vendor = vendor
            self.jurisdiction = jurisdiction
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck {
    public enum Reply {}
}

extension CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.ImagesMessages2]?
        public var messages: [String]?
        public var success: Bool?
        public var result: Cloudflare.R2SlurperConnectivityResponse?

        public init(errors: [Cloudflare.ImagesMessages2]? = nil, messages: [String]? = nil, success: Bool? = nil, result: Cloudflare.R2SlurperConnectivityResponse? = nil) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace.Jurisdiction {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "default": .`default`
            case "eu": .eu
            case "us": .us
            case "fedramp": .fedramp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "default"
        case .eu: "eu"
        case .us: "us"
        case .fedramp: "fedramp"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace.Vendor {
    public var description: String { rawValue }
}

extension CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace {
    public enum Jurisdiction: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case eu
        case us
        case fedramp
        case other(String)
    }
}

extension CloudflareContracts28.Accounts.Slurper.Target.ConnectivityPrecheck.Request.Replace {
    public enum Vendor: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case r2
    }
}
