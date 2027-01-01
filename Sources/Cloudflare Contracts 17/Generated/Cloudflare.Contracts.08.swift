public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_IETF_RFC_4122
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

extension CloudflareContracts17.Accounts.D1.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Databases: Databases.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.D1.Insights.Databases.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Databases: HTTP.Interface {}

extension CloudflareContracts17.Accounts.D1.Insights.Databases.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "d1/insights/databases"
        HTTP.Query.form(CloudflareContracts17.Accounts.D1.Insights.Databases.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Databases {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.D1.Insights.Databases.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var orderBy: CloudflareContracts17.Accounts.D1.Insights.Databases.Request.ListQuery.OrderBy?
        public var databaseName: String?
        public var exact: Bool?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?

        public init(
            orderBy: CloudflareContracts17.Accounts.D1.Insights.Databases.Request.ListQuery.OrderBy? = nil,
            databaseName: String? = nil,
            exact: Bool? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Int64? = nil
        ) {
            self.orderBy = orderBy
            self.databaseName = databaseName
            self.exact = exact
            self.since = since
            self.until = until
            self.limit = limit
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Databases {
    public enum Reply {}
}

extension CloudflareContracts17.Accounts.D1.Insights.Databases.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List.Success
        public var result: [Cloudflare.D1InsightsDatabaseUsage]
        public var resultInfo: CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List.ResultInfo?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.D1InsightsDatabaseUsage],
            resultInfo: CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List.ResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List.Success,
            result: [Cloudflare.D1InsightsDatabaseUsage],
            resultInfo: CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Databases.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.D1.Insights.Databases.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rowsRead = "rows_read"
        case rowsWritten = "rows_written"
        case queries
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List.Success {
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

extension CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List.ResultInfo.OrderBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rows_read": .rowsRead
            case "rows_written": .rowsWritten
            case "queries": .queries
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rowsRead: "rows_read"
        case .rowsWritten: "rows_written"
        case .queries: "queries"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List.ResultInfo {
    public enum OrderBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rowsRead
        case rowsWritten
        case queries
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var orderBy: CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List.ResultInfo.OrderBy?
        public var queryWindow: Cloudflare.QueryWindow?

        public init(count: Int64? = nil, orderBy: CloudflareContracts17.Accounts.D1.Insights.Databases.Reply.List.ResultInfo.OrderBy? = nil, queryWindow: Cloudflare.QueryWindow? = nil) {
            self.count = count
            self.orderBy = orderBy
            self.queryWindow = queryWindow
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Queries: Queries.Interface, Sendable {
        public protocol Interface {
            func list(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.D1.Insights.Queries.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Queries: HTTP.Interface {}

extension CloudflareContracts17.Accounts.D1.Insights.Queries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "d1/insights/queries"
        HTTP.Query.form(CloudflareContracts17.Accounts.D1.Insights.Queries.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Queries {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.D1.Insights.Queries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var orderBy: CloudflareContracts17.Accounts.D1.Insights.Queries.Request.ListQuery.OrderBy?
        public var databaseId: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var limit: Int64?

        public init(
            orderBy: CloudflareContracts17.Accounts.D1.Insights.Queries.Request.ListQuery.OrderBy? = nil,
            databaseId: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            limit: Int64? = nil
        ) {
            self.orderBy = orderBy
            self.databaseId = databaseId
            self.since = since
            self.until = until
            self.limit = limit
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Queries {
    public enum Reply {}
}

extension CloudflareContracts17.Accounts.D1.Insights.Queries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List.Success
        public var result: [Cloudflare.D1InsightsQueryUsage]
        public var resultInfo: CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List.ResultInfo?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: [Cloudflare.D1InsightsQueryUsage],
            resultInfo: CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List.ResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List.Success,
            result: [Cloudflare.D1InsightsQueryUsage],
            resultInfo: CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Queries.Request.ListQuery.OrderBy {
    public var description: String { rawValue }
}

extension CloudflareContracts17.Accounts.D1.Insights.Queries.Request.ListQuery {
    public enum OrderBy: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case rowsRead = "rows_read"
        case duration
        case executions
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List.Success {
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

extension CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List.ResultInfo.OrderBy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rows_read": .rowsRead
            case "duration": .duration
            case "executions": .executions
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rowsRead: "rows_read"
        case .duration: "duration"
        case .executions: "executions"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List.ResultInfo {
    public enum OrderBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rowsRead
        case duration
        case executions
        case other(String)
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var count: Int64?
        public var orderBy: CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List.ResultInfo.OrderBy?
        public var queryWindow: Cloudflare.QueryWindow?

        public init(count: Int64? = nil, orderBy: CloudflareContracts17.Accounts.D1.Insights.Queries.Reply.List.ResultInfo.OrderBy? = nil, queryWindow: Cloudflare.QueryWindow? = nil) {
            self.count = count
            self.orderBy = orderBy
            self.queryWindow = queryWindow
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Recommendations: Recommendations.Interface, Sendable {
        public protocol Interface {
            func get(
                accountId: String,
                _ query: CloudflareContracts17.Accounts.D1.Insights.Recommendations.Request.GetQuery
            ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Recommendations: HTTP.Interface {}

extension CloudflareContracts17.Accounts.D1.Insights.Recommendations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "d1/insights/recommendations"
        HTTP.Query.form(CloudflareContracts17.Accounts.D1.Insights.Recommendations.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Recommendations {
    public enum Request {}
}

extension CloudflareContracts17.Accounts.D1.Insights.Recommendations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var databaseId: Cloudflare.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>?
        public var limit: Int64?
        public var cursor: String?

        public init(databaseId: Cloudflare.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil, limit: Int64? = nil, cursor: String? = nil) {
            self.databaseId = databaseId
            self.limit = limit
            self.cursor = cursor
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Recommendations {
    public enum Reply {}
}

extension CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public let success: CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.Success
        public var result: CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.Result
        public var resultInfo: CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.ResultInfo?

        public init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            result: CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.Result,
            resultInfo: CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.ResultInfo? = nil
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.CodedMessage],
            messages: [Cloudflare.CodedMessage],
            success: CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.Success,
            result: CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.Result,
            resultInfo: CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.ResultInfo?
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
            self.resultInfo = resultInfo
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.Success {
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

extension CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recommendations: Hashable, Sendable, JSON.Coded {
        public var items: [Cloudflare.D1InsightsRecommendation]?

        public init(items: [Cloudflare.D1InsightsRecommendation]? = nil) {
            self.items = items
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var recommendations: CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.Result.Recommendations?

        public init(recommendations: CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get.Result.Recommendations? = nil) {
            self.recommendations = recommendations
        }
    }
}

extension CloudflareContracts17.Accounts.D1.Insights.Recommendations.Reply.Get {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResultInfo: Hashable, Sendable, JSON.Coded {
        public var nextCursor: String?

        public init(nextCursor: String? = nil) {
            self.nextCursor = nextCursor
        }
    }
}
