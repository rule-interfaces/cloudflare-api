public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
import Coder_Macros
public import Email
import Email_Form
import Email_JSON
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

extension CloudflareContracts2.Accounts.Access {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var activeSessions: CloudflareContracts2.Accounts.Access.Users.ActiveSessions { get }
            var failedLogins: CloudflareContracts2.Accounts.Access.Users.FailedLogins { get }
            var lastSeenIdentity: CloudflareContracts2.Accounts.Access.Users.LastSeenIdentity { get }
            var mfaAuthenticators: CloudflareContracts2.Accounts.Access.Users.MfaAuthenticators { get }
            var passkeys: CloudflareContracts2.Accounts.Access.Users.Passkeys { get }
            func list(accountId: String, _ query: CloudflareContracts2.Accounts.Access.Users.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection24
            func create(accountId: String, _ request: CloudflareContracts2.Accounts.Access.Users.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleUserResponse
            func get(accountId: String, userId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleUserResponse
            func replace(
                accountId: String,
                userId: String,
                _ request: CloudflareContracts2.Accounts.Access.Users.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.AccessSingleUserResponse
            func delete(accountId: String, userId: String) async throws(Cloudflare.Failure) -> Cloudflare.AccessDeleteUserResponse
        }
    }
}

extension CloudflareContracts2.Accounts.Access.Users: HTTP.Interface {}

extension CloudflareContracts2.Accounts.Access.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/users"
        HTTP.Query.form(CloudflareContracts2.Accounts.Access.Users.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessResponseCollection24.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessResponseCollection24.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "access/users"
        HTTP.Body.json(CloudflareContracts2.Accounts.Access.Users.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleUserResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleUserResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "access/users"
        \.userId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleUserResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleUserResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.Users.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "access/users"
        \.userId
        HTTP.Body.json(CloudflareContracts2.Accounts.Access.Users.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessSingleUserResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessSingleUserResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.Users.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "access/users"
        \.userId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.AccessDeleteUserResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.AccessDeleteUserResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts2.Accounts.Access.Users {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.Access.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var email: String?
        public var search: String?
        public var page: Int64?
        public var perPage: Int64?

        public init(name: String? = nil, email: String? = nil, search: String? = nil, page: Int64? = nil, perPage: Int64? = nil) {
            self.name = name
            self.email = email
            self.search = search
            self.page = page
            self.perPage = perPage
        }
    }
}

extension CloudflareContracts2.Accounts.Access.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var name: String?

        public init(email: Coder::Coder.Text<Email::Email.Address>, name: String? = nil) {
            self.email = email
            self.name = name
        }
    }
}

extension CloudflareContracts2.Accounts.Access.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var name: String

        public init(email: Coder::Coder.Text<Email::Email.Address>, name: String) {
            self.email = email
            self.name = name
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Aggregate: Aggregate.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Reply.Get
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/aggregate"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Request.GetQuery.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("aggregateBy")
        public var aggregateBy: String
        @Named("datasetId")
        public var datasetId: [String]?
        @Named("startDate")
        public var startDate: String?
        @Named("endDate")
        public var endDate: String?
        @Named("groupByDate")
        public var groupByDate: Bool?
        public var limit: Int64?

        public init(aggregateBy: String, datasetId: [String]? = nil, startDate: String? = nil, endDate: String? = nil, groupByDate: Bool? = nil, limit: Int64? = nil) {
            self.aggregateBy = aggregateBy
            self.datasetId = datasetId
            self.startDate = startDate
            self.endDate = endDate
            self.groupByDate = groupByDate
            self.limit = limit
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate {
    public enum Reply {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        @Named("aggregateBy")
        public var aggregateBy: String
        public var aggregations: [CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Reply.Get.Aggregations]
        public var total: Double
        @Named("dateRange")
        public var dateRange: CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Reply.Get.DateRange?

        public init(
            aggregateBy: String,
            aggregations: [CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Reply.Get.Aggregations],
            total: Double,
            dateRange: CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Reply.Get.DateRange? = nil
        ) {
            self.aggregateBy = aggregateBy
            self.aggregations = aggregations
            self.total = total
            self.dateRange = dateRange
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Aggregations: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var date: String?
        @Rest
        public var additional: [String: JSON]

        public init(count: Int64, date: String? = nil, additional: [String: JSON] = [:]) {
            self.count = count
            self.date = date
            self.additional = additional
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Aggregate.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DateRange: Hashable, Sendable, JSON.Coded {
        @Named("endDate")
        public var endDate: String?
        @Named("startDate")
        public var startDate: String?

        public init(endDate: String? = nil, startDate: String? = nil) {
            self.endDate = endDate
            self.startDate = startDate
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attackers: Attackers.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, _ query: CloudflareContracts2.Accounts.CloudforceOne.Events.Attackers.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.GetAttackerListReply
        }
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Attackers: HTTP.Interface {}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Attackers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events/attackers"
        HTTP.Query.form(CloudflareContracts2.Accounts.CloudforceOne.Events.Attackers.Request.GetQuery.self)
    }
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Attackers {
    public enum Request {}
}

extension CloudflareContracts2.Accounts.CloudforceOne.Events.Attackers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        @Named("datasetIds")
        public var datasetIds: [String]?

        public init(datasetIds: [String]? = nil) {
            self.datasetIds = datasetIds
        }
    }
}
