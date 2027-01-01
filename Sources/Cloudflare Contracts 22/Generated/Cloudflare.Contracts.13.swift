public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_7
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

extension CloudflareContracts22.Accounts.Logs.Control.Cmb {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Config: Config.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.LogcontrolCmbConfigResponseSingle
            func create(
                accountId: String,
                _ request: CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LogcontrolCmbConfigResponseSingle
            func delete(accountId: String) async throws(Cloudflare.Failure) -> CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Reply.Delete
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Control.Cmb.Config: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logs/control/cmb/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogcontrolCmbConfigResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogcontrolCmbConfigResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "logs/control/cmb/config"
        HTTP.Body.json(CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LogcontrolCmbConfigResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LogcontrolCmbConfigResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "logs/control/cmb/config"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Reply.Delete.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Reply.Delete.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Control.Cmb.Config {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var allowOutOfRegionAccess: Bool?
        public var regions: String?

        public init(allowOutOfRegionAccess: Bool? = nil, regions: String? = nil) {
            self.allowOutOfRegionAccess = allowOutOfRegionAccess
            self.regions = regions
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Control.Cmb.Config {
    public enum Reply {}
}

extension CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var errors: [Cloudflare.Message]
        public var messages: [Cloudflare.Message]
        public let success: CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Reply.Delete.Success
        public var result: JSON?

        public init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], result: JSON? = nil) {
            self.errors = errors
            self.messages = messages
            self.result = result
            self.success = .`true`
        }

        private init(errors: [Cloudflare.Message], messages: [Cloudflare.Message], success: CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Reply.Delete.Success, result: JSON?) {
            self.errors = errors
            self.messages = messages
            self.success = success
            self.result = result
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Reply.Delete.Success {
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

extension CloudflareContracts22.Accounts.Logs.Control.Cmb.Config.Reply.Delete {
    public enum Success: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension CloudflareContracts22.Accounts.Logs.Control {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Cmb: Cmb.Interface, Sendable {
        public protocol Interface {
            var config: CloudflareContracts22.Accounts.Logs.Control.Cmb.Config { get }
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Control.Cmb: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Control: Control.Interface, Sendable {
        public protocol Interface {
            var cmb: CloudflareContracts22.Accounts.Logs.Control.Cmb { get }
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Control: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Available: Available.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.LexAvailableDestinationListResponse
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Available: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Available.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logs/explorer/datasets/available"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexAvailableDestinationListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexAvailableDestinationListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Datasets: Datasets.Interface, Sendable {
        public protocol Interface {
            var available: CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Available { get }
            func list(accountId: String, _ query: CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetSummaryListResponse
            func create(accountId: String, _ request: CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Request.Create) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse
            func get(accountId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse
            func replace(
                accountId: String,
                datasetId: String,
                _ request: CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse
            func delete(accountId: String, datasetId: String) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets: HTTP.Interface {}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "logs/explorer/datasets"
        HTTP.Query.form(CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetSummaryListResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetSummaryListResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "logs/explorer/datasets"
        HTTP.Body.json(CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/logs/explorer/datasets/available")
        "client/v4/accounts"
        \.accountId
        "logs/explorer/datasets"
        \.datasetId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "logs/explorer/datasets"
        \.datasetId
        HTTP.Body.json(CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "logs/explorer/datasets"
        \.datasetId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LexDatasetDetailResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LexDatasetDetailResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var includeZones: Bool?

        public init(includeZones: Bool? = nil) {
            self.includeZones = includeZones
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var dataset: String
        public var fields: [Cloudflare.LexLogField]?
        public var filter: String?
        public var filterAttackTraffic: Bool?

        public init(dataset: String, fields: [Cloudflare.LexLogField]? = nil, filter: String? = nil, filterAttackTraffic: Bool? = nil) {
            self.dataset = dataset
            self.fields = fields
            self.filter = filter
            self.filterAttackTraffic = filterAttackTraffic
        }
    }
}

extension CloudflareContracts22.Accounts.Logs.Explorer.Datasets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var deletionProtection: Bool?
        public var fields: [Cloudflare.LexLogField]?
        public var filter: String?
        public var filterAttackTraffic: Bool?

        public init(enabled: Bool, deletionProtection: Bool? = nil, fields: [Cloudflare.LexLogField]? = nil, filter: String? = nil, filterAttackTraffic: Bool? = nil) {
            self.enabled = enabled
            self.deletionProtection = deletionProtection
            self.fields = fields
            self.filter = filter
            self.filterAttackTraffic = filterAttackTraffic
        }
    }
}
