public import Cloudflare_Namespace
public import Cloudflare_Types
public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_4122
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import IETF_RFC_9562
public import Interface
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension CloudflareContracts3.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Update: Update.Interface, Sendable {
        public protocol Interface {
            var bulk: CloudflareContracts3.Accounts.CloudforceOne.Events.Update.Bulk { get }
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Update: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Delete: Delete.Interface, Sendable {
        public protocol Interface {
            func delete(
                accountId: String,
                datasetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
                _ query: CloudflareContracts3.Accounts.CloudforceOne.Events.Delete.Request.DeleteQuery
            ) async throws(Cloudflare.Failure) -> Double
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Delete: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Delete.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except(
            "client/v4/accounts/{}/cloudforce-one/events/categories/{}",
            "client/v4/accounts/{}/cloudforce-one/events/dataset/{}",
            "client/v4/accounts/{}/cloudforce-one/events/event_tag/{}",
            "client/v4/accounts/{}/cloudforce-one/events/queries/{}",
            "client/v4/accounts/{}/cloudforce-one/events/relate/{}",
            "client/v4/accounts/{}/cloudforce-one/events/tag-categories/{}",
            "client/v4/accounts/{}/cloudforce-one/events/tags/{}"
        )
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/events"
        HTTP.Segment.form(Coder::Coder.Text<IETF.RFC.`9562`.UUID>.self)
        "delete"
        HTTP.Query.form(CloudflareContracts3.Accounts.CloudforceOne.Events.Delete.Request.DeleteQuery.self).minimum(1, "eventIds") { $0.eventIds.count }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Delete {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.Events.Delete.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        @Named("eventIds")
        public var eventIds: [String]

        public init(eventIds: [String]) {
            self.eventIds = eventIds
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BulkDismiss: BulkDismiss.Interface, Sendable {
        public protocol Interface {
            func create(
                accountId: String,
                _ request: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request.Create
            ) async throws(Cloudflare.Failure) -> CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss: HTTP.Interface {}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "cloudforce-one/v2/brand-protection/domain/matches/bulk-dismiss"
        HTTP.Body.json(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request.Create.self)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss {
    public enum Request {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var action: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request.Create.Action
        public var matchIds: [Int64]?
        public var matches: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request.Create.Matches]?

        public init(
            action: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request.Create.Action,
            matchIds: [Int64]? = nil,
            matches: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request.Create.Matches]? = nil
        ) {
            self.action = action
            self.matchIds = matchIds
            self.matches = matches
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss {
    public enum Reply {}
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply {
    public enum Create: Hashable, Sendable, JSON.Coded {
        indirect case object(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object)
        indirect case object2(CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object2)
        case other(JSON)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dismiss": .dismiss
            case "undismiss": .undismiss
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dismiss: "dismiss"
        case .undismiss: "undismiss"
        case .other(let value): value
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dismiss
        case undismiss
        case other(String)
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Matches: Hashable, Sendable, JSON.Coded {
        public var domainId: Int64
        public var queryId: Int64

        public init(domainId: Int64, queryId: Int64) {
            self.domainId = domainId
            self.queryId = queryId
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var domainId: Int64
        public var queryId: Int64
        public var success: Bool
        public var error: String?

        public init(domainId: Int64, queryId: Int64, success: Bool, error: String? = nil) {
            self.domainId = domainId
            self.queryId = queryId
            self.success = success
            self.error = error
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var results: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object.Result.Results]

        public init(results: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object.Result.Results]) {
            self.results = results
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object2.Result {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Results: Hashable, Sendable, JSON.Coded {
        public var matchId: Int64
        public var success: Bool
        public var error: String?

        public init(matchId: Int64, success: Bool, error: String? = nil) {
            self.matchId = matchId
            self.success = success
            self.error = error
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object2 {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Result: Hashable, Sendable, JSON.Coded {
        public var results: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object2.Result.Results]

        public init(results: [CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object2.Result.Results]) {
            self.results = results
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create {
    public static var coder: Cloudflare.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Cloudflare.has(json, ["success", "result"]) {
                    do throws(JSON.Error) {
                        return .object(try CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && Cloudflare.has(json, ["success", "result"]) {
                    return .object2(try CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object2.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object.coder.json(value)
                case .object2(let value): try CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object2.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object.Result
        public var success: Bool

        public init(result: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}

extension CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object2: Hashable, Sendable, JSON.Coded {
        public var result: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object2.Result
        public var success: Bool

        public init(result: CloudflareContracts3.Accounts.CloudforceOne.V2.BrandProtection.Domain.Matches.BulkDismiss.Reply.Create.Object2.Result, success: Bool) {
            self.result = result
            self.success = success
        }
    }
}
