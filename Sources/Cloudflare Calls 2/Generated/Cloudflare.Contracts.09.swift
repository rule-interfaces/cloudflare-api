public import Cloudflare_Calls_1
public import Cloudflare_Contracts_1
public import Cloudflare_Contracts_10
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_11
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986

extension Cloudflare.Path.Account.AbuseReports {
    public struct Submitted: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.AbuseReports {
    public var submitted: Cloudflare.Path.Account.AbuseReports.Submitted { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.AbuseReports.Submitted {
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil,
        sort: String? = nil,
        id: String? = nil,
        domain: [String]? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: [CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery.Status]? = nil,
        type: [CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery.TypeValue]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AbuseReportsSubmittedAbuseReportListResponse {
        try await self.contract.accounts.abuseReports.submitted.get(
            accountId: self.accountId,
            CloudflareContracts10.Accounts.AbuseReports.Submitted.Request.GetAccountIdQuery(
                page: page,
                perPage: perPage,
                sort: sort,
                id: id,
                domain: domain,
                createdBefore: createdBefore,
                createdAfter: createdAfter,
                status: status,
                type: type
            )
        )
    }
}

extension Cloudflare.Path.Account.AbuseReports {
    public struct Report: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let reportId: String
    }
}

extension Cloudflare.Path.Account.AbuseReports {
    public func report(_ reportId: String) -> Cloudflare.Path.Account.AbuseReports.Report { .init(contract: contract, accountId: accountId, reportId: reportId) }
}

extension Cloudflare.Path.Account.AbuseReports.Report {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.AbuseReportsSubmittedAbuseReportDetailResponse {
        try await self.contract.accounts.abuseReports.submitted.get(accountId: self.accountId, reportId: self.reportId)
    }
}

extension Cloudflare.Path.Account.AbuseReports.Report {
    public struct Emails: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let reportId: String
    }
}

extension Cloudflare.Path.Account.AbuseReports.Report {
    public var emails: Cloudflare.Path.Account.AbuseReports.Report.Emails { .init(contract: contract, accountId: accountId, reportId: reportId) }
}

extension Cloudflare.Path.Account.AbuseReports.Report.Emails {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AbuseReportsEmailListResponse {
        try await self.contract.accounts.abuseReports.submitted.emails.get(
            accountId: self.accountId,
            reportId: self.reportId,
            CloudflareContracts10.Accounts.AbuseReports.Submitted.Emails.Request.GetQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct Access: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var access: Cloudflare.Path.Account.Access { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access {
    public struct AiControls: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var aiControls: Cloudflare.Path.Account.Access.AiControls { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.AiControls {
    public struct Mcp: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls {
    public var mcp: Cloudflare.Path.Account.Access.AiControls.Mcp { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp {
    public struct Analytics: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp {
    public var analytics: Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics {
    public struct Portals: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics {
    public var portals: Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Portals { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics {
    public struct Servers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics {
    public var servers: Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Servers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics {
    public struct ToolCalls: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics {
    public var toolCalls: Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.ToolCalls { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.ToolCalls {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.ToolCalls {
    public var timeseries: Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries {
    public func get(
        granularity: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.Granularity? = nil,
        aggregate: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.Aggregate? = nil,
        tz: String? = nil,
        days: Int64? = nil,
        responseStatus: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery.ResponseStatus? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply {
        try await self.contract.accounts.access.aiControls.mcp.analytics.toolCalls.timeseries.get(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.ToolCalls.Timeseries.Request.GetQuery(
                granularity: granularity,
                aggregate: aggregate,
                tz: tz,
                days: days,
                responseStatus: responseStatus
            )
        )
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics {
    public struct Portal: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let portalId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics {
    public func portal(_ portalId: String) -> Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Portal { .init(contract: contract, accountId: accountId, portalId: portalId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Portal {
    public struct ToolCalls: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let portalId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Portal {
    public var toolCalls: Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Portal.ToolCalls { .init(contract: contract, accountId: accountId, portalId: portalId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Portal.ToolCalls {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let portalId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Portal.ToolCalls {
    public var timeseries: Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Portal.ToolCalls.Timeseries { .init(contract: contract, accountId: accountId, portalId: portalId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Portal.ToolCalls.Timeseries {
    public func get(
        granularity: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.Granularity? = nil,
        aggregate: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.Aggregate? = nil,
        tz: String? = nil,
        days: Int64? = nil,
        responseStatus: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery.ResponseStatus? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply {
        try await self.contract.accounts.access.aiControls.mcp.analytics.portals.toolCalls.timeseries.get(
            accountId: self.accountId,
            portalId: self.portalId,
            CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Portals.ToolCalls.Timeseries.Request.GetQuery(
                granularity: granularity,
                aggregate: aggregate,
                tz: tz,
                days: days,
                responseStatus: responseStatus
            )
        )
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics {
    public struct Server: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let serverId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics {
    public func server(_ serverId: String) -> Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Server { .init(contract: contract, accountId: accountId, serverId: serverId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Server {
    public struct ToolCalls: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let serverId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Server {
    public var toolCalls: Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Server.ToolCalls { .init(contract: contract, accountId: accountId, serverId: serverId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Server.ToolCalls {
    public struct Timeseries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let serverId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Server.ToolCalls {
    public var timeseries: Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Server.ToolCalls.Timeseries { .init(contract: contract, accountId: accountId, serverId: serverId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Analytics.Server.ToolCalls.Timeseries {
    public func get(
        granularity: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.Granularity? = nil,
        aggregate: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.Aggregate? = nil,
        tz: String? = nil,
        days: Int64? = nil,
        responseStatus: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery.ResponseStatus? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiPortalToolCallTimeseriesReply {
        try await self.contract.accounts.access.aiControls.mcp.analytics.servers.toolCalls.timeseries.get(
            accountId: self.accountId,
            serverId: self.serverId,
            CloudflareContracts1.Accounts.Access.AiControls.Mcp.Analytics.Servers.ToolCalls.Timeseries.Request.GetQuery(
                granularity: granularity,
                aggregate: aggregate,
                tz: tz,
                days: days,
                responseStatus: responseStatus
            )
        )
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp {
    public struct Portals: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp {
    public var portals: Cloudflare.Path.Account.Access.AiControls.Mcp.Portals { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Portals {
    public func list(page: Int64? = nil, perPage: Int64? = nil, search: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.List {
        try await self.contract.accounts.access.aiControls.mcp.portals.list(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.ListQuery(page: page, perPage: perPage, search: search)
        )
    }

    public func create(
        hostname: String,
        id: String,
        name: String,
        allowCodeMode: Bool? = nil,
        codeMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Create.CodeMode? = nil,
        description: String? = nil,
        secureWebGateway: Bool? = nil,
        servers: [Cloudflare.Servers]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreatePortalsReply {
        try await self.contract.accounts.access.aiControls.mcp.portals.create(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Create(
                hostname: hostname,
                id: id,
                name: name,
                allowCodeMode: allowCodeMode,
                codeMode: codeMode,
                description: description,
                secureWebGateway: secureWebGateway,
                servers: servers
            )
        )
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp {
    public struct Servers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp {
    public var servers: Cloudflare.Path.Account.Access.AiControls.Mcp.Servers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Servers {
    public func list(page: Int64? = nil, perPage: Int64? = nil, search: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.List {
        try await self.contract.accounts.access.aiControls.mcp.servers.list(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.ListQuery(page: page, perPage: perPage, search: search)
        )
    }

    public func create(
        authType: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create.AuthType,
        hostname: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        id: String,
        name: String,
        authCredentials: String? = nil,
        automaticXaaEnabled: Bool? = nil,
        clientSecret: String? = nil,
        description: String? = nil,
        isSharedOauthCallbackEnabled: Bool? = nil,
        secureWebGateway: Bool? = nil,
        updatedPrompts: [Cloudflare.UpdatedPrompts2]? = nil,
        updatedTools: [Cloudflare.UpdatedPrompts2]? = nil,
        xaaMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create.XaaMode? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreateServersReply {
        try await self.contract.accounts.access.aiControls.mcp.servers.create(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Create(
                authType: authType,
                hostname: hostname,
                id: id,
                name: name,
                authCredentials: authCredentials,
                automaticXaaEnabled: automaticXaaEnabled,
                clientSecret: clientSecret,
                description: description,
                isSharedOauthCallbackEnabled: isSharedOauthCallbackEnabled,
                secureWebGateway: secureWebGateway,
                updatedPrompts: updatedPrompts,
                updatedTools: updatedTools,
                xaaMode: xaaMode
            )
        )
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp {
    public struct Portal: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let portalId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp {
    public func portal(_ portalId: String) -> Cloudflare.Path.Account.Access.AiControls.Mcp.Portal { .init(contract: contract, accountId: accountId, portalId: portalId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Portal {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreatePortalsReply {
        try await self.contract.accounts.access.aiControls.mcp.portals.get(accountId: self.accountId, portalId: self.portalId)
    }

    public func replace(
        allowCodeMode: Bool? = nil,
        codeMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Replace.CodeMode? = nil,
        description: String? = nil,
        hostname: String? = nil,
        name: String? = nil,
        secureWebGateway: Bool? = nil,
        servers: [Cloudflare.Servers]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreatePortalsReply {
        try await self.contract.accounts.access.aiControls.mcp.portals.replace(
            accountId: self.accountId,
            portalId: self.portalId,
            CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Request.Replace(
                allowCodeMode: allowCodeMode,
                codeMode: codeMode,
                description: description,
                hostname: hostname,
                name: name,
                secureWebGateway: secureWebGateway,
                servers: servers
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Reply.Delete {
        try await self.contract.accounts.access.aiControls.mcp.portals.delete(accountId: self.accountId, portalId: self.portalId)
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Portal {
    public struct Servers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let portalId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Portal {
    public var servers: Cloudflare.Path.Account.Access.AiControls.Mcp.Portal.Servers { .init(contract: contract, accountId: accountId, portalId: portalId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Portal {
    public struct Server: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let portalId: String
        package let serverId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Portal {
    public func server(_ serverId: String) -> Cloudflare.Path.Account.Access.AiControls.Mcp.Portal.Server { .init(contract: contract, accountId: accountId, portalId: portalId, serverId: serverId) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Portal.Server {
    public struct EffectiveRedirectUri: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let portalId: String
        package let serverId: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Portal.Server {
    public var effectiveRedirectUri: Cloudflare.Path.Account.Access.AiControls.Mcp.Portal.Server.EffectiveRedirectUri {
        .init(contract: contract, accountId: accountId, portalId: portalId, serverId: serverId)
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Portal.Server.EffectiveRedirectUri {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.AiControls.Mcp.Portals.Servers.EffectiveRedirectUri.Reply.Get {
        try await self.contract.accounts.access.aiControls.mcp.portals.servers.effectiveRedirectUri.get(accountId: self.accountId, portalId: self.portalId, serverId: self.serverId)
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp {
    public struct Server: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp {
    public func server(_ id: String) -> Cloudflare.Path.Account.Access.AiControls.Mcp.Server { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.Access.AiControls.Mcp.Server {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreateServersReply {
        try await self.contract.accounts.access.aiControls.mcp.servers.get(accountId: self.accountId, id: self.id)
    }

    public func replace(
        authCredentials: String? = nil,
        automaticXaaEnabled: Bool? = nil,
        clientSecret: String? = nil,
        description: String? = nil,
        isSharedOauthCallbackEnabled: Bool? = nil,
        name: String? = nil,
        secureWebGateway: Bool? = nil,
        updatedPrompts: [Cloudflare.UpdatedPrompts2]? = nil,
        updatedTools: [Cloudflare.UpdatedPrompts2]? = nil,
        xaaMode: CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Replace.XaaMode? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreateServersReply {
        try await self.contract.accounts.access.aiControls.mcp.servers.replace(
            accountId: self.accountId,
            id: self.id,
            CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Request.Replace(
                authCredentials: authCredentials,
                automaticXaaEnabled: automaticXaaEnabled,
                clientSecret: clientSecret,
                description: description,
                isSharedOauthCallbackEnabled: isSharedOauthCallbackEnabled,
                name: name,
                secureWebGateway: secureWebGateway,
                updatedPrompts: updatedPrompts,
                updatedTools: updatedTools,
                xaaMode: xaaMode
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.McpPortalsApiCreateServersReply {
        try await self.contract.accounts.access.aiControls.mcp.servers.delete(accountId: self.accountId, id: self.id)
    }

    public func sync() async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.AiControls.Mcp.Servers.Reply.Sync {
        try await self.contract.accounts.access.aiControls.mcp.servers.sync(accountId: self.accountId, id: self.id)
    }
}

extension Cloudflare.Path.Account.Access {
    public struct Apps: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var apps: Cloudflare.Path.Account.Access.Apps { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Apps {
    public func list(
        name: String? = nil,
        domain: String? = nil,
        aud: String? = nil,
        targetAttributes: String? = nil,
        exact: Bool? = nil,
        search: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection7 {
        try await self.contract.accounts.access.apps.list(
            accountId: self.accountId,
            CloudflareContracts1.Accounts.Access.Apps.Request.ListQuery(
                name: name,
                domain: domain,
                aud: aud,
                targetAttributes: targetAttributes,
                exact: exact,
                search: search,
                page: page,
                perPage: perPage
            )
        )
    }

    public func create(_ request: Cloudflare.AccessAppRequest) async throws(Cloudflare.Failure) -> CloudflareContracts1.Accounts.Access.Apps.Reply.Create {
        try await self.contract.accounts.access.apps.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Access.Apps {
    public struct Ca: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access.Apps {
    public var ca: Cloudflare.Path.Account.Access.Apps.Ca { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.Apps.Ca {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection5 {
        try await self.contract.accounts.access.apps.ca.list(accountId: self.accountId, CloudflareContracts1.Accounts.Access.Apps.Ca.Request.ListQuery(page: page, perPage: perPage))
    }
}

extension Cloudflare.Path.Account.Access {
    public struct AuthenticatorDeviceAaguids: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Access {
    public var authenticatorDeviceAaguids: Cloudflare.Path.Account.Access.AuthenticatorDeviceAaguids { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Access.AuthenticatorDeviceAaguids {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.AccessResponseCollection16 { try await self.contract.accounts.access.authenticatorDeviceAaguids.list(accountId: self.accountId) }
}
