public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_5
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension CloudflareContracts10.Accounts.Workers.Scripts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deployments: Deployments.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                scriptName: String,
                _ query: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.GetAccountIdScriptNameQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameQuery
            func create(
                accountId: String,
                scriptName: String,
                _ query: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.CreateQuery,
                _ request: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.Create
            func get(
                accountId: String,
                scriptName: String,
                deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameDeploymentId
            func delete(accountId: String, scriptName: String, deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) async throws(Cloudflare.Failure) -> Cloudflare.WorkersApiResponseCommon
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.GetAccountIdScriptNameQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "deployments"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.GetAccountIdScriptNameQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameQuery.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameQuery.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "deployments"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.GetAccountIdScriptNameDeploymentId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "deployments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameDeploymentId.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameDeploymentId.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "workers/scripts"
        \.scriptName
        "deployments"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersApiResponseCommon.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersApiResponseCommon.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetAccountIdScriptNameQuery: Hashable, Sendable, Form.Coded {
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var page: Int64?
        public var perPage: Int64?

        public init(since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.since = since
            self.until = until
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var force: Bool?

        public init(force: Bool? = nil) {
            self.force = force
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var source: String
        public let strategy: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.Strategy
        public var versions: [CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.Versions]
        public var annotations: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.Annotations?
        public var authorEmail: Coder::Coder.Text<Email::Email.Address>?
        public var codeUpdateStrategy: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.CodeUpdateStrategy?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            source: String,
            versions: [CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.Versions],
            annotations: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.Annotations? = nil,
            authorEmail: Coder::Coder.Text<Email::Email.Address>? = nil,
            codeUpdateStrategy: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.CodeUpdateStrategy? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.source = source
            self.versions = versions
            self.annotations = annotations
            self.authorEmail = authorEmail
            self.codeUpdateStrategy = codeUpdateStrategy
            self.strategy = .percentage
        }

        private init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            source: String,
            strategy: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.Strategy,
            versions: [CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.Versions],
            annotations: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.Annotations?,
            authorEmail: Coder::Coder.Text<Email::Email.Address>?,
            codeUpdateStrategy: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.CodeUpdateStrategy?
        ) {
            self.createdOn = createdOn
            self.id = id
            self.source = source
            self.strategy = strategy
            self.versions = versions
            self.annotations = annotations
            self.authorEmail = authorEmail
            self.codeUpdateStrategy = codeUpdateStrategy
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdScriptNameQuery: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameQuery.Success
        public var result: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameQuery.Result
        public var resultInfo: Cloudflare.ResultInfo?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            result: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameQuery.Result,
            resultInfo: Cloudflare.ResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameQuery.Success,
            result: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameQuery.Result,
            resultInfo: Cloudflare.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.Create.Success
        public var result: Cloudflare.WorkersDeployment

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersDeployment) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.Create.Success,
            result: Cloudflare.WorkersDeployment
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdScriptNameDeploymentId: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameDeploymentId.Success
        public var result: Cloudflare.WorkersDeployment

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersDeployment) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameDeploymentId.Success,
            result: Cloudflare.WorkersDeployment
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameQuery.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameQuery {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameQuery {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deployments: [Cloudflare.WorkersDeployment]

        public init(deployments: [Cloudflare.WorkersDeployment]) {
            self.deployments = deployments
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.CodeUpdateStrategy {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject {
                    do throws(JSON.Error) {
                        return .workersCodeUpdateStrategy(try Cloudflare.WorkersCodeUpdateStrategy.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .object(try JSON.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .workersCodeUpdateStrategy(let value): try Cloudflare.WorkersCodeUpdateStrategy.coder.json(value)
                case .object(let value): try JSON.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create.Strategy {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Annotations: Hashable, Sendable, JSON.Coded {
        @Named("workers/message")
        public var workersMessage: String?
        @Named("workers/triggered_by")
        public var workersTriggeredBy: String?

        public init(workersMessage: String? = nil, workersTriggeredBy: String? = nil) {
            self.workersMessage = workersMessage
            self.workersTriggeredBy = workersTriggeredBy
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create {
    public enum CodeUpdateStrategy: Hashable, Sendable, JSON.Coded {
        indirect case workersCodeUpdateStrategy(Cloudflare.WorkersCodeUpdateStrategy)
        indirect case object(JSON)
        case other(JSON)
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create {
    public enum Strategy: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case percentage
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Versions: Hashable, Sendable, JSON.Coded {
        public var percentage: Double
        public var versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>

        public init(percentage: Double, versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.percentage = percentage
            self.versionId = versionId
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.Create.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.Create {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameDeploymentId.Success {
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

extension CloudflareContracts10.Accounts.Workers.Scripts.Deployments.Reply.GetAccountIdScriptNameDeploymentId {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
