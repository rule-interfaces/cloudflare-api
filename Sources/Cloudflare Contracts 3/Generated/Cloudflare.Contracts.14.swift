public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_4
public import Cloudflare_Types_7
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Items: Items.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                collectionId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetItemQueryReply
            func create(
                accountId: String,
                collectionId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.CreateBody
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create
            func get(accountId: String, collectionId: String, itemId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetItemGetReply
            func update(
                accountId: String,
                collectionId: String,
                itemId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetItemGetReply
            func delete(accountId: String, collectionId: String, itemId: String) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Delete
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
        "items"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetItemQueryReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetItemQueryReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
        "items"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.CreateBody.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
        "items"
        \.itemId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetItemGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetItemGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
        "items"
        \.itemId
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.GetItemGetReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.GetItemGetReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/collections"
        \.collectionId
        "items"
        \.itemId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var cursor: String?
        public var limit: Int64?
        public var q: String?

        public init(cursor: String? = nil, limit: Int64? = nil, q: String? = nil) {
            self.cursor = cursor
            self.limit = limit
            self.q = q
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case object(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.CreateBody.Object)
        indirect case object2(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.CreateBody.Object2)
        case other(JSON)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: JSON

        public init(data: JSON) {
            self.data = data
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case object(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object)
        indirect case object2(CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2)
        case other(JSON)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Delete.Result
        public var success: Bool

        public init(result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Delete.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.CreateBody {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["data"]) {
                    do throws(JSON.Error) {
                        return .object(try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.CreateBody.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["data"]) {
                    return .object2(try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.CreateBody.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.CreateBody.Object.coder.json(value)
                case .object2(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.CreateBody.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var data: JSON

        public init(data: JSON) {
            self.data = data
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var data: [JSON]

        public init(data: [JSON]) {
            self.data = data
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object.Success {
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Errors: Hashable, Sendable, JSON.Coded {
        public var data: JSON
        public var error: String
        public var index: Double

        public init(data: JSON, error: String, index: Double) {
            self.data = data
            self.error = error
            self.index = index
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2.Success {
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

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var inserted: Double
        public var errors: [CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2.Result.Errors]?
        public var failed: Double?

        public init(inserted: Double, errors: [CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2.Result.Errors]? = nil, failed: Double? = nil) {
            self.inserted = inserted
            self.errors = errors
            self.failed = failed
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2 {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["success"] == .bool(true) {
                    do throws(JSON.Error) {
                        return .object(try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["success"] == .bool(true) {
                    return .object2(try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object.coder.json(value)
                case .object2(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.Result35
        public let success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object.Success

        public init(result: Cloudflare.Result35) {
            self.result = result
            self.success = .`true`
        }

        private init(result: Cloudflare.Result35, success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object.Success) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2.Result
        public let success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2.Success

        public init(result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2.Result) {
            self.result = result
            self.success = .`true`
        }

        private init(
            result: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2.Result,
            success: CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Create.Object2.Success
        ) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.Collections.Items.Reply.Delete {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var deleted: Bool

        public init(deleted: Bool) {
            self.deleted = deleted
        }
    }
}
