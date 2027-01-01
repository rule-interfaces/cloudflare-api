public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_4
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

extension CloudflareContracts30.Accounts.Zerotrust {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Subnets: Subnets.Interface, Sendable {
        public protocol Interface {
            var cloudflareSource: CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource { get }
            var initialResolvedIp: CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp { get }
            var warp: CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp { get }
            func list(accountId: String, _ query: CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseCollection
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets: HTTP.Interface {}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zerotrust/subnets"
        HTTP.Query.form(CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.TunnelSubnetResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.TunnelSubnetResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var comment: String?
        public var network: String?
        public var existedAt: String?
        public var addressFamily: CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery.AddressFamily?
        public var isDefaultNetwork: Bool?
        public var isDeleted: Bool?
        public var sortOrder: CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery.SortOrder?
        public var subnetTypes: CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery.SubnetTypes?
        public var perPage: Int64?
        public var page: Double?

        public init(
            name: String? = nil,
            comment: String? = nil,
            network: String? = nil,
            existedAt: String? = nil,
            addressFamily: CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery.AddressFamily? = nil,
            isDefaultNetwork: Bool? = nil,
            isDeleted: Bool? = nil,
            sortOrder: CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery.SortOrder? = nil,
            subnetTypes: CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery.SubnetTypes? = nil,
            perPage: Int64? = nil,
            page: Double? = nil
        ) {
            self.name = name
            self.comment = comment
            self.network = network
            self.existedAt = existedAt
            self.addressFamily = addressFamily
            self.isDefaultNetwork = isDefaultNetwork
            self.isDeleted = isDeleted
            self.sortOrder = sortOrder
            self.subnetTypes = subnetTypes
            self.perPage = perPage
            self.page = page
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery.AddressFamily {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery.SortOrder {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery.SubnetTypes {
    public var description: String { rawValue }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery {
    public enum AddressFamily: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case v4
        case v6
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery {
    public enum SortOrder: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery {
    public enum SubnetTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case cloudflareSource = "cloudflare_source"
        case initialResolvedIp = "initial_resolved_ip"
        case warp
    }
}

extension CloudflareContracts30.Accounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Zerotrust: Zerotrust.Interface, Sendable {
        public protocol Interface {
            var connectivitySettings: CloudflareContracts30.Accounts.Zerotrust.ConnectivitySettings { get }
            var region: CloudflareContracts30.Accounts.Zerotrust.Region { get }
            var regions: CloudflareContracts30.Accounts.Zerotrust.Regions { get }
            var routes: CloudflareContracts30.Accounts.Zerotrust.Routes { get }
            var subnets: CloudflareContracts30.Accounts.Zerotrust.Subnets { get }
        }
    }
}

extension CloudflareContracts30.Accounts.Zerotrust: HTTP.Interface {}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct HighDlp: HighDlp.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringHighDlpBehaviorResponse
            func replace(
                accountId: String,
                _ request: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringHighDlpBehaviorResponse
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp: HTTP.Interface {}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/behaviors/high_dlp"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RiskScoringHighDlpBehaviorResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RiskScoringHighDlpBehaviorResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/behaviors/high_dlp"
        HTTP.Body.json(CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RiskScoringHighDlpBehaviorResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RiskScoringHighDlpBehaviorResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var config: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request.Replace.Config?
        public var points: Int64?
        public var riskLevel: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request.Replace.RiskLevel?

        public init(
            enabled: Bool,
            config: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request.Replace.Config? = nil,
            points: Int64? = nil,
            riskLevel: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request.Replace.RiskLevel? = nil
        ) {
            self.enabled = enabled
            self.config = config
            self.points = points
            self.riskLevel = riskLevel
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request.Replace.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Config: Hashable, Sendable, JSON.Coded {
        public var durationSecs: Int64
        public var hits: Int64

        public init(durationSecs: Int64, hits: Int64) {
            self.durationSecs = durationSecs
            self.hits = hits
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request.Replace {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case other(String)
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Behaviors: Behaviors.Interface, Sendable {
        public protocol Interface {
            var highDlp: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp { get }
            func get(accountId: String) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringBehaviorsResponse
            func replace(
                accountId: String,
                _ request: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request.ReplaceAccountIdRequest
            ) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringBehaviorsResponse
            func get(accountId: String, behaviorId: String) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringBehaviorResponse
            func replace(
                accountId: String,
                behaviorId: String,
                _ request: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request.ReplaceAccountIdBehaviorId
            ) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringBehaviorResponse
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors: HTTP.Interface {}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.GetAccountId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/behaviors"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RiskScoringBehaviorsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RiskScoringBehaviorsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.ReplaceAccountIdRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/behaviors"
        HTTP.Body.json(CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request.ReplaceAccountIdRequest.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RiskScoringBehaviorsResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RiskScoringBehaviorsResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.GetAccountIdBehaviorId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("client/v4/accounts/{}/zt_risk_scoring/behaviors/high_dlp")
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/behaviors"
        \.behaviorId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RiskScoringBehaviorResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RiskScoringBehaviorResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.ReplaceAccountIdBehaviorId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("client/v4/accounts/{}/zt_risk_scoring/behaviors/high_dlp")
        "client/v4/accounts"
        \.accountId
        "zt_risk_scoring/behaviors"
        \.behaviorId
        HTTP.Body.json(CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request.ReplaceAccountIdBehaviorId.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.RiskScoringBehaviorResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.RiskScoringBehaviorResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors {
    public enum Request {}
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceAccountIdRequest: Hashable, Sendable, JSON.Coded {
        public var behaviors: [String: Cloudflare.RiskScoringUpdateBehavior]

        public init(behaviors: [String: Cloudflare.RiskScoringUpdateBehavior]) {
            self.behaviors = behaviors
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceAccountIdBehaviorId: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var points: Int64?
        public var riskLevel: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request.ReplaceAccountIdBehaviorId.RiskLevel?

        public init(enabled: Bool, points: Int64? = nil, riskLevel: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request.ReplaceAccountIdBehaviorId.RiskLevel? = nil) {
            self.enabled = enabled
            self.points = points
            self.riskLevel = riskLevel
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request.ReplaceAccountIdBehaviorId.RiskLevel {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "info": .info
            case "low": .low
            case "medium": .medium
            case "high": .high
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .info: "info"
        case .low: "low"
        case .medium: "medium"
        case .high: "high"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request.ReplaceAccountIdBehaviorId {
    public enum RiskLevel: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case info
        case low
        case medium
        case high
        case other(String)
    }
}
