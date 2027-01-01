public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_6
import Coder_Macros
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

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Create: Create.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create.Request.CreateQuery,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetEventQueryListReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/queries/create"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create.Request.CreateQuery.self)
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create.Request.Create.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?

        public init(dryRun: Bool? = nil) {
            self.dryRun = dryRun
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var queryJson: String
        public var alertEnabled: Bool?
        public var alertRollupEnabled: Bool?
        public var displayJson: String?
        public var ruleEnabled: Bool?
        public var ruleScope: String?

        public init(name: String, queryJson: String, alertEnabled: Bool? = nil, alertRollupEnabled: Bool? = nil, displayJson: String? = nil, ruleEnabled: Bool? = nil, ruleScope: String? = nil) {
            self.name = name
            self.queryJson = queryJson
            self.alertEnabled = alertEnabled
            self.alertRollupEnabled = alertRollupEnabled
            self.displayJson = displayJson
            self.ruleEnabled = ruleEnabled
            self.ruleScope = ruleScope
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            var create: CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Create { get }
            func list(accountId: String) async throws(Cloudflare.Failure) -> [Cloudflare.GetEventQueryListReply]
            func get(accountId: String, queryId: Int64) async throws(Cloudflare.Failure) -> Cloudflare.GetEventQueryListReply
            func update(
                accountId: String,
                queryId: Int64,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request.UpdateQuery,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetEventQueryListReply
            func updateQueryId(
                accountId: String,
                queryId: Int64,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request.UpdateQueryIdQuery,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request.UpdateQueryId
            ) async throws(Cloudflare.Failure) -> Cloudflare.GetEventQueryListReply
            func delete(accountId: String, queryId: Int64) async throws(Cloudflare.Failure)
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/queries"
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/queries"
        \.queryId
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except("client/v4/accounts/{}/cloudforce-one/events/queries/create")
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/queries"
        \.queryId
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request.UpdateQuery.self)
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request.Update.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.UpdateQueryId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/queries"
        \.queryId
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request.UpdateQueryIdQuery.self)
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request.UpdateQueryId.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/queries"
        \.queryId
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?

        public init(dryRun: Bool? = nil) {
            self.dryRun = dryRun
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var alertEnabled: Bool?
        public var alertRollupEnabled: Bool?
        public var displayJson: String?
        public var name: String?
        public var queryJson: String?
        public var ruleEnabled: Bool?
        public var ruleScope: String?

        public init(
            alertEnabled: Bool? = nil,
            alertRollupEnabled: Bool? = nil,
            displayJson: String? = nil,
            name: String? = nil,
            queryJson: String? = nil,
            ruleEnabled: Bool? = nil,
            ruleScope: String? = nil
        ) {
            self.alertEnabled = alertEnabled
            self.alertRollupEnabled = alertRollupEnabled
            self.displayJson = displayJson
            self.name = name
            self.queryJson = queryJson
            self.ruleEnabled = ruleEnabled
            self.ruleScope = ruleScope
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQueryIdQuery: Hashable, Sendable, Form.Coded {
        public var dryRun: Bool?

        public init(dryRun: Bool? = nil) {
            self.dryRun = dryRun
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Queries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateQueryId: Hashable, Sendable, JSON.Coded {
        public var alertEnabled: Bool?
        public var alertRollupEnabled: Bool?
        public var displayJson: String?
        public var name: String?
        public var queryJson: String?
        public var ruleEnabled: Bool?
        public var ruleScope: String?

        public init(
            alertEnabled: Bool? = nil,
            alertRollupEnabled: Bool? = nil,
            displayJson: String? = nil,
            name: String? = nil,
            queryJson: String? = nil,
            ruleEnabled: Bool? = nil,
            ruleScope: String? = nil
        ) {
            self.alertEnabled = alertEnabled
            self.alertRollupEnabled = alertRollupEnabled
            self.displayJson = displayJson
            self.name = name
            self.queryJson = queryJson
            self.ruleEnabled = ruleEnabled
            self.ruleScope = ruleScope
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Raw: Raw.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, datasetId: String, eventId: String) async throws(Cloudflare.Failure) -> Cloudflare.GetEventRawReadDSReply
            func get(accountId: String, eventId: String, rawId: String) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Reply.GetAccountIdEventId
            func update(
                accountId: String,
                eventId: String,
                rawId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostEventRawUpdateReply
            func updateRawId(
                accountId: String,
                eventId: String,
                rawId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Request.UpdateRawId
            ) async throws(Cloudflare.Failure) -> Cloudflare.PostEventRawUpdateReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Raw: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.GetAccountIdDatasetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/raw"
        \.datasetId
        \.eventId
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.GetAccountIdEventId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "client/v4/accounts/{}/cloudforce-one/events/by-id/{}/relationships",
            "client/v4/accounts/{}/cloudforce-one/events/dataset/{}/indicators",
            "client/v4/accounts/{}/cloudforce-one/events/dataset/{}/permissions",
            "client/v4/accounts/{}/cloudforce-one/events/dataset/{}/targetIndustries",
            "client/v4/accounts/{}/cloudforce-one/events/raw/{}/{}",
            "client/v4/accounts/{}/cloudforce-one/events/tags/{}/indicators",
            "client/v4/accounts/{}/cloudforce-one/events/tags/{}/relationships"
        )
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events"
        \.eventId
        "raw"
        \.rawId
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "client/v4/accounts/{}/cloudforce-one/events/dataset/{}/copy",
            "client/v4/accounts/{}/cloudforce-one/events/dataset/{}/move",
            "client/v4/accounts/{}/cloudforce-one/events/dataset/{}/permissions",
            "client/v4/accounts/{}/cloudforce-one/events/event_tag/{}/create",
            "client/v4/accounts/{}/cloudforce-one/events/relate/{}/create",
            "client/v4/accounts/{}/cloudforce-one/events/tags/{}/relationships"
        )
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events"
        \.eventId
        "raw"
        \.rawId
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Request.Update.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.UpdateRawId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events"
        \.eventId
        "raw"
        \.rawId
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Request.UpdateRawId.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Raw {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var data: JSON?
        public var source: String?
        public var tlp: String?

        public init(data: JSON? = nil, source: String? = nil, tlp: String? = nil) {
            self.data = data
            self.source = source
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateRawId: Hashable, Sendable, JSON.Coded {
        public var data: JSON?
        public var source: String?
        public var tlp: String?

        public init(data: JSON? = nil, source: String? = nil, tlp: String? = nil) {
            self.data = data
            self.source = source
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Raw {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Raw.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAccountIdEventId: Hashable, Sendable, JSON.Coded {
        @Named("accountId")
        public var accountId: Double
        public var created: String
        public var data: JSON
        public var id: String
        public var source: String
        public var tlp: String

        public init(accountId: Double, created: String, data: JSON, id: String, source: String, tlp: String) {
            self.accountId = accountId
            self.created = created
            self.data = data
            self.id = id
            self.source = source
            self.tlp = tlp
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Relate: Relate.Interface, Sendable {
        public protocol Interface {
            func delete(
                accountId: String,
                eventId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Request.Delete
            ) async throws(Cloudflare.Failure) -> Cloudflare.DeleteEventTagDeleteReply
            func create(
                accountId: String,
                eventId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.DeleteEventTagDeleteReply
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relate: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/relate"
        \.eventId
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Request.Delete.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteEventTagDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteEventTagDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/relate"
        \.eventId
        "create"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.DeleteEventTagDeleteReply.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.DeleteEventTagDeleteReply.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relate {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var events: [String]

        public init(events: [String]) {
            self.events = events
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Relate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var events: [String]

        public init(events: [String]) {
            self.events = events
        }
    }
}
