public import Async_Sequence
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Coder
public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import HTTP_Router_Stream
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Url: Url.Interface, Sendable {
        public protocol Interface {
            var info: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Info { get }
            var submit: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url.Submit { get }
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BrandProtection: BrandProtection.Interface, Sendable {
        public protocol Interface {
            var domain: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain { get }
            var letter: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Letter { get }
            var logo: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Logo { get }
            var queries: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Queries { get }
            var takedownNotices: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TakedownNotices { get }
            var totalQueries: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.TotalQueries { get }
            var url: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Url { get }
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Columns: Columns.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                collectionId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Reply.Create
            func update(
                accountId: String,
                collectionId: String,
                columnId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.DeleteColumnDeleteReply
            func delete(accountId: String, collectionId: String, columnId: String) async throws(Cloudflare.Failure) -> Cloudflare.DeleteColumnDeleteReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
        "columns"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Reply.Create.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Reply.Create.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
        "columns"
        \.columnId
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Update.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
        "columns"
        \.columnId
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Create.TypeValue
        public var `default`: JSON?
        public var required: Bool?

        public init(name: String, type: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Create.TypeValue, default: JSON? = nil, required: Bool? = nil) {
            self.name = name
            self.type = type
            self.`default` = `default`
            self.required = required
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var position: Double?
        public var required: Bool?
        public var type: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Update.TypeValue?

        public init(name: String? = nil, position: Double? = nil, required: Bool? = nil, type: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Update.TypeValue? = nil) {
            self.name = name
            self.position = position
            self.required = required
            self.type = type
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Reply.Create.Result
        public var success: Bool

        public init(result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Reply.Create.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "boolean": .boolean
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .boolean: "boolean"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case boolean
        case date
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Reply.Create.Result.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "boolean": .boolean
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .boolean: "boolean"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Reply.Create.Result {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case boolean
        case date
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var name: String
        public var position: Double
        public var required: Bool
        public var type: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Reply.Create.Result.TypeValue

        public init(
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            name: String,
            position: Double,
            required: Bool,
            type: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Reply.Create.Result.TypeValue
        ) {
            self.id = id
            self.name = name
            self.position = position
            self.required = required
            self.type = type
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Update.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "text": .text
            case "number": .number
            case "boolean": .boolean
            case "date": .date
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .text: "text"
        case .number: "number"
        case .boolean: "boolean"
        case .date: "date"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Columns.Request.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case text
        case number
        case boolean
        case date
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Export: Export.Interface, Sendable {
        public protocol Interface {
            func getStream(
                accountId: String,
                collectionId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> Async.Sequence.Witness<JSON, Cloudflare.Failure>
            func get(accountId: String, collectionId: String, _ query: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.Request.GetQuery) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
        "export"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Text, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.Text(), or: Cloudflare.Failure.refusal)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.GetStream: HTTP.Streaming {
    public typealias Part = JSON

    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
        "export"
        HTTP.Header.Exact<HTTP.Router.Request>(.accept, .init(unchecked: "application/x-ndjson"))
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.Request.GetQuery.self)
    }

    public static var stream: HTTP.Reply.Stream { .init(.lines) }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Export.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var includeIds: Bool?

        public init(includeIds: Bool? = nil) {
            self.includeIds = includeIds
        }
    }
}
