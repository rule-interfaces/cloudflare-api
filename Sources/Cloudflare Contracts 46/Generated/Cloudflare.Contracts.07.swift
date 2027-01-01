public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension CloudflareContracts46.SecurityCenter.Insights {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Classification: Classification.Interface, Sendable {
        public protocol Interface {
            func update(
                accountOrZone: String,
                accountOrZoneId: String,
                issueId: String,
                _ request: CloudflareContracts46.SecurityCenter.Insights.Classification.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle
        }
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.Classification: HTTP.Interface {}

extension CloudflareContracts46.SecurityCenter.Insights.Classification.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("client/v4/accounts/{}/security-center/insights/{}/classification", "client/v4/zones/{}/security-center/insights/{}/classification")
        "client/v4"
        \.accountOrZone
        \.accountOrZoneId
        "security-center/insights"
        \.issueId
        "classification"
        HTTP.Body.json(CloudflareContracts46.SecurityCenter.Insights.Classification.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.SecurityCenterApiResponseSingle.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.SecurityCenterApiResponseSingle.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.Classification {
    public enum Request {}
}

extension CloudflareContracts46.SecurityCenter.Insights.Classification.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var classification: CloudflareContracts46.SecurityCenter.Insights.Classification.Request.Update.Classification?
        public var rationale: String?

        public init(classification: CloudflareContracts46.SecurityCenter.Insights.Classification.Request.Update.Classification? = nil, rationale: String? = nil) {
            self.classification = classification
            self.rationale = rationale
        }
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.Classification.Request.Update.Classification {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "false_positive": .falsePositive
            case "accept_risk": .acceptRisk
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .falsePositive: "false_positive"
        case .acceptRisk: "accept_risk"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension CloudflareContracts46.SecurityCenter.Insights.Classification.Request.Update {
    public enum Classification: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case falsePositive
        case acceptRisk
        case other
        case otherValue(String)
    }
}
