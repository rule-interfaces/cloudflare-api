public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_7
public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension CloudflareContracts44.User.LoadBalancers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Preview: Preview.Interface, Sendable {
        public protocol Interface {
            func get(previewId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingPreviewResultResponse
        }
    }
}

extension CloudflareContracts44.User.LoadBalancers.Preview: HTTP.Interface {}

extension CloudflareContracts44.User.LoadBalancers.Preview.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/load_balancers/preview"
        \.previewId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingPreviewResultResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingPreviewResultResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.LoadBalancers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Regions: Regions.Interface, Sendable {
        public protocol Interface {
            func get(_ query: CloudflareContracts44.User.LoadBalancers.Regions.Request.GetQuery) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingRegionComponentsSchemasResponseCollection
        }
    }
}

extension CloudflareContracts44.User.LoadBalancers.Regions: HTTP.Interface {}

extension CloudflareContracts44.User.LoadBalancers.Regions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/load_balancers/regions"
        HTTP.Query.form(CloudflareContracts44.User.LoadBalancers.Regions.Request.GetQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingRegionComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingRegionComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.LoadBalancers.Regions {
    public enum Request {}
}

extension CloudflareContracts44.User.LoadBalancers.Regions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var subdivisionCode: String?
        public var countryCode: String?

        public init(subdivisionCode: String? = nil, countryCode: String? = nil) {
            self.subdivisionCode = subdivisionCode
            self.countryCode = countryCode
        }
    }
}

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LoadBalancers: LoadBalancers.Interface, Sendable {
        public protocol Interface {
            var monitors: CloudflareContracts44.User.LoadBalancers.Monitors { get }
            var pools: CloudflareContracts44.User.LoadBalancers.Pools { get }
            var preview: CloudflareContracts44.User.LoadBalancers.Preview { get }
            var regions: CloudflareContracts44.User.LoadBalancers.Regions { get }
        }
    }
}

extension CloudflareContracts44.User.LoadBalancers: HTTP.Interface {}

extension CloudflareContracts44.User.LoadBalancingAnalytics {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: CloudflareContracts44.User.LoadBalancingAnalytics.Events.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingComponentsSchemasResponseCollection
        }
    }
}

extension CloudflareContracts44.User.LoadBalancingAnalytics.Events: HTTP.Interface {}

extension CloudflareContracts44.User.LoadBalancingAnalytics.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/load_balancing_analytics/events"
        HTTP.Query.form(CloudflareContracts44.User.LoadBalancingAnalytics.Events.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingComponentsSchemasResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingComponentsSchemasResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.LoadBalancingAnalytics.Events {
    public enum Request {}
}

extension CloudflareContracts44.User.LoadBalancingAnalytics.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var poolName: String?
        public var originHealthy: Bool?
        public var poolId: String?
        public var since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var originName: String?
        public var poolHealthy: Bool?

        public init(
            page: Int64? = nil,
            perPage: Int64? = nil,
            until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            poolName: String? = nil,
            originHealthy: Bool? = nil,
            poolId: String? = nil,
            since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            originName: String? = nil,
            poolHealthy: Bool? = nil
        ) {
            self.page = page
            self.perPage = perPage
            self.until = until
            self.poolName = poolName
            self.originHealthy = originHealthy
            self.poolId = poolId
            self.since = since
            self.originName = originName
            self.poolHealthy = poolHealthy
        }
    }
}

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LoadBalancingAnalytics: LoadBalancingAnalytics.Interface, Sendable {
        public protocol Interface {
            var events: CloudflareContracts44.User.LoadBalancingAnalytics.Events { get }
        }
    }
}

extension CloudflareContracts44.User.LoadBalancingAnalytics: HTTP.Interface {}

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Memberships: Memberships.Interface, Sendable {
        public protocol Interface {
            func get(membershipId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleMembershipResponseWithPolicies
        }
    }
}

extension CloudflareContracts44.User.Memberships: HTTP.Interface {}

extension CloudflareContracts44.User.Memberships.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/memberships"
        \.membershipId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleMembershipResponseWithPolicies.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleMembershipResponseWithPolicies.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: CloudflareContracts44.User.Organizations.Request.ListQuery) async throws(Cloudflare.Failure) -> Cloudflare.IamCollectionOrganizationResponse
            func get(organizationId: String) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleOrganizationResponse
            func delete(organizationId: String) async throws(Cloudflare.Failure) -> CloudflareContracts44.User.Organizations.Reply.Delete
        }
    }
}

extension CloudflareContracts44.User.Organizations: HTTP.Interface {}

extension CloudflareContracts44.User.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/organizations"
        HTTP.Query.form(CloudflareContracts44.User.Organizations.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamCollectionOrganizationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamCollectionOrganizationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/user/organizations"
        \.organizationId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.IamSingleOrganizationResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.IamSingleOrganizationResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts44.User.Organizations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/user/organizations"
        \.organizationId
    }
}

extension CloudflareContracts44.User.Organizations {
    public enum Request {}
}

extension CloudflareContracts44.User.Organizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var name: String?
        public var page: Int64?
        public var perPage: Int64?
        public var order: CloudflareContracts44.User.Organizations.Request.ListQuery.Order?
        public var direction: CloudflareContracts44.User.Organizations.Request.ListQuery.Direction?
        public var match: CloudflareContracts44.User.Organizations.Request.ListQuery.Match?
        public var status: CloudflareContracts44.User.Organizations.Request.ListQuery.Status?

        public init(
            name: String? = nil,
            page: Int64? = nil,
            perPage: Int64? = nil,
            order: CloudflareContracts44.User.Organizations.Request.ListQuery.Order? = nil,
            direction: CloudflareContracts44.User.Organizations.Request.ListQuery.Direction? = nil,
            match: CloudflareContracts44.User.Organizations.Request.ListQuery.Match? = nil,
            status: CloudflareContracts44.User.Organizations.Request.ListQuery.Status? = nil
        ) {
            self.name = name
            self.page = page
            self.perPage = perPage
            self.order = order
            self.direction = direction
            self.match = match
            self.status = status
        }
    }
}

extension CloudflareContracts44.User.Organizations {
    public enum Reply {}
}

extension CloudflareContracts44.User.Organizations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var id: String?

        public init(id: String? = nil) {
            self.id = id
        }
    }
}

extension CloudflareContracts44.User.Organizations.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension CloudflareContracts44.User.Organizations.Request.ListQuery.Direction {
    public var description: String { rawValue }
}

extension CloudflareContracts44.User.Organizations.Request.ListQuery.Match {
    public var description: String { rawValue }
}

extension CloudflareContracts44.User.Organizations.Request.ListQuery.Status {
    public var description: String { rawValue }
}

extension CloudflareContracts44.User.Organizations.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case id
        case name
        case status
    }
}

extension CloudflareContracts44.User.Organizations.Request.ListQuery {
    public enum Direction: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}

extension CloudflareContracts44.User.Organizations.Request.ListQuery {
    public enum Match: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case any
        case all
    }
}

extension CloudflareContracts44.User.Organizations.Request.ListQuery {
    public enum Status: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case member
        case invited
    }
}
