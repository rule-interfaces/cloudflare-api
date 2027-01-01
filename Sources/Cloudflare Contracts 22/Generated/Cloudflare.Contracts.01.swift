public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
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

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct References: References.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, monitorGroupId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupReferencesResponse
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.References: HTTP.Interface {}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.References.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitor_groups"
        \.monitorGroupId
        "references"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorGroupReferencesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorGroupReferencesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MonitorGroups: MonitorGroups.Interface, Sendable {
        public protocol Interface {
            var references: CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.References { get }
            func list(
                accountId: String,
                _ query: CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request.ListQuery
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupResponseCollection
            func create(
                accountId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request.Create
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupSingleResponse
            func get(accountId: String, monitorGroupId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupSingleResponse
            func replace(
                accountId: String,
                monitorGroupId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request.Replace
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupSingleResponse
            func update(
                accountId: String,
                monitorGroupId: String,
                _ request: CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request.Update
            ) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupSingleResponse
            func delete(accountId: String, monitorGroupId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorGroupSingleResponse
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups: HTTP.Interface {}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitor_groups"
        HTTP.Query.form(CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request.ListQuery.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorGroupResponseCollection.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorGroupResponseCollection.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitor_groups"
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorGroupSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorGroupSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitor_groups"
        \.monitorGroupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorGroupSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorGroupSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitor_groups"
        \.monitorGroupId
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request.Replace.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorGroupSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorGroupSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitor_groups"
        \.monitorGroupId
        HTTP.Body.json(CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorGroupSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorGroupSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitor_groups"
        \.monitorGroupId
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorGroupSingleResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorGroupSingleResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups {
    public enum Request {}
}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var page: Int64?
        public var perPage: Int64?
        public var limit: Int64?
        public var offset: Int64?

        public init(page: Int64? = nil, perPage: Int64? = nil, limit: Int64? = nil, offset: Int64? = nil) {
            self.page = page
            self.perPage = perPage
            self.limit = limit
            self.offset = offset
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var members: [Cloudflare.LoadBalancingMonitorGroupMember]
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            description: String,
            id: String,
            members: [Cloudflare.LoadBalancingMonitorGroupMember],
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.description = description
            self.id = id
            self.members = members
            self.createdOn = createdOn
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var members: [Cloudflare.LoadBalancingMonitorGroupMember]
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            description: String,
            id: String,
            members: [Cloudflare.LoadBalancingMonitorGroupMember],
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.description = description
            self.id = id
            self.members = members
            self.createdOn = createdOn
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.MonitorGroups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var id: String
        public var members: [Cloudflare.LoadBalancingMonitorGroupMember]
        public var createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            description: String,
            id: String,
            members: [Cloudflare.LoadBalancingMonitorGroupMember],
            createdOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            modifiedOn: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.description = description
            self.id = id
            self.members = members
            self.createdOn = createdOn
            self.modifiedOn = modifiedOn
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct References: References.Interface, Sendable {
        public protocol Interface {
            func list(accountId: String, monitorId: String) async throws(Cloudflare.Failure) -> Cloudflare.LoadBalancingMonitorReferencesResponse
        }
    }
}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.References: HTTP.Interface {}

extension CloudflareContracts22.Accounts.LoadBalancers.Monitors.References.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "load_balancers/monitors"
        \.monitorId
        "references"
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.JSON<Cloudflare.LoadBalancingMonitorReferencesResponse.Codec>, Cloudflare.Failure.Refusal> {
        .init(HTTP.Reply.JSON(Cloudflare.LoadBalancingMonitorReferencesResponse.coder), or: Cloudflare.Failure.Refusal(withinSuccess: true))
    }
}
