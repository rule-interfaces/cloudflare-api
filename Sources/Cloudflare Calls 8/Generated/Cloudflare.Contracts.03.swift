public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_10
import Cloudflare_Contracts_16
public import Cloudflare_Contracts_30
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_12
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Cloudflare_Types_9
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Zerotrust.Routes {
    public struct HostnameRoute: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let hostnameRouteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Zerotrust.Routes {
    public func hostnameRoute(_ hostnameRouteId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Zerotrust.Routes.HostnameRoute {
        .init(contract: contract, accountId: accountId, hostnameRouteId: hostnameRouteId)
    }
}

extension Cloudflare.Path.Account.Zerotrust.Routes.HostnameRoute {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRouteResponseSingle {
        try await self.contract.accounts.zerotrust.routes.hostname.get(accountId: self.accountId, hostnameRouteId: self.hostnameRouteId)
    }

    public func update(
        comment: String? = nil,
        hostname: String? = nil,
        matchType: CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Update.MatchType? = nil,
        tunnelId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRouteResponseSingle {
        try await self.contract.accounts.zerotrust.routes.hostname.update(
            accountId: self.accountId,
            hostnameRouteId: self.hostnameRouteId,
            CloudflareContracts30.Accounts.Zerotrust.Routes.Hostname.Request.Update(comment: comment, hostname: hostname, matchType: matchType, tunnelId: tunnelId)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TunnelHostnameRouteResponseSingle {
        try await self.contract.accounts.zerotrust.routes.hostname.delete(accountId: self.accountId, hostnameRouteId: self.hostnameRouteId)
    }
}

extension Cloudflare.Path.Account.Zerotrust {
    public struct Subnets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Zerotrust {
    public var subnets: Cloudflare.Path.Account.Zerotrust.Subnets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets {
    public func list(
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
    ) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseCollection {
        try await self.contract.accounts.zerotrust.subnets.list(
            accountId: self.accountId,
            CloudflareContracts30.Accounts.Zerotrust.Subnets.Request.ListQuery(
                name: name,
                comment: comment,
                network: network,
                existedAt: existedAt,
                addressFamily: addressFamily,
                isDefaultNetwork: isDefaultNetwork,
                isDeleted: isDeleted,
                sortOrder: sortOrder,
                subnetTypes: subnetTypes,
                perPage: perPage,
                page: page
            )
        )
    }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets {
    public struct CloudflareSource: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets {
    public var cloudflareSource: Cloudflare.Path.Account.Zerotrust.Subnets.CloudflareSource { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets.CloudflareSource {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let addressFamily: String
    }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets.CloudflareSource {
    public func callAsFunction(_ addressFamily: String) -> Cloudflare.Path.Account.Zerotrust.Subnets.CloudflareSource.Item {
        .init(contract: contract, accountId: accountId, addressFamily: addressFamily)
    }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets.CloudflareSource.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle {
        try await self.contract.accounts.zerotrust.subnets.cloudflareSource.get(accountId: self.accountId, addressFamily: self.addressFamily)
    }

    public func update(comment: String? = nil, name: String? = nil, network: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle {
        try await self.contract.accounts.zerotrust.subnets.cloudflareSource.update(
            accountId: self.accountId,
            addressFamily: self.addressFamily,
            CloudflareContracts30.Accounts.Zerotrust.Subnets.CloudflareSource.Request.Update(comment: comment, name: name, network: network)
        )
    }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets {
    public struct InitialResolvedIp: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets {
    public var initialResolvedIp: Cloudflare.Path.Account.Zerotrust.Subnets.InitialResolvedIp { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets.InitialResolvedIp {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let addressFamily: String
    }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets.InitialResolvedIp {
    public func callAsFunction(_ addressFamily: String) -> Cloudflare.Path.Account.Zerotrust.Subnets.InitialResolvedIp.Item {
        .init(contract: contract, accountId: accountId, addressFamily: addressFamily)
    }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets.InitialResolvedIp.Item {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle {
        try await self.contract.accounts.zerotrust.subnets.initialResolvedIp.get(accountId: self.accountId, addressFamily: self.addressFamily)
    }

    public func replace(comment: String? = nil, name: String? = nil, network: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle {
        try await self.contract.accounts.zerotrust.subnets.initialResolvedIp.replace(
            accountId: self.accountId,
            addressFamily: self.addressFamily,
            CloudflareContracts30.Accounts.Zerotrust.Subnets.InitialResolvedIp.Request.Replace(comment: comment, name: name, network: network)
        )
    }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets {
    public struct Warp: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets {
    public var warp: Cloudflare.Path.Account.Zerotrust.Subnets.Warp { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets.Warp {
    public func create(name: String, network: String, comment: String? = nil, isDefaultNetwork: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle {
        try await self.contract.accounts.zerotrust.subnets.warp.create(
            accountId: self.accountId,
            CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Request.Create(name: name, network: network, comment: comment, isDefaultNetwork: isDefaultNetwork)
        )
    }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets {
    public struct Subnet: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let subnetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets {
    public func subnet(_ subnetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Zerotrust.Subnets.Subnet { .init(contract: contract, accountId: accountId, subnetId: subnetId) }
}

extension Cloudflare.Path.Account.Zerotrust.Subnets.Subnet {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle {
        try await self.contract.accounts.zerotrust.subnets.warp.get(accountId: self.accountId, subnetId: self.subnetId)
    }

    public func update(comment: String? = nil, isDefaultNetwork: Bool? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingle {
        try await self.contract.accounts.zerotrust.subnets.warp.update(
            accountId: self.accountId,
            subnetId: self.subnetId,
            CloudflareContracts30.Accounts.Zerotrust.Subnets.Warp.Request.Update(comment: comment, isDefaultNetwork: isDefaultNetwork, name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TunnelSubnetResponseSingleNullable {
        try await self.contract.accounts.zerotrust.subnets.warp.delete(accountId: self.accountId, subnetId: self.subnetId)
    }
}

extension Cloudflare.Path.Account {
    public struct ZtRiskScoring: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var ztRiskScoring: Cloudflare.Path.Account.ZtRiskScoring { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ZtRiskScoring {
    public struct Behaviors: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring {
    public var behaviors: Cloudflare.Path.Account.ZtRiskScoring.Behaviors { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Behaviors {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringBehaviorsResponse { try await self.contract.accounts.ztRiskScoring.behaviors.get(accountId: self.accountId) }

    public func replace(behaviors: [String: Cloudflare.RiskScoringUpdateBehavior]) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringBehaviorsResponse {
        try await self.contract.accounts.ztRiskScoring.behaviors.replace(
            accountId: self.accountId,
            CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request.ReplaceAccountIdRequest(behaviors: behaviors)
        )
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Behaviors {
    public struct HighDlp: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Behaviors {
    public var highDlp: Cloudflare.Path.Account.ZtRiskScoring.Behaviors.HighDlp { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Behaviors.HighDlp {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringHighDlpBehaviorResponse {
        try await self.contract.accounts.ztRiskScoring.behaviors.highDlp.get(accountId: self.accountId)
    }

    public func replace(
        enabled: Bool,
        config: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request.Replace.Config? = nil,
        points: Int64? = nil,
        riskLevel: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request.Replace.RiskLevel? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringHighDlpBehaviorResponse {
        try await self.contract.accounts.ztRiskScoring.behaviors.highDlp.replace(
            accountId: self.accountId,
            CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.HighDlp.Request.Replace(enabled: enabled, config: config, points: points, riskLevel: riskLevel)
        )
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring {
    public struct Integrations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring {
    public var integrations: Cloudflare.Path.Account.ZtRiskScoring.Integrations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Integrations {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.List {
        try await self.contract.accounts.ztRiskScoring.integrations.list(accountId: self.accountId)
    }

    public func create(
        tenantUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        referenceId: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Create {
        try await self.contract.accounts.ztRiskScoring.integrations.create(
            accountId: self.accountId,
            CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Request.Create(tenantUrl: tenantUrl, referenceId: referenceId)
        )
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Integrations {
    public struct ReferenceId: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Integrations {
    public var referenceId: Cloudflare.Path.Account.ZtRiskScoring.Integrations.ReferenceId { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Integrations {
    public struct Reference: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let referenceId: String
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Integrations {
    public func reference(_ referenceId: String) -> Cloudflare.Path.Account.ZtRiskScoring.Integrations.Reference { .init(contract: contract, accountId: accountId, referenceId: referenceId) }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Integrations.Reference {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.ReferenceId.Reply.Get {
        try await self.contract.accounts.ztRiskScoring.integrations.referenceId.get(accountId: self.accountId, referenceId: self.referenceId)
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring {
    public struct Summary: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring {
    public var summary: Cloudflare.Path.Account.ZtRiskScoring.Summary { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Summary {
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil,
        orderBy: CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery.OrderBy? = nil,
        direction: CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringRiskSummaryResponse {
        try await self.contract.accounts.ztRiskScoring.summary.get(
            accountId: self.accountId,
            CloudflareContracts30.Accounts.ZtRiskScoring.Summary.Request.GetQuery(page: page, perPage: perPage, orderBy: orderBy, direction: direction)
        )
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring {
    public struct Behavior: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let behaviorId: String
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring {
    public func behavior(_ behaviorId: String) -> Cloudflare.Path.Account.ZtRiskScoring.Behavior { .init(contract: contract, accountId: accountId, behaviorId: behaviorId) }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Behavior {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringBehaviorResponse {
        try await self.contract.accounts.ztRiskScoring.behaviors.get(accountId: self.accountId, behaviorId: self.behaviorId)
    }

    public func replace(
        enabled: Bool,
        points: Int64? = nil,
        riskLevel: CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request.ReplaceAccountIdBehaviorId.RiskLevel? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringBehaviorResponse {
        try await self.contract.accounts.ztRiskScoring.behaviors.replace(
            accountId: self.accountId,
            behaviorId: self.behaviorId,
            CloudflareContracts30.Accounts.ZtRiskScoring.Behaviors.Request.ReplaceAccountIdBehaviorId(enabled: enabled, points: points, riskLevel: riskLevel)
        )
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring {
    public struct Integration: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring {
    public func integration(_ integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.ZtRiskScoring.Integration {
        .init(contract: contract, accountId: accountId, integrationId: integrationId)
    }
}

extension Cloudflare.Path.Account.ZtRiskScoring.Integration {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Get {
        try await self.contract.accounts.ztRiskScoring.integrations.get(accountId: self.accountId, integrationId: self.integrationId)
    }

    public func replace(
        active: Bool,
        tenantUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        referenceId: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Replace {
        try await self.contract.accounts.ztRiskScoring.integrations.replace(
            accountId: self.accountId,
            integrationId: self.integrationId,
            CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Request.Replace(active: active, tenantUrl: tenantUrl, referenceId: referenceId)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.ZtRiskScoring.Integrations.Reply.Delete {
        try await self.contract.accounts.ztRiskScoring.integrations.delete(accountId: self.accountId, integrationId: self.integrationId)
    }
}

extension Cloudflare.Path.Account {
    public struct Report: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let reportId: String
    }
}

extension Cloudflare.Path.Account {
    public func report(_ reportId: String) -> Cloudflare.Path.Account.Report { .init(contract: contract, accountId: accountId, reportId: reportId) }
}

extension Cloudflare.Path.Account.Report {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.AbuseReports.Reply.GetAccountIdReportId {
        try await self.contract.accounts.abuseReports.get(accountId: self.accountId, reportId: self.reportId)
    }

    public func update(_ request: Cloudflare.AbuseReportsSubmitReportRequest) async throws(Cloudflare.Failure) -> Cloudflare.AbuseReportsSubmitReportResponse {
        try await self.contract.accounts.abuseReports.update(accountId: self.accountId, reportId: self.reportId, request)
    }
}

extension Cloudflare.Path.Account.Report {
    public struct Appeals: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let reportId: String
    }
}

extension Cloudflare.Path.Account.Report {
    public var appeals: Cloudflare.Path.Account.Report.Appeals { .init(contract: contract, accountId: accountId, reportId: reportId) }
}

extension Cloudflare.Path.Account.Report.Appeals {
    public struct Eligibility: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let reportId: String
    }
}

extension Cloudflare.Path.Account.Report.Appeals {
    public var eligibility: Cloudflare.Path.Account.Report.Appeals.Eligibility { .init(contract: contract, accountId: accountId, reportId: reportId) }
}

extension Cloudflare.Path.Account.Report.Appeals.Eligibility {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.AbuseReports.Appeals.Eligibility.Reply.Get {
        try await self.contract.accounts.abuseReports.appeals.eligibility.get(accountId: self.accountId, reportId: self.reportId)
    }
}

extension Cloudflare.Path.Account.Report {
    public struct Emails: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let reportId: String
    }
}

extension Cloudflare.Path.Account.Report {
    public var emails: Cloudflare.Path.Account.Report.Emails { .init(contract: contract, accountId: accountId, reportId: reportId) }
}

extension Cloudflare.Path.Account.Report.Emails {
    public func get(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.AbuseReports.Emails.Reply.Get {
        try await self.contract.accounts.abuseReports.emails.get(
            accountId: self.accountId,
            reportId: self.reportId,
            CloudflareContracts10.Accounts.AbuseReports.Emails.Request.GetQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.Report {
    public struct Mitigations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let reportId: String
    }
}

extension Cloudflare.Path.Account.Report {
    public var mitigations: Cloudflare.Path.Account.Report.Mitigations { .init(contract: contract, accountId: accountId, reportId: reportId) }
}

extension Cloudflare.Path.Account.Report.Mitigations {
    public func get(
        page: Int64? = nil,
        perPage: Int64? = nil,
        sort: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.Sort? = nil,
        type: String? = nil,
        effectiveBefore: String? = nil,
        effectiveAfter: String? = nil,
        status: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.Status? = nil,
        entityType: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery.EntityType? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts10.Accounts.AbuseReports.Mitigations.Reply.Get {
        try await self.contract.accounts.abuseReports.mitigations.get(
            accountId: self.accountId,
            reportId: self.reportId,
            CloudflareContracts10.Accounts.AbuseReports.Mitigations.Request.GetQuery(
                page: page,
                perPage: perPage,
                sort: sort,
                type: type,
                effectiveBefore: effectiveBefore,
                effectiveAfter: effectiveAfter,
                status: status,
                entityType: entityType
            )
        )
    }
}

extension Cloudflare.Path.Account.Report.Mitigations {
    public struct Appeal: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let reportId: String
    }
}

extension Cloudflare.Path.Account.Report.Mitigations {
    public var appeal: Cloudflare.Path.Account.Report.Mitigations.Appeal { .init(contract: contract, accountId: accountId, reportId: reportId) }
}

extension Cloudflare.Path.Account.Report.Mitigations.Appeal {
    public func create(
        appeals: [Cloudflare.AbuseReportsMitigationAppeal]? = nil,
        data: Cloudflare.AbuseReportsDMCACounterNotice? = nil,
        explanation: String? = nil,
        type: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Request.Create.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AbuseReportsMitigationAppealResult {
        try await self.contract.accounts.abuseReports.mitigations.appeal.create(
            accountId: self.accountId,
            reportId: self.reportId,
            CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Request.Create(appeals: appeals, data: data, explanation: explanation, type: type)
        ).body
    }

    public func createReply(
        appeals: [Cloudflare.AbuseReportsMitigationAppeal]? = nil,
        data: Cloudflare.AbuseReportsDMCACounterNotice? = nil,
        explanation: String? = nil,
        type: CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Request.Create.TypeValue? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.AbuseReportsMitigationAppealResult> {
        try await self.contract.accounts.abuseReports.mitigations.appeal.create(
            accountId: self.accountId,
            reportId: self.reportId,
            CloudflareContracts10.Accounts.AbuseReports.Mitigations.Appeal.Request.Create(appeals: appeals, data: data, explanation: explanation, type: type)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct CustomCsr: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let customCsrId: String
    }
}

extension Cloudflare.Path.Account {
    public func customCsr(_ customCsrId: String) -> Cloudflare.Path.Account.CustomCsr { .init(contract: contract, accountId: accountId, customCsrId: customCsrId) }
}

extension Cloudflare.Path.Account.CustomCsr {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2 {
        try await self.contract.accounts.customCsrs.get(accountId: self.accountId, customCsrId: self.customCsrId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseIdOnly {
        try await self.contract.accounts.customCsrs.delete(accountId: self.accountId, customCsrId: self.customCsrId)
    }
}
