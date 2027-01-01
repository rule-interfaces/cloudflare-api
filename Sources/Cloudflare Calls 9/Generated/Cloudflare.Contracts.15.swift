public import Cloudflare_Calls_1
public import Cloudflare_Contracts_45
public import Cloudflare_Contracts_46
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339

extension Cloudflare.Path.Scope.Logs.Explorer.Query {
    public struct Sql: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Logs.Explorer.Query {
    public var sql: Cloudflare.Path.Scope.Logs.Explorer.Query.Sql { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Logs.Explorer.Query.Sql {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(query: String) async throws(Cloudflare.Failure) -> Cloudflare.LexQueryResponse {
        try await self.contract.logs.explorer.query.sql.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Logs.Explorer.Query.Sql.Request.ListQuery(query: query)
        )
    }

    public func create(_ request: String) async throws(Cloudflare.Failure) -> Cloudflare.LexQueryResponse {
        try await self.contract.logs.explorer.query.sql.create(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, request)
    }
}

extension Cloudflare.Path.Scope.Logs.Explorer {
    public struct Dataset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let datasetId: String
    }
}

extension Cloudflare.Path.Scope.Logs.Explorer {
    public func dataset(_ datasetId: String) -> Cloudflare.Path.Scope.Logs.Explorer.Dataset {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, datasetId: datasetId)
    }
}

extension Cloudflare.Path.Scope.Logs.Explorer.Dataset {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse {
        try await self.contract.logs.explorer.datasets.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, datasetId: self.datasetId)
    }

    public func replace(
        enabled: Bool,
        deletionProtection: Bool? = nil,
        fields: [Cloudflare.LexLogField]? = nil,
        filter: String? = nil,
        filterAttackTraffic: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse {
        try await self.contract.logs.explorer.datasets.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            datasetId: self.datasetId,
            CloudflareContracts45.Logs.Explorer.Datasets.Request.Replace(
                enabled: enabled,
                deletionProtection: deletionProtection,
                fields: fields,
                filter: filter,
                filterAttackTraffic: filterAttackTraffic
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.LexDatasetDetailResponse {
        try await self.contract.logs.explorer.datasets.delete(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, datasetId: self.datasetId)
    }
}

extension Cloudflare.Path.Scope {
    public struct Media: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var media: Cloudflare.Path.Scope.Media { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Media {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Media {
    public var usage: Cloudflare.Path.Scope.Media.Usage { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Media.Usage {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        metrics: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        timeDelta: CloudflareContracts45.Media.Usage.Request.ListQuery.TimeDelta? = nil,
        limit: Int64? = nil,
        filters: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.UsageAnalyticsStreamUsageResponse {
        try await self.contract.media.usage.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Media.Usage.Request.ListQuery(metrics: metrics, since: since, until: until, timeDelta: timeDelta, limit: limit, filters: filters)
        )
    }
}

extension Cloudflare.Path.Scope {
    public struct Monetization: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var monetization: Cloudflare.Path.Scope.Monetization { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Monetization {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationEligibilityResponse {
        try await self.contract.monetization.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }

    public func create() async throws(Cloudflare.Failure) -> Cloudflare.MonetizationMonetizationAccountEligibilityCheckResponse {
        try await self.contract.monetization.create(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, CloudflareContracts45.Monetization.Request.Create())
    }
}

extension Cloudflare.Path.Scope {
    public struct Rulesets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var rulesets: Cloudflare.Path.Scope.Rulesets { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Rulesets {
    public func list(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Reply.List {
        try await self.contract.rulesets.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Rulesets.Request.ListQuery(cursor: cursor, perPage: perPage)
        )
    }

    public func create(
        id: String,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        name: String,
        version: String,
        kind: CloudflareContracts45.Rulesets.Request.Create.Kind,
        phase: CloudflareContracts45.Rulesets.Request.Create.Phase,
        dryRun: Bool? = nil,
        description: String? = nil,
        rules: [Cloudflare.RulesetsRequestRule]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Reply.Create {
        try await self.contract.rulesets.create(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts45.Rulesets.Request.CreateQuery(dryRun: dryRun),
            CloudflareContracts45.Rulesets.Request.Create(id: id, lastUpdated: lastUpdated, name: name, version: version, kind: kind, phase: phase, description: description, rules: rules)
        )
    }
}

extension Cloudflare.Path.Scope.Rulesets {
    public struct Phases: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.Rulesets {
    public var phases: Cloudflare.Path.Scope.Rulesets.Phases { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.Rulesets {
    public struct RulesetPhase: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let rulesetPhase: String
    }
}

extension Cloudflare.Path.Scope.Rulesets {
    public func rulesetPhase(_ rulesetPhase: String) -> Cloudflare.Path.Scope.Rulesets.RulesetPhase {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, rulesetPhase: rulesetPhase)
    }
}

extension Cloudflare.Path.Scope.Rulesets.RulesetPhase {
    public struct Entrypoint: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let rulesetPhase: String
    }
}

extension Cloudflare.Path.Scope.Rulesets.RulesetPhase {
    public var entrypoint: Cloudflare.Path.Scope.Rulesets.RulesetPhase.Entrypoint {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, rulesetPhase: rulesetPhase)
    }
}

extension Cloudflare.Path.Scope.Rulesets.RulesetPhase.Entrypoint {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Phases.Entrypoint.Reply.Get {
        try await self.contract.rulesets.phases.entrypoint.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, rulesetPhase: self.rulesetPhase)
    }

    public func replace(
        id: String,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        version: String,
        dryRun: Bool? = nil,
        description: String? = nil,
        name: String? = nil,
        rules: [Cloudflare.RulesetsRequestRule]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Phases.Entrypoint.Reply.Replace {
        try await self.contract.rulesets.phases.entrypoint.replace(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            rulesetPhase: self.rulesetPhase,
            CloudflareContracts45.Rulesets.Phases.Entrypoint.Request.ReplaceQuery(dryRun: dryRun),
            CloudflareContracts45.Rulesets.Phases.Entrypoint.Request.Replace(id: id, lastUpdated: lastUpdated, version: version, description: description, name: name, rules: rules)
        )
    }
}

extension Cloudflare.Path.Scope.Rulesets.RulesetPhase.Entrypoint {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let rulesetPhase: String
    }
}

extension Cloudflare.Path.Scope.Rulesets.RulesetPhase.Entrypoint {
    public var versions: Cloudflare.Path.Scope.Rulesets.RulesetPhase.Entrypoint.Versions {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, rulesetPhase: rulesetPhase)
    }
}

extension Cloudflare.Path.Scope.Rulesets.RulesetPhase.Entrypoint.Versions {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.List {
        try await self.contract.rulesets.phases.entrypoint.versions.list(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, rulesetPhase: self.rulesetPhase)
    }
}

extension Cloudflare.Path.Scope.Rulesets.RulesetPhase.Entrypoint {
    public struct RulesetVersion: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let rulesetPhase: String
        package let rulesetVersion: String
    }
}

extension Cloudflare.Path.Scope.Rulesets.RulesetPhase.Entrypoint {
    public func rulesetVersion(_ rulesetVersion: String) -> Cloudflare.Path.Scope.Rulesets.RulesetPhase.Entrypoint.RulesetVersion {
        .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, rulesetPhase: rulesetPhase, rulesetVersion: rulesetVersion)
    }
}

extension Cloudflare.Path.Scope.Rulesets.RulesetPhase.Entrypoint.RulesetVersion {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts45.Rulesets.Phases.Entrypoint.Versions.Reply.Get {
        try await self.contract.rulesets.phases.entrypoint.versions.get(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            rulesetPhase: self.rulesetPhase,
            rulesetVersion: self.rulesetVersion
        )
    }
}

extension Cloudflare.Path.Scope {
    public struct SecurityCenter: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope {
    public var securityCenter: Cloudflare.Path.Scope.SecurityCenter { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.SecurityCenter {
    public struct Insights: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.SecurityCenter {
    public var insights: Cloudflare.Path.Scope.SecurityCenter.Insights { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public func get(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts46.SecurityCenter.Insights.Request.GetQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts46.SecurityCenter.Insights.Request.GetQuery.Source]? = nil,
        severity: [CloudflareContracts46.SecurityCenter.Insights.Request.GetQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts46.SecurityCenter.Insights.Request.GetQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts46.SecurityCenter.Insights.Request.GetQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts46.SecurityCenter.Insights.Reply.Get {
        try await self.contract.securityCenter.insights.get(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts46.SecurityCenter.Insights.Request.GetQuery(
                dismissed: dismissed,
                issueClass: issueClass,
                issueType: issueType,
                product: product,
                source: source,
                severity: severity,
                subject: subject,
                issueClassNeq: issueClassNeq,
                issueTypeNeq: issueTypeNeq,
                productNeq: productNeq,
                severityNeq: severityNeq,
                subjectNeq: subjectNeq,
                page: page,
                perPage: perPage
            )
        )
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public struct AuditLog: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public var auditLog: Cloudflare.Path.Scope.SecurityCenter.Insights.AuditLog { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights.AuditLog {
    public func list(
        perPage: Int64? = nil,
        cursor: String? = nil,
        fieldChanged: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery.FieldChanged? = nil,
        changedBy: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        order: CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery.Order? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterAuditLogResponse {
        try await self.contract.securityCenter.insights.auditLog.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts46.SecurityCenter.Insights.AuditLog.Request.ListAccountOrZoneAccountOrZoneIdQuery(
                perPage: perPage,
                cursor: cursor,
                fieldChanged: fieldChanged,
                changedBy: changedBy,
                since: since,
                before: before,
                order: order
            )
        )
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public struct Class: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public var `class`: Cloudflare.Path.Scope.SecurityCenter.Insights.Class { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights.Class {
    public func list(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts46.SecurityCenter.Insights.Class.Request.ListQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts46.SecurityCenter.Insights.Class.Request.ListQuery.Source]? = nil,
        severity: [CloudflareContracts46.SecurityCenter.Insights.Class.Request.ListQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts46.SecurityCenter.Insights.Class.Request.ListQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts46.SecurityCenter.Insights.Class.Request.ListQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse {
        try await self.contract.securityCenter.insights.`class`.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts46.SecurityCenter.Insights.Class.Request.ListQuery(
                dismissed: dismissed,
                issueClass: issueClass,
                issueType: issueType,
                product: product,
                source: source,
                severity: severity,
                subject: subject,
                issueClassNeq: issueClassNeq,
                issueTypeNeq: issueTypeNeq,
                productNeq: productNeq,
                severityNeq: severityNeq,
                subjectNeq: subjectNeq
            )
        )
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public struct PartnerCount: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public var partnerCount: Cloudflare.Path.Scope.SecurityCenter.Insights.PartnerCount { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights.PartnerCount {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterPartnerInsightCountResponse {
        try await self.contract.securityCenter.insights.partnerCount.get(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts46.SecurityCenter.Insights.PartnerCount.Request.GetQuery()
        )
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public struct Scans: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public var scans: Cloudflare.Path.Scope.SecurityCenter.Insights.Scans { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights.Scans {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Get {
        try await self.contract.securityCenter.insights.scans.get(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId)
    }

    public func create(_ request: Cloudflare.SecurityCenterNewScanRequest) async throws(Cloudflare.Failure) -> CloudflareContracts46.SecurityCenter.Insights.Scans.Reply.Create {
        try await self.contract.securityCenter.insights.scans.create(accountOrZone: self.accountOrZone, accountOrZoneId: self.accountOrZoneId, request)
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public struct Severity: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public var severity: Cloudflare.Path.Scope.SecurityCenter.Insights.Severity { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights.Severity {
    public func list(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts46.SecurityCenter.Insights.Severity.Request.ListQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts46.SecurityCenter.Insights.Severity.Request.ListQuery.Source]? = nil,
        severity: [CloudflareContracts46.SecurityCenter.Insights.Severity.Request.ListQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts46.SecurityCenter.Insights.Severity.Request.ListQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts46.SecurityCenter.Insights.Severity.Request.ListQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse {
        try await self.contract.securityCenter.insights.severity.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts46.SecurityCenter.Insights.Severity.Request.ListQuery(
                dismissed: dismissed,
                issueClass: issueClass,
                issueType: issueType,
                product: product,
                source: source,
                severity: severity,
                subject: subject,
                issueClassNeq: issueClassNeq,
                issueTypeNeq: issueTypeNeq,
                productNeq: productNeq,
                severityNeq: severityNeq,
                subjectNeq: subjectNeq
            )
        )
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public struct TypeStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
    }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights {
    public var type: Cloudflare.Path.Scope.SecurityCenter.Insights.TypeStep { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId) }
}

extension Cloudflare.Path.Scope.SecurityCenter.Insights.TypeStep {
    public func list(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.Source]? = nil,
        severity: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse {
        try await self.contract.securityCenter.insights.typeValue.list(
            accountOrZone: self.accountOrZone,
            accountOrZoneId: self.accountOrZoneId,
            CloudflareContracts46.SecurityCenter.Insights.TypeValue.Request.ListQuery(
                dismissed: dismissed,
                issueClass: issueClass,
                issueType: issueType,
                product: product,
                source: source,
                severity: severity,
                subject: subject,
                issueClassNeq: issueClassNeq,
                issueTypeNeq: issueTypeNeq,
                productNeq: productNeq,
                severityNeq: severityNeq,
                subjectNeq: subjectNeq
            )
        )
    }
}

extension Cloudflare.Path.Scope.SecurityCenter {
    public struct Issue: Sendable {
        package let contract: CloudflareContracts.API
        package let accountOrZone: String
        package let accountOrZoneId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Scope.SecurityCenter {
    public func issue(_ issueId: String) -> Cloudflare.Path.Scope.SecurityCenter.Issue { .init(contract: contract, accountOrZone: accountOrZone, accountOrZoneId: accountOrZoneId, issueId: issueId) }
}
