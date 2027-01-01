public import Cloudflare_Calls_1
public import Cloudflare_Calls_8
public import Cloudflare_Contracts_40
public import Cloudflare_Contracts_41
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_2
public import Cloudflare_Types_4
public import Cloudflare_Types_6
public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_3986

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public struct AuditLog: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public var auditLog: Cloudflare.Path.Zone.SecurityCenter.Insights.AuditLog { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights.AuditLog {
    public func list(
        perPage: Int64? = nil,
        cursor: String? = nil,
        fieldChanged: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery.FieldChanged? = nil,
        changedBy: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        order: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery.Order? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterAuditLogResponse {
        try await self.contract.zones.securityCenter.insights.auditLog.list(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdQuery(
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

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public struct Class: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public var `class`: Cloudflare.Path.Zone.SecurityCenter.Insights.Class { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights.Class {
    public func list(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts40.Zones.SecurityCenter.Insights.Class.Request.ListQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts40.Zones.SecurityCenter.Insights.Class.Request.ListQuery.Source]? = nil,
        severity: [CloudflareContracts40.Zones.SecurityCenter.Insights.Class.Request.ListQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts40.Zones.SecurityCenter.Insights.Class.Request.ListQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts40.Zones.SecurityCenter.Insights.Class.Request.ListQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse {
        try await self.contract.zones.securityCenter.insights.`class`.list(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SecurityCenter.Insights.Class.Request.ListQuery(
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

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public struct PartnerCount: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public var partnerCount: Cloudflare.Path.Zone.SecurityCenter.Insights.PartnerCount { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights.PartnerCount {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterPartnerInsightCountResponse {
        try await self.contract.zones.securityCenter.insights.partnerCount.get(zoneId: self.zoneId, CloudflareContracts40.Zones.SecurityCenter.Insights.PartnerCount.Request.GetQuery())
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public struct Scans: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public var scans: Cloudflare.Path.Zone.SecurityCenter.Insights.Scans { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights.Scans {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SecurityCenter.Insights.Scans.Reply.Get {
        try await self.contract.zones.securityCenter.insights.scans.get(zoneId: self.zoneId)
    }

    public func create(_ request: Cloudflare.SecurityCenterNewScanRequest) async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SecurityCenter.Insights.Scans.Reply.Create {
        try await self.contract.zones.securityCenter.insights.scans.create(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public struct Severity: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public var severity: Cloudflare.Path.Zone.SecurityCenter.Insights.Severity { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights.Severity {
    public func list(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts40.Zones.SecurityCenter.Insights.Severity.Request.ListQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts40.Zones.SecurityCenter.Insights.Severity.Request.ListQuery.Source]? = nil,
        severity: [CloudflareContracts40.Zones.SecurityCenter.Insights.Severity.Request.ListQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts40.Zones.SecurityCenter.Insights.Severity.Request.ListQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts40.Zones.SecurityCenter.Insights.Severity.Request.ListQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse {
        try await self.contract.zones.securityCenter.insights.severity.list(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SecurityCenter.Insights.Severity.Request.ListQuery(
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

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public struct TypeStep: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights {
    public var type: Cloudflare.Path.Zone.SecurityCenter.Insights.TypeStep { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Insights.TypeStep {
    public func list(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts40.Zones.SecurityCenter.Insights.TypeValue.Request.ListQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts40.Zones.SecurityCenter.Insights.TypeValue.Request.ListQuery.Source]? = nil,
        severity: [CloudflareContracts40.Zones.SecurityCenter.Insights.TypeValue.Request.ListQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts40.Zones.SecurityCenter.Insights.TypeValue.Request.ListQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts40.Zones.SecurityCenter.Insights.TypeValue.Request.ListQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse {
        try await self.contract.zones.securityCenter.insights.typeValue.list(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SecurityCenter.Insights.TypeValue.Request.ListQuery(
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

extension Cloudflare.Path.Zone.SecurityCenter {
    public struct Partners: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter {
    public var partners: Cloudflare.Path.Zone.SecurityCenter.Partners { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecurityCenter {
    public struct Securitytxt: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter {
    public var securitytxt: Cloudflare.Path.Zone.SecurityCenter.Securitytxt { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Securitytxt {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Reply.Get {
        try await self.contract.zones.securityCenter.securitytxt.get(zoneId: self.zoneId)
    }

    public func replace(
        contact: [Coder::Coder.Text<IETF.RFC.`3986`.URI>],
        expires: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        acknowledgments: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        canonical: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        enabled: Bool? = nil,
        encryption: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        hiring: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        policy: [Coder::Coder.Text<IETF.RFC.`3986`.URI>]? = nil,
        preferredLanguages: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterExternalApiResponseSingleNoTerraform {
        try await self.contract.zones.securityCenter.securitytxt.replace(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SecurityCenter.Securitytxt.Request.Replace(
                contact: contact,
                expires: expires,
                acknowledgments: acknowledgments,
                canonical: canonical,
                enabled: enabled,
                encryption: encryption,
                hiring: hiring,
                policy: policy,
                preferredLanguages: preferredLanguages
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle { try await self.contract.zones.securityCenter.securitytxt.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.SecurityCenter {
    public struct Issue: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter {
    public func issue(_ issueId: String) -> Cloudflare.Path.Zone.SecurityCenter.Issue { .init(contract: contract, zoneId: zoneId, issueId: issueId) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Issue {
    public struct AuditLog: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Issue {
    public var auditLog: Cloudflare.Path.Zone.SecurityCenter.Issue.AuditLog { .init(contract: contract, zoneId: zoneId, issueId: issueId) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Issue.AuditLog {
    public func list(
        perPage: Int64? = nil,
        cursor: String? = nil,
        fieldChanged: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery.FieldChanged? = nil,
        changedBy: String? = nil,
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        before: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        order: CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery.Order? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterAuditLogResponse {
        try await self.contract.zones.securityCenter.insights.auditLog.list(
            zoneId: self.zoneId,
            issueId: self.issueId,
            CloudflareContracts40.Zones.SecurityCenter.Insights.AuditLog.Request.ListZoneIdIssueIdQuery(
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

extension Cloudflare.Path.Zone.SecurityCenter.Issue {
    public struct Classification: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Issue {
    public var classification: Cloudflare.Path.Zone.SecurityCenter.Issue.Classification { .init(contract: contract, zoneId: zoneId, issueId: issueId) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Issue.Classification {
    public func update(
        classification: CloudflareContracts40.Zones.SecurityCenter.Insights.Classification.Request.Update.Classification? = nil,
        rationale: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle {
        try await self.contract.zones.securityCenter.insights.classification.update(
            zoneId: self.zoneId,
            issueId: self.issueId,
            CloudflareContracts40.Zones.SecurityCenter.Insights.Classification.Request.Update(classification: classification, rationale: rationale)
        )
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Issue {
    public struct Dismiss: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let issueId: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Issue {
    public var dismiss: Cloudflare.Path.Zone.SecurityCenter.Issue.Dismiss { .init(contract: contract, zoneId: zoneId, issueId: issueId) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Issue.Dismiss {
    public func replace(dismiss: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterApiResponseSingle {
        try await self.contract.zones.securityCenter.insights.dismiss.replace(
            zoneId: self.zoneId,
            issueId: self.issueId,
            CloudflareContracts40.Zones.SecurityCenter.Insights.Dismiss.Request.Replace(dismiss: dismiss)
        )
    }
}

extension Cloudflare.Path.Zone.SecurityCenter {
    public struct Partner: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let partner: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter {
    public func partner(_ partner: String) -> Cloudflare.Path.Zone.SecurityCenter.Partner { .init(contract: contract, zoneId: zoneId, partner: partner) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Partner {
    public struct ShadowHosts: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let partner: String
    }
}

extension Cloudflare.Path.Zone.SecurityCenter.Partner {
    public var shadowHosts: Cloudflare.Path.Zone.SecurityCenter.Partner.ShadowHosts { .init(contract: contract, zoneId: zoneId, partner: partner) }
}

extension Cloudflare.Path.Zone.SecurityCenter.Partner.ShadowHosts {
    public func get(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterShadowHostsResponse {
        try await self.contract.zones.securityCenter.partners.shadowHosts.get(
            zoneId: self.zoneId,
            partner: self.partner,
            CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Request.GetQuery(cursor: cursor, perPage: perPage)
        ).body
    }

    public func getReply(
        cursor: String? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Reply.GetHeaders, Cloudflare.SecurityCenterShadowHostsResponse> {
        try await self.contract.zones.securityCenter.partners.shadowHosts.get(
            zoneId: self.zoneId,
            partner: self.partner,
            CloudflareContracts40.Zones.SecurityCenter.Partners.ShadowHosts.Request.GetQuery(cursor: cursor, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Zone {
    public struct SessionIdentifier: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var sessionIdentifier: Cloudflare.Path.Zone.SessionIdentifier { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.SessionIdentifier {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldSessionIdentifierResponse { try await self.contract.zones.sessionIdentifier.get(zoneId: self.zoneId).body }

    public func replace(
        fields: [Cloudflare.ApiShieldSessionIdentifierField],
        ifMatch: String? = nil,
        ifNoneMatch: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldSessionIdentifierResponse {
        try await self.contract.zones.sessionIdentifier.replace(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SessionIdentifier.Request.ReplaceHeaders(ifMatch: ifMatch, ifNoneMatch: ifNoneMatch),
            CloudflareContracts40.Zones.SessionIdentifier.Request.Replace(fields: fields)
        ).body
    }

    public func delete(ifMatch: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldSessionIdentifierResponse {
        try await self.contract.zones.sessionIdentifier.delete(zoneId: self.zoneId, CloudflareContracts40.Zones.SessionIdentifier.Request.DeleteHeaders(ifMatch: ifMatch)).body
    }

    public func getReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts40.Zones.SessionIdentifier.Reply.GetHeaders, Cloudflare.ApiShieldSessionIdentifierResponse> {
        try await self.contract.zones.sessionIdentifier.get(zoneId: self.zoneId)
    }

    public func replaceReply(
        fields: [Cloudflare.ApiShieldSessionIdentifierField],
        ifMatch: String? = nil,
        ifNoneMatch: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts40.Zones.SessionIdentifier.Reply.ReplaceHeaders, Cloudflare.ApiShieldSessionIdentifierResponse> {
        try await self.contract.zones.sessionIdentifier.replace(
            zoneId: self.zoneId,
            CloudflareContracts40.Zones.SessionIdentifier.Request.ReplaceHeaders(ifMatch: ifMatch, ifNoneMatch: ifNoneMatch),
            CloudflareContracts40.Zones.SessionIdentifier.Request.Replace(fields: fields)
        )
    }

    public func deleteReply(
        ifMatch: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts40.Zones.SessionIdentifier.Reply.DeleteHeaders, Cloudflare.ApiShieldSessionIdentifierResponse> {
        try await self.contract.zones.sessionIdentifier.delete(zoneId: self.zoneId, CloudflareContracts40.Zones.SessionIdentifier.Request.DeleteHeaders(ifMatch: ifMatch))
    }
}

extension Cloudflare.Path.Zone {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone {
    public var settings: Cloudflare.Path.Zone.Settings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.ZonesZoneSettingsResponseCollection { try await self.contract.zones.settings.list(zoneId: self.zoneId) }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(_ request: [CloudflareContracts41.Zones.Settings.Request.UpdateZoneIdRequestBody]) async throws(Cloudflare.Failure) -> Cloudflare.ZonesZoneSettingsResponseCollection {
        try await self.contract.zones.settings.update(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct Aegis: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var aegis: Cloudflare.Path.Zone.Settings.Aegis { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.Aegis {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Aegis.Reply.Get { try await self.contract.zones.settings.aegis.get(zoneId: self.zoneId) }

    public func update(value: Cloudflare.CacheSettingsAegisValue) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Aegis.Reply.Update {
        try await self.contract.zones.settings.aegis.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.Aegis.Request.Update(value: value))
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.Aegis.Reply.Delete { try await self.contract.zones.settings.aegis.delete(zoneId: self.zoneId) }
}

extension Cloudflare.Path.Zone.Settings {
    public struct AutoOriginTlsKex: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var autoOriginTlsKex: Cloudflare.Path.Zone.Settings.AutoOriginTlsKex { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.AutoOriginTlsKex {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CacheAutoOriginTlsKexResponse { try await self.contract.zones.settings.autoOriginTlsKex.get(zoneId: self.zoneId) }

    public func update(enabled: Bool) async throws(Cloudflare.Failure) -> Cloudflare.CacheAutoOriginTlsKexResponse {
        try await self.contract.zones.settings.autoOriginTlsKex.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.AutoOriginTlsKex.Request.Update(enabled: enabled))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct AutomaticPlatformOptimization: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var automaticPlatformOptimization: Cloudflare.Path.Zone.Settings.AutomaticPlatformOptimization { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.AutomaticPlatformOptimization {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Reply.Get {
        try await self.contract.zones.settings.automaticPlatformOptimization.get(zoneId: self.zoneId)
    }

    public func update(
        value: Cloudflare.SpeedAutomaticPlatformOptimizationPatchValue
    ) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Reply.Update {
        try await self.contract.zones.settings.automaticPlatformOptimization.update(
            zoneId: self.zoneId,
            CloudflareContracts41.Zones.Settings.AutomaticPlatformOptimization.Request.Update(value: value)
        )
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct BinaryAst: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var binaryAst: Cloudflare.Path.Zone.Settings.BinaryAst { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.BinaryAst {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.BinaryAst.Reply.Get { try await self.contract.zones.settings.binaryAst.get(zoneId: self.zoneId) }

    public func update(value: CloudflareContracts41.Zones.Settings.BinaryAst.Request.Update.Value) async throws(Cloudflare.Failure) -> CloudflareContracts41.Zones.Settings.BinaryAst.Reply.Update {
        try await self.contract.zones.settings.binaryAst.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.BinaryAst.Request.Update(value: value))
    }
}

extension Cloudflare.Path.Zone.Settings {
    public struct CsamScannerThirdParty: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.Settings {
    public var csamScannerThirdParty: Cloudflare.Path.Zone.Settings.CsamScannerThirdParty { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.Settings.CsamScannerThirdParty {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CsamConfigServiceCsamScannerSingleResponse {
        try await self.contract.zones.settings.csamScannerThirdParty.get(zoneId: self.zoneId)
    }

    public func update(
        id: String? = nil,
        value: Cloudflare.CsamConfigServiceCsamScannerThirdPartyUpdateValue? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CsamConfigServiceCsamScannerSingleResponse {
        try await self.contract.zones.settings.csamScannerThirdParty.update(zoneId: self.zoneId, CloudflareContracts41.Zones.Settings.CsamScannerThirdParty.Request.Update(id: id, value: value))
    }
}
