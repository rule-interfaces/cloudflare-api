public import Cloudflare_Namespace
public import Cloudflare_Types_1
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_7
public import Cloudflare_Types_8
import Coder_Macros
public import JSON
public import JSON_Macros

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtifactsReposCreateReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: Cloudflare.ArtifactsReposCreateReply.Result
        public let success: Cloudflare.ArtifactsReposCreateReply.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(errors: [Cloudflare.Errors8], messages: [Cloudflare.Errors8], result: Cloudflare.ArtifactsReposCreateReply.Result, resultInfo: Cloudflare.ResultInfo10? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: Cloudflare.ArtifactsReposCreateReply.Result,
            success: Cloudflare.ArtifactsReposCreateReply.Success,
            resultInfo: Cloudflare.ResultInfo10?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.ArtifactsReposCreateReply.Success {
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

extension Cloudflare.ArtifactsReposCreateReply {
    @Coded(keys: .snake)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var defaultBranch: String
        public var id: String
        public var name: String
        public var remote: String
        public var token: String
        public var description: String?

        public init(defaultBranch: String, id: String, name: String, remote: String, token: String, description: String? = nil) {
            self.defaultBranch = defaultBranch
            self.id = id
            self.name = name
            self.remote = remote
            self.token = token
            self.description = description
        }
    }
}

extension Cloudflare.ArtifactsReposCreateReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtifactsReposDeleteReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: Cloudflare.Result18
        public let success: Cloudflare.ArtifactsReposDeleteReply.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(errors: [Cloudflare.Errors8], messages: [Cloudflare.Errors8], result: Cloudflare.Result18, resultInfo: Cloudflare.ResultInfo10? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: Cloudflare.Result18,
            success: Cloudflare.ArtifactsReposDeleteReply.Success,
            resultInfo: Cloudflare.ResultInfo10?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.ArtifactsReposDeleteReply.Success {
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

extension Cloudflare.ArtifactsReposDeleteReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtifactsReposShallowForkReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: Cloudflare.ArtifactsReposShallowForkReply.Result
        public let success: Cloudflare.ArtifactsReposShallowForkReply.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(errors: [Cloudflare.Errors8], messages: [Cloudflare.Errors8], result: Cloudflare.ArtifactsReposShallowForkReply.Result, resultInfo: Cloudflare.ResultInfo10? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: Cloudflare.ArtifactsReposShallowForkReply.Result,
            success: Cloudflare.ArtifactsReposShallowForkReply.Success,
            resultInfo: Cloudflare.ResultInfo10?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.ArtifactsReposShallowForkReply.Success {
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

extension Cloudflare.ArtifactsReposShallowForkReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var head: String
        public var objects: Int64
        public var sourceCommit: String
        public var tree: String

        public init(head: String, objects: Int64, sourceCommit: String, tree: String) {
            self.head = head
            self.objects = objects
            self.sourceCommit = sourceCommit
            self.tree = tree
        }
    }
}

extension Cloudflare.ArtifactsReposShallowForkReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArtifactsNamespacesCreateReply: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Errors8]
        public var messages: [Cloudflare.Errors8]
        public var result: Cloudflare.Result26
        public let success: Cloudflare.ArtifactsNamespacesCreateReply.Success
        public var resultInfo: Cloudflare.ResultInfo10?

        public init(errors: [Cloudflare.Errors8], messages: [Cloudflare.Errors8], result: Cloudflare.Result26, resultInfo: Cloudflare.ResultInfo10? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.Errors8],
            messages: [Cloudflare.Errors8],
            result: Cloudflare.Result26,
            success: Cloudflare.ArtifactsNamespacesCreateReply.Success,
            resultInfo: Cloudflare.ResultInfo10?
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
            self.resultInfo = resultInfo
        }
    }
}

extension Cloudflare.ArtifactsNamespacesCreateReply.Success {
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

extension Cloudflare.ArtifactsNamespacesCreateReply {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake)
    public struct BillableUsageApiV2AccountBillableMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var result: [Cloudflare.BillableUsageApiV2AccountBillableMetric]
        public let success: Cloudflare.BillableUsageApiV2AccountBillableMetricsResponse.Success
        public var errors: [Cloudflare.BillableUsageApiMessage]?
        public var messages: [Cloudflare.BillableUsageApiMessage]?

        public init(result: [Cloudflare.BillableUsageApiV2AccountBillableMetric], errors: [Cloudflare.BillableUsageApiMessage]? = nil, messages: [Cloudflare.BillableUsageApiMessage]? = nil) {
            self.result = result
            self.errors = errors
            self.messages = messages
            self.success = .`true`
        }

        private init(
            result: [Cloudflare.BillableUsageApiV2AccountBillableMetric],
            success: Cloudflare.BillableUsageApiV2AccountBillableMetricsResponse.Success,
            errors: [Cloudflare.BillableUsageApiMessage]?,
            messages: [Cloudflare.BillableUsageApiMessage]?
        ) {
            self.result = result
            self.success = success
            self.errors = errors
            self.messages = messages
        }
    }
}

extension Cloudflare.BillableUsageApiV2AccountBillableMetricsResponse.Success {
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

extension Cloudflare.BillableUsageApiV2AccountBillableMetricsResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillSubsBadDebtResponseSingle: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.CodedMessage]
        public var messages: [Cloudflare.CodedMessage]
        public var result: Cloudflare.BillSubsBadDebtInfo
        public let success: Cloudflare.BillSubsBadDebtResponseSingle.Success

        public init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsBadDebtInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.CodedMessage], messages: [Cloudflare.CodedMessage], result: Cloudflare.BillSubsBadDebtInfo, success: Cloudflare.BillSubsBadDebtResponseSingle.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BillSubsBadDebtResponseSingle.Success {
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

extension Cloudflare.BillSubsBadDebtResponseSingle {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingSpendPoliciesPolicyListResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BillingSpendPoliciesMessage]
        public var messages: [Cloudflare.BillingSpendPoliciesMessage]
        public let success: Cloudflare.BillingSpendPoliciesPolicyListResponse.Success
        public var result: [Cloudflare.BillingSpendPoliciesPolicy]

        public init(errors: [Cloudflare.BillingSpendPoliciesMessage], messages: [Cloudflare.BillingSpendPoliciesMessage], result: [Cloudflare.BillingSpendPoliciesPolicy]) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.BillingSpendPoliciesMessage],
            messages: [Cloudflare.BillingSpendPoliciesMessage],
            success: Cloudflare.BillingSpendPoliciesPolicyListResponse.Success,
            result: [Cloudflare.BillingSpendPoliciesPolicy]
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyListResponse.Success {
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

extension Cloudflare.BillingSpendPoliciesPolicyListResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BillingSpendPoliciesPolicyResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BillingSpendPoliciesMessage]
        public var messages: [Cloudflare.BillingSpendPoliciesMessage]
        public let success: Cloudflare.BillingSpendPoliciesPolicyResponse.Success
        public var result: Cloudflare.BillingSpendPoliciesPolicy

        public init(errors: [Cloudflare.BillingSpendPoliciesMessage], messages: [Cloudflare.BillingSpendPoliciesMessage], result: Cloudflare.BillingSpendPoliciesPolicy) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.BillingSpendPoliciesMessage],
            messages: [Cloudflare.BillingSpendPoliciesMessage],
            success: Cloudflare.BillingSpendPoliciesPolicyResponse.Success,
            result: Cloudflare.BillingSpendPoliciesPolicy
        ) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension Cloudflare.BillingSpendPoliciesPolicyResponse.Success {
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

extension Cloudflare.BillingSpendPoliciesPolicyResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexInventoriesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BrexApiMessage]
        public var messages: [Cloudflare.BrexApiMessage]
        public var result: [Cloudflare.BrexDeviceState]
        public var resultInfo: Cloudflare.BrexPaginationInfo
        public let success: Cloudflare.BrexInventoriesResponse.Success

        public init(errors: [Cloudflare.BrexApiMessage], messages: [Cloudflare.BrexApiMessage], result: [Cloudflare.BrexDeviceState], resultInfo: Cloudflare.BrexPaginationInfo) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.BrexApiMessage],
            messages: [Cloudflare.BrexApiMessage],
            result: [Cloudflare.BrexDeviceState],
            resultInfo: Cloudflare.BrexPaginationInfo,
            success: Cloudflare.BrexInventoriesResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.resultInfo = resultInfo
            self.success = success
        }
    }
}

extension Cloudflare.BrexInventoriesResponse.Success {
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

extension Cloudflare.BrexInventoriesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexInventoryResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BrexApiMessage]
        public var messages: [Cloudflare.BrexApiMessage]
        public var result: Cloudflare.BrexDeviceState
        public let success: Cloudflare.BrexInventoryResponse.Success

        public init(errors: [Cloudflare.BrexApiMessage], messages: [Cloudflare.BrexApiMessage], result: Cloudflare.BrexDeviceState) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.BrexApiMessage], messages: [Cloudflare.BrexApiMessage], result: Cloudflare.BrexDeviceState, success: Cloudflare.BrexInventoryResponse.Success) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BrexInventoryResponse.Success {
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

extension Cloudflare.BrexInventoryResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrexExtensionEventsTimeseriesResponse: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.BrexApiMessage]
        public var messages: [Cloudflare.BrexApiMessage]
        public var result: Cloudflare.BrexExtensionEventsTimeseriesResult
        public let success: Cloudflare.BrexExtensionEventsTimeseriesResponse.Success

        public init(errors: [Cloudflare.BrexApiMessage], messages: [Cloudflare.BrexApiMessage], result: Cloudflare.BrexExtensionEventsTimeseriesResult) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(
            errors: [Cloudflare.BrexApiMessage],
            messages: [Cloudflare.BrexApiMessage],
            result: Cloudflare.BrexExtensionEventsTimeseriesResult,
            success: Cloudflare.BrexExtensionEventsTimeseriesResponse.Success
        ) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = success
        }
    }
}

extension Cloudflare.BrexExtensionEventsTimeseriesResponse.Success {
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

extension Cloudflare.BrexExtensionEventsTimeseriesResponse {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension Cloudflare {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BrapiGetBatchResultBrowserRenderingDeprecatedReply: Hashable, Sendable, JSON.Coded {
        public var result: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result
        public var success: Bool
        public var errors: [Cloudflare.Errors3]?

        public init(result: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result, success: Bool, errors: [Cloudflare.Errors3]? = nil) {
            self.result = result
            self.success = success
            self.errors = errors
        }
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Formats {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "html": .html
            case "markdown": .markdown
            case "json": .json
            case "links": .links
            case "screenshot": .screenshot
            case "pdf": .pdf
            case "scrape": .scrape
            case "accessibilityTree": .accessibilityTree
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .html: "html"
        case .markdown: "markdown"
        case .json: "json"
        case .links: "links"
        case .screenshot: "screenshot"
        case .pdf: "pdf"
        case .scrape: "scrape"
        case .accessibilityTree: "accessibilityTree"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Checked {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("mixed")].contains(json) { return .mixed(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .mixed(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Pressed {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString && [.string("mixed")].contains(json) { return .mixed(try String.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .flag(let value): try Bool.coder.json(value)
                case .mixed(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Value {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree {
    public enum Checked: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case mixed(String)
        case other(JSON)
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree {
    public enum Pressed: Hashable, Sendable, JSON.Coded {
        indirect case flag(Bool)
        indirect case mixed(String)
        case other(JSON)
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree {
    public enum Value: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        case other(JSON)
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.Json {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject { return .object(try JSON.Dictionary(Cloudflare.BrapiCrawlJsonValue.coder).parse(json: json)) }
                if json.isArray { return .list(try JSON.Array(Cloudflare.BrapiCrawlJsonValue.coder).parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try JSON.Dictionary(Cloudflare.BrapiCrawlJsonValue.coder).json(value)
                case .list(let value): try JSON.Array(Cloudflare.BrapiCrawlJsonValue.coder).json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.Outcome {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "success": .success
            case "robots_disallowed": .robotsDisallowed
            case "crawl_purpose_disallowed": .crawlPurposeDisallowed
            case "content_use_disallowed": .contentUseDisallowed
            case "connection_error": .connectionError
            case "timeout": .timeout
            case "browser_unavailable": .browserUnavailable
            case "format_generation_error": .formatGenerationError
            case "unsupported_content_type": .unsupportedContentType
            case "unclassified_error": .unclassifiedError
            case "page_error": .pageError
            case "too_large": .tooLarge
            case "policy_unavailable": .policyUnavailable
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .success: "success"
        case .robotsDisallowed: "robots_disallowed"
        case .crawlPurposeDisallowed: "crawl_purpose_disallowed"
        case .contentUseDisallowed: "content_use_disallowed"
        case .connectionError: "connection_error"
        case .timeout: "timeout"
        case .browserUnavailable: "browser_unavailable"
        case .formatGenerationError: "format_generation_error"
        case .unsupportedContentType: "unsupported_content_type"
        case .unclassifiedError: "unclassified_error"
        case .pageError: "page_error"
        case .tooLarge: "too_large"
        case .policyUnavailable: "policy_unavailable"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "queued": .queued
            case "errored": .errored
            case "completed": .completed
            case "disallowed": .disallowed
            case "skipped": .skipped
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .queued: "queued"
        case .errored: "errored"
        case .completed: "completed"
        case .disallowed: "disallowed"
        case .skipped: "skipped"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessibilityTree: Hashable, Sendable, JSON.Coded {
        public var role: String
        public var autocomplete: String?
        public var checked: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Checked?
        public var children: [Cloudflare.BrapiSerializedAXNode]?
        public var description: String?
        public var disabled: Bool?
        public var expanded: Bool?
        public var focused: Bool?
        public var haspopup: String?
        public var invalid: String?
        public var keyshortcuts: String?
        public var level: Double?
        public var modal: Bool?
        public var multiline: Bool?
        public var multiselectable: Bool?
        public var name: String?
        public var orientation: String?
        public var pressed: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Pressed?
        public var readonly: Bool?
        public var required: Bool?
        public var roledescription: String?
        public var selected: Bool?
        public var value: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Value?
        public var valuemax: Double?
        public var valuemin: Double?
        public var valuetext: String?

        public init(
            role: String,
            autocomplete: String? = nil,
            checked: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Checked? = nil,
            children: [Cloudflare.BrapiSerializedAXNode]? = nil,
            description: String? = nil,
            disabled: Bool? = nil,
            expanded: Bool? = nil,
            focused: Bool? = nil,
            haspopup: String? = nil,
            invalid: String? = nil,
            keyshortcuts: String? = nil,
            level: Double? = nil,
            modal: Bool? = nil,
            multiline: Bool? = nil,
            multiselectable: Bool? = nil,
            name: String? = nil,
            orientation: String? = nil,
            pressed: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Pressed? = nil,
            readonly: Bool? = nil,
            required: Bool? = nil,
            roledescription: String? = nil,
            selected: Bool? = nil,
            value: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree.Value? = nil,
            valuemax: Double? = nil,
            valuemin: Double? = nil,
            valuetext: String? = nil
        ) {
            self.role = role
            self.autocomplete = autocomplete
            self.checked = checked
            self.children = children
            self.description = description
            self.disabled = disabled
            self.expanded = expanded
            self.focused = focused
            self.haspopup = haspopup
            self.invalid = invalid
            self.keyshortcuts = keyshortcuts
            self.level = level
            self.modal = modal
            self.multiline = multiline
            self.multiselectable = multiselectable
            self.name = name
            self.orientation = orientation
            self.pressed = pressed
            self.readonly = readonly
            self.required = required
            self.roledescription = roledescription
            self.selected = selected
            self.value = value
            self.valuemax = valuemax
            self.valuemin = valuemin
            self.valuetext = valuetext
        }
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records {
    public enum Json: Hashable, Sendable, JSON.Coded {
        indirect case object([String: Cloudflare.BrapiCrawlJsonValue])
        indirect case list([Cloudflare.BrapiCrawlJsonValue])
        indirect case text(String)
        case other(JSON)
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records {
    public enum Outcome: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case success
        case robotsDisallowed
        case crawlPurposeDisallowed
        case contentUseDisallowed
        case connectionError
        case timeout
        case browserUnavailable
        case formatGenerationError
        case unsupportedContentType
        case unclassifiedError
        case pageError
        case tooLarge
        case policyUnavailable
        case other(String)
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case queued
        case errored
        case completed
        case disallowed
        case skipped
        case cancelled
        case other(String)
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result {
    public enum Formats: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case html
        case markdown
        case json
        case links
        case screenshot
        case pdf
        case scrape
        case accessibilityTree
        case other(String)
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Records: Hashable, Sendable, JSON.Coded {
        public var index: Int64
        public var status: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.Status
        @Named("taskId")
        public var taskId: String
        public var url: String
        @Named("accessibilityTree")
        public var accessibilityTree: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree?
        @Named("cacheHit")
        public var cacheHit: Bool?
        public var html: String?
        public var id: String?
        public var json: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.Json?
        public var links: [String]?
        public var markdown: String?
        public var metadata: Cloudflare.Metadata4?
        public var outcome: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.Outcome?
        public var pdf: Cloudflare.Pdf?
        public var scrape: [Cloudflare.Scrape]?
        public var screenshot: Cloudflare.Pdf?

        @inline(never)
        public init(
            index: Int64,
            status: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.Status,
            taskId: String,
            url: String,
            accessibilityTree: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.AccessibilityTree? = nil,
            cacheHit: Bool? = nil,
            html: String? = nil,
            id: String? = nil,
            json: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.Json? = nil,
            links: [String]? = nil,
            markdown: String? = nil,
            metadata: Cloudflare.Metadata4? = nil,
            outcome: Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records.Outcome? = nil,
            pdf: Cloudflare.Pdf? = nil,
            scrape: [Cloudflare.Scrape]? = nil,
            screenshot: Cloudflare.Pdf? = nil
        ) {
            self.index = index
            self.status = status
            self.taskId = taskId
            self.url = url
            self.accessibilityTree = accessibilityTree
            self.cacheHit = cacheHit
            self.html = html
            self.id = id
            self.json = json
            self.links = links
            self.markdown = markdown
            self.metadata = metadata
            self.outcome = outcome
            self.pdf = pdf
            self.scrape = scrape
            self.screenshot = screenshot
        }
    }
}

extension Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        @Named("browserSecondsUsed")
        public var browserSecondsUsed: Double
        @Named("deadlineAt")
        public var deadlineAt: String
        public var finished: Double
        public var formats: [Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Formats]
        public var id: String
        public var records: [Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records]
        public var robots: [Cloudflare.Robots]
        public var status: String
        public var total: Double
        @Named("uniqueTasks")
        public var uniqueTasks: Double
        public var cursor: String?
        @Named("expiresAt")
        public var expiresAt: String?

        public init(
            browserSecondsUsed: Double,
            deadlineAt: String,
            finished: Double,
            formats: [Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Formats],
            id: String,
            records: [Cloudflare.BrapiGetBatchResultBrowserRenderingDeprecatedReply.Result.Records],
            robots: [Cloudflare.Robots],
            status: String,
            total: Double,
            uniqueTasks: Double,
            cursor: String? = nil,
            expiresAt: String? = nil
        ) {
            self.browserSecondsUsed = browserSecondsUsed
            self.deadlineAt = deadlineAt
            self.finished = finished
            self.formats = formats
            self.id = id
            self.records = records
            self.robots = robots
            self.status = status
            self.total = total
            self.uniqueTasks = uniqueTasks
            self.cursor = cursor
            self.expiresAt = expiresAt
        }
    }
}
