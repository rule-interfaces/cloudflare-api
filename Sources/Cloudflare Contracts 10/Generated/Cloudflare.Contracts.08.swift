public import Byte
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Multipart
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts10.Accounts.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ScriptsSearch: ScriptsSearch.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts10.Accounts.Workers.ScriptsSearch.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply.List
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.ScriptsSearch: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.ScriptsSearch.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/scripts-search"
        HTTP.Query.form(CloudflareContracts10.Accounts.Workers.ScriptsSearch.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.ScriptsSearch {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.ScriptsSearch.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var id: String?
        public var orderBy: CloudflareContracts10.Accounts.Workers.ScriptsSearch.Request.ListQuery.OrderBy?
        public var page: Int64?
        public var perPage: Int64?

        public init(name: String? = nil, id: String? = nil, orderBy: CloudflareContracts10.Accounts.Workers.ScriptsSearch.Request.ListQuery.OrderBy? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.name = name
            self.id = id
            self.orderBy = orderBy
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.ScriptsSearch {
    public enum Reply {}
}

extension CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply.List.Success
        public var result: [CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply.List.Result]
        public var resultInfo: Cloudflare.ResultInfo?

        public init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            result: [CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply.List.Result],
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
            success: CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply.List.Success,
            result: [CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply.List.Result],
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

extension CloudflareContracts10.Accounts.Workers.ScriptsSearch.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts10.Accounts.Workers.ScriptsSearch.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case createdOn = "created_on"
        case modifiedOn = "modified_on"
        case name
    }
}

extension CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply.List.Success {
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

extension CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.ScriptsSearch.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var scriptName: String
        public var environmentIsDefault: Bool?
        public var environmentName: String?
        public var serviceName: String?

        public init(
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            scriptName: String,
            environmentIsDefault: Bool? = nil,
            environmentName: String? = nil,
            serviceName: String? = nil
        ) {
            self.createdOn = createdOn
            self.id = id
            self.modifiedOn = modifiedOn
            self.scriptName = scriptName
            self.environmentIsDefault = environmentIsDefault
            self.environmentName = environmentName
            self.serviceName = serviceName
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Content: Content.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, serviceName: String, environmentName: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, [Byte]?>
            func replace(
                accountId: String,
                serviceName: String,
                environmentName: String,
                _ headers: CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.ReplaceHeaders,
                _ request: CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptResponseSingle
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Content: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/services"
        \.serviceName
        "environments"
        \.environmentName
        "content"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Optional<HTTP.Reply.Octets>>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Optional(HTTP.Reply.Octets())), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "workers/services"
        \.serviceName
        "environments"
        \.environmentName
        "content"
        HTTP.Header.record(CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.ReplaceHeaders.self)
        HTTP.Body.multipart(CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersScriptResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersScriptResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Content {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request {
    public struct ReplaceHeaders: Hashable, HTTP.Header.Record {
        public var cfWorkerBodyPart: String?
        public var cfWorkerMainModulePart: String?

        public init(cfWorkerBodyPart: String? = nil, cfWorkerMainModulePart: String? = nil) {
            self.cfWorkerBodyPart = cfWorkerBodyPart
            self.cfWorkerMainModulePart = cfWorkerMainModulePart
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request {
    public struct Replace: Hashable, Sendable, HTTP.Body.Multipart.Upload {
        public var metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.Replace.Values.Metadata>
        public var filesValue: [HTTP.Body.Multipart.File]

        public init(metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.Replace.Values.Metadata>, filesValue: [HTTP.Body.Multipart.File] = []) {
            self.metadata = metadata
            self.filesValue = filesValue
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.ReplaceHeaders {
    public static var names: [String] { ["CF-WORKER-BODY-PART", "CF-WORKER-MAIN-MODULE-PART"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(cfWorkerBodyPart: values.cfWorkerBodyPart, cfWorkerMainModulePart: values.cfWorkerMainModulePart)
    }

    public var values: Values { .init(cfWorkerBodyPart: cfWorkerBodyPart, cfWorkerMainModulePart: cfWorkerMainModulePart) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.ReplaceHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("CF-WORKER-BODY-PART")
        public var cfWorkerBodyPart: String?
        @Named("CF-WORKER-MAIN-MODULE-PART")
        public var cfWorkerMainModulePart: String?

        public init(cfWorkerBodyPart: String? = nil, cfWorkerMainModulePart: String? = nil) {
            self.cfWorkerBodyPart = cfWorkerBodyPart
            self.cfWorkerMainModulePart = cfWorkerMainModulePart
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.Replace.Values {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var bodyPart: String?
        public var mainModule: String?

        public init(bodyPart: String? = nil, mainModule: String? = nil) {
            self.bodyPart = bodyPart
            self.mainModule = mainModule
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.Replace {
    public init?(values: Values, files: [String: [HTTP.Body.Multipart.File]]) {
        self.init(metadata: values.metadata, filesValue: files["files"] ?? [])
    }

    public var values: Values { .init(metadata: metadata) }

    public var files: [String: [HTTP.Body.Multipart.File]] {
        var parts: [String: [HTTP.Body.Multipart.File]] = [:]
        if !filesValue.isEmpty { parts["files"] = filesValue }
        return parts
    }

    public static var contentTypes: [String: String] { ["metadata": "application/json"] }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.Replace {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.Replace.Values.Metadata>

        public init(metadata: Cloudflare.Encoded<CloudflareContracts10.Accounts.Workers.Services.Environments.Content.Request.Replace.Values.Metadata>) {
            self.metadata = metadata
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, serviceName: String, environmentName: String) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptSettingsResponse
            func update(
                accountId: String,
                serviceName: String,
                environmentName: String,
                _ request: CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.WorkersScriptSettingsResponse
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Settings: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "workers/services"
        \.serviceName
        "environments"
        \.environmentName
        "settings"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersScriptSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersScriptSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "workers/services"
        \.serviceName
        "environments"
        \.environmentName
        "settings"
        HTTP.Body.json(CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.WorkersScriptSettingsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.WorkersScriptSettingsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Settings {
    public enum Request {}
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Request.Update.Success
        public var result: Cloudflare.WorkersScriptSettingsItem

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: Cloudflare.WorkersScriptSettingsItem) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Message],
            messages: [Cloudflare.Message],
            success: CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Request.Update.Success,
            result: Cloudflare.WorkersScriptSettingsItem
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Request.Update.Success {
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

extension CloudflareContracts10.Accounts.Workers.Services.Environments.Settings.Request.Update {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts10.Accounts.Workers.Services {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Environments: Environments.Interface, Sendable {
        public protocol Interface {
            var content: CloudflareContracts10.Accounts.Workers.Services.Environments.Content { get }
            var settings: CloudflareContracts10.Accounts.Workers.Services.Environments.Settings { get }
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Services.Environments: HTTP.Interface {}

extension CloudflareContracts10.Accounts.Workers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Services: Services.Interface, Sendable {
        public protocol Interface {
            var environments: CloudflareContracts10.Accounts.Workers.Services.Environments { get }
        }
    }
}

extension CloudflareContracts10.Accounts.Workers.Services: HTTP.Interface {}
