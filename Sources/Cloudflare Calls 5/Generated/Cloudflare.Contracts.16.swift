public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_21
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_12
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration.Lifecycle {
    public struct Abort: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let migrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration.Lifecycle {
    public var abort: Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration.Lifecycle.Abort { .init(contract: contract, accountId: accountId, migrationId: migrationId) }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration.Lifecycle.Abort {
    public func update() async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationSingleResponse {
        try await self.contract.accounts.images.v2.sourcingkit.migrations.lifecycle.abort.update(accountId: self.accountId, migrationId: self.migrationId)
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration.Lifecycle {
    public struct Start: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let migrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration.Lifecycle {
    public var start: Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration.Lifecycle.Start { .init(contract: contract, accountId: accountId, migrationId: migrationId) }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration.Lifecycle.Start {
    public func update() async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationSingleResponse {
        try await self.contract.accounts.images.v2.sourcingkit.migrations.lifecycle.start.update(accountId: self.accountId, migrationId: self.migrationId)
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let migrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration {
    public var logs: Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration.Logs { .init(contract: contract, accountId: accountId, migrationId: migrationId) }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration.Logs {
    public func get(offset: Int64? = nil, limit: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationLogListResponse {
        try await self.contract.accounts.images.v2.sourcingkit.migrations.logs.get(
            accountId: self.accountId,
            migrationId: self.migrationId,
            CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Logs.Request.GetQuery(offset: offset, limit: limit)
        )
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit {
    public struct Source: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit {
    public func source(_ sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Images.V2.Sourcingkit.Source {
        .init(contract: contract, accountId: accountId, sourceId: sourceId)
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Source {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitSourceSingleResponse {
        try await self.contract.accounts.images.v2.sourcingkit.sources.get(accountId: self.accountId, sourceId: self.sourceId)
    }

    public func update(name: String) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitSourceUpdateResponse {
        try await self.contract.accounts.images.v2.sourcingkit.sources.update(
            accountId: self.accountId,
            sourceId: self.sourceId,
            CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.Update(name: name)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ImagesDeletedResponse {
        try await self.contract.accounts.images.v2.sourcingkit.sources.delete(accountId: self.accountId, sourceId: self.sourceId)
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Source {
    public struct Connectivity: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Source {
    public var connectivity: Cloudflare.Path.Account.Images.V2.Sourcingkit.Source.Connectivity { .init(contract: contract, accountId: accountId, sourceId: sourceId) }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Source.Connectivity {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitConnectivityCheckResponse {
        try await self.contract.accounts.images.v2.sourcingkit.sources.connectivity.get(accountId: self.accountId, sourceId: self.sourceId)
    }
}

extension Cloudflare.Path.Account.Images {
    public struct Image: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let imageId: String
    }
}

extension Cloudflare.Path.Account.Images {
    public func image(_ imageId: String) -> Cloudflare.Path.Account.Images.Image { .init(contract: contract, accountId: accountId, imageId: imageId) }
}

extension Cloudflare.Path.Account.Images.Image {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageResponseSingle { try await self.contract.accounts.images.v1.get(accountId: self.accountId, imageId: self.imageId) }

    public func update(creator: String? = nil, metadata: JSON? = nil, requireSignedUrls: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageResponseSingle {
        try await self.contract.accounts.images.v1.update(
            accountId: self.accountId,
            imageId: self.imageId,
            CloudflareContracts21.Accounts.Images.V1.Request.Update(creator: creator, metadata: metadata, requireSignedUrls: requireSignedUrls)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ImagesDeletedResponse { try await self.contract.accounts.images.v1.delete(accountId: self.accountId, imageId: self.imageId) }
}

extension Cloudflare.Path.Account.Images.Image {
    public struct Blob: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let imageId: String
    }
}

extension Cloudflare.Path.Account.Images.Image {
    public var blob: Cloudflare.Path.Account.Images.Image.Blob { .init(contract: contract, accountId: accountId, imageId: imageId) }
}

extension Cloudflare.Path.Account.Images.Image.Blob {
    public func get() async throws(Cloudflare.Failure) -> [Byte] { try await self.contract.accounts.images.v1.blob.get(accountId: self.accountId, imageId: self.imageId) }
}

extension Cloudflare.Path.Account {
    public struct Infrastructure: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var infrastructure: Cloudflare.Path.Account.Infrastructure { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Infrastructure {
    public struct Targets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Infrastructure {
    public var targets: Cloudflare.Path.Account.Infrastructure.Targets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Infrastructure.Targets {
    public func list(
        hostname: String? = nil,
        hostnameContains: String? = nil,
        virtualNetworkId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ipV4: String? = nil,
        ipV6: String? = nil,
        createdBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        createdAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        ips: [String]? = nil,
        targetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        ipLike: String? = nil,
        ipv4Start: String? = nil,
        ipv4End: String? = nil,
        ipv6Start: String? = nil,
        ipv6End: String? = nil,
        tag: [String]? = nil,
        targetType: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.TargetType? = nil,
        hostnameSuffix: String? = nil,
        page: Int32? = nil,
        perPage: Int32? = nil,
        order: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.List {
        try await self.contract.accounts.infrastructure.targets.list(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Infrastructure.Targets.Request.ListQuery(
                hostname: hostname,
                hostnameContains: hostnameContains,
                virtualNetworkId: virtualNetworkId,
                ipV4: ipV4,
                ipV6: ipV6,
                createdBefore: createdBefore,
                createdAfter: createdAfter,
                modifiedBefore: modifiedBefore,
                modifiedAfter: modifiedAfter,
                ips: ips,
                targetIds: targetIds,
                ipLike: ipLike,
                ipv4Start: ipv4Start,
                ipv4End: ipv4End,
                ipv6Start: ipv6Start,
                ipv6End: ipv6End,
                tag: tag,
                targetType: targetType,
                hostnameSuffix: hostnameSuffix,
                page: page,
                perPage: perPage,
                order: order,
                direction: direction
            )
        )
    }

    public func create(
        hostname: String,
        ip: Cloudflare.InfraIPInfo? = nil,
        tags: [String: String]? = nil,
        targetType: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Create.TargetType? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Create {
        try await self.contract.accounts.infrastructure.targets.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Create(hostname: hostname, ip: ip, tags: tags, targetType: targetType)
        )
    }
}

extension Cloudflare.Path.Account.Infrastructure.Targets {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Infrastructure.Targets {
    public var batch: Cloudflare.Path.Account.Infrastructure.Targets.Batch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Infrastructure.Targets.Batch {
    public func replace(
        _ request: [CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Request.ReplaceBody]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Reply.Replace {
        try await self.contract.accounts.infrastructure.targets.batch.replace(accountId: self.accountId, request)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(targetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.infrastructure.targets.batch.delete(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Infrastructure.Targets.Batch.Request.Delete(targetIds: targetIds)
        )
    }
}

extension Cloudflare.Path.Account.Infrastructure.Targets {
    public struct BatchDelete: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Infrastructure.Targets {
    public var batchDelete: Cloudflare.Path.Account.Infrastructure.Targets.BatchDelete { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Infrastructure.Targets.BatchDelete {
    public func create(targetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.infrastructure.targets.batchDelete.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Infrastructure.Targets.BatchDelete.Request.Create(targetIds: targetIds)
        )
    }
}

extension Cloudflare.Path.Account.Infrastructure.Targets {
    public struct BatchTags: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Infrastructure.Targets {
    public var batchTags: Cloudflare.Path.Account.Infrastructure.Targets.BatchTags { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Infrastructure.Targets.BatchTags {
    public func create(items: [Cloudflare.InfraBatchReplaceTargetTagsItem]) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Reply.Create {
        try await self.contract.accounts.infrastructure.targets.batchTags.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Infrastructure.Targets.BatchTags.Request.Create(items: items)
        )
    }
}

extension Cloudflare.Path.Account.Infrastructure {
    public struct Target: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let targetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Infrastructure {
    public func target(_ targetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Infrastructure.Target { .init(contract: contract, accountId: accountId, targetId: targetId) }
}

extension Cloudflare.Path.Account.Infrastructure.Target {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Get {
        try await self.contract.accounts.infrastructure.targets.get(accountId: self.accountId, targetId: self.targetId)
    }

    public func replace(
        hostname: String,
        ip: Cloudflare.InfraIPInfo? = nil,
        tags: [String: String]? = nil,
        targetType: CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Replace.TargetType? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Infrastructure.Targets.Reply.Replace {
        try await self.contract.accounts.infrastructure.targets.replace(
            accountId: self.accountId,
            targetId: self.targetId,
            CloudflareContracts21.Accounts.Infrastructure.Targets.Request.Replace(hostname: hostname, ip: ip, tags: tags, targetType: targetType)
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.infrastructure.targets.delete(accountId: self.accountId, targetId: self.targetId) }
}

extension Cloudflare.Path.Account {
    public struct Intel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var intel: Cloudflare.Path.Account.Intel { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel {
    public struct Asn: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public var asn: Cloudflare.Path.Account.Intel.Asn { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel {
    public struct AttackSurfaceReport: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel {
    public var attackSurfaceReport: Cloudflare.Path.Account.Intel.AttackSurfaceReport { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport {
    public struct IssueTypes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport {
    public var issueTypes: Cloudflare.Path.Account.Intel.AttackSurfaceReport.IssueTypes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.IssueTypes {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.IssueTypes.Reply.List {
        try await self.contract.accounts.intel.attackSurfaceReport.issueTypes.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport {
    public struct Issues: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport {
    public var issues: Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.Source]? = nil,
        severity: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Reply.Get {
        try await self.contract.accounts.intel.attackSurfaceReport.issues.get(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Request.GetQuery(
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

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues {
    public struct Class: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues {
    public var `class`: Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues.Class { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues.Class {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.Source]? = nil,
        severity: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse {
        try await self.contract.accounts.intel.attackSurfaceReport.issues.`class`.list(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Class.Request.ListQuery(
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

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues {
    public struct Severity: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues {
    public var severity: Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues.Severity { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues.Severity {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Severity.Request.ListQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Severity.Request.ListQuery.Source]? = nil,
        severity: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Severity.Request.ListQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Severity.Request.ListQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Severity.Request.ListQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse {
        try await self.contract.accounts.intel.attackSurfaceReport.issues.severity.list(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.Severity.Request.ListQuery(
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

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues {
    public struct TypeStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues {
    public var type: Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues.TypeStep { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Intel.AttackSurfaceReport.Issues.TypeStep {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        dismissed: Bool? = nil,
        issueClass: [String]? = nil,
        issueType: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.TypeValue.Request.ListQuery.IssueType]? = nil,
        product: [String]? = nil,
        source: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.TypeValue.Request.ListQuery.Source]? = nil,
        severity: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.TypeValue.Request.ListQuery.Severity]? = nil,
        subject: [String]? = nil,
        issueClassNeq: [String]? = nil,
        issueTypeNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.TypeValue.Request.ListQuery.IssueTypeNeq]? = nil,
        productNeq: [String]? = nil,
        severityNeq: [CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.TypeValue.Request.ListQuery.SeverityNeq]? = nil,
        subjectNeq: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.SecurityCenterValueCountsResponse {
        try await self.contract.accounts.intel.attackSurfaceReport.issues.typeValue.list(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Intel.AttackSurfaceReport.Issues.TypeValue.Request.ListQuery(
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
