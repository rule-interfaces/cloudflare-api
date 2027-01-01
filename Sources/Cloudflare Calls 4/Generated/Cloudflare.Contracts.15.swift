public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_17
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_8
public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.D1.DatabaseStep.TimeTravel {
    public struct Restore: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let databaseId: String
    }
}

extension Cloudflare.Path.Account.D1.DatabaseStep.TimeTravel {
    public var restore: Cloudflare.Path.Account.D1.DatabaseStep.TimeTravel.Restore { .init(contract: contract, accountId: accountId, databaseId: databaseId) }
}

extension Cloudflare.Path.Account.D1.DatabaseStep.TimeTravel.Restore {
    public func create(
        bookmark: String? = nil,
        timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Reply.Create {
        try await self.contract.accounts.d1.database.timeTravel.restore.create(
            accountId: self.accountId,
            databaseId: self.databaseId,
            CloudflareContracts17.Accounts.D1.Database.TimeTravel.Restore.Request.CreateQuery(bookmark: bookmark, timestamp: timestamp)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct DataSecurity: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var dataSecurity: Cloudflare.Path.Account.DataSecurity { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity {
    public struct Posture: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity {
    public var posture: Cloudflare.Path.Account.DataSecurity.Posture { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct Actions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public var actions: Cloudflare.Path.Account.DataSecurity.Posture.Actions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Actions {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Actions {
    public var jobs: Cloudflare.Path.Account.DataSecurity.Posture.Actions.Jobs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Actions.Jobs {
    public func create(
        actionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        assetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        parameters: JSON? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostureCreateAssetRemediationJobsResponse {
        try await self.contract.accounts.dataSecurity.posture.actions.jobs.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Actions.Jobs.Request.Create(actionId: actionId, assetIds: assetIds, integrationId: integrationId, parameters: parameters)
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct AssetSchemas: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public var assetSchemas: Cloudflare.Path.Account.DataSecurity.Posture.AssetSchemas { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.AssetSchemas {
    public func list(
        vendor: CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.Request.ListQuery.Vendor? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostureAssetSchemaListResponse {
        try await self.contract.accounts.dataSecurity.posture.assetSchemas.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.Request.ListQuery(vendor: vendor)
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct Content: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public var content: Cloudflare.Path.Account.DataSecurity.Posture.Content { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Content {
    public func list(
        direction: CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.Direction? = nil,
        dlpProfileId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        order: CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.Order? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        vendor: CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery.Vendor? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedContentAssetList {
        try await self.contract.accounts.dataSecurity.posture.content.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Request.ListQuery(
                direction: direction,
                dlpProfileId: dlpProfileId,
                integrationId: integrationId,
                maxAfflictionDate: maxAfflictionDate,
                minAfflictionDate: minAfflictionDate,
                order: order,
                page: page,
                perPage: perPage,
                search: search,
                vendor: vendor
            )
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Content {
    public struct Export: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Content {
    public var export: Cloudflare.Path.Account.DataSecurity.Posture.Content.Export { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Content.Export {
    public func create(
        dlpProfileInformation: [Cloudflare.PostureDLPProfile],
        dlpProfileId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        integrationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        orders: [Cloudflare.PostureContentOrder]? = nil,
        search: String? = nil,
        vendors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export.Request.Create.Vendors]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostureExportJobResponse {
        try await self.contract.accounts.dataSecurity.posture.content.export.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Content.Export.Request.Create(
                dlpProfileInformation: dlpProfileInformation,
                dlpProfileId: dlpProfileId,
                integrationId: integrationId,
                maxAfflictionDate: maxAfflictionDate,
                minAfflictionDate: minAfflictionDate,
                orders: orders,
                search: search,
                vendors: vendors
            )
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct Exports: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public var exports: Cloudflare.Path.Account.DataSecurity.Posture.Exports { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Exports {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        status: CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.Request.ListQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedExportJobList {
        try await self.contract.accounts.dataSecurity.posture.exports.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Exports.Request.ListQuery(page: page, perPage: perPage, status: status)
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct FindingTypes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public var findingTypes: Cloudflare.Path.Account.DataSecurity.Posture.FindingTypes { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.FindingTypes {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        vendors: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Vendors>? = nil,
        types: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Types>? = nil,
        origins: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Origins>? = nil,
        severities: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Severities>? = nil,
        search: String? = nil,
        quarantined: Bool? = nil,
        minUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        order: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedFindingTypeList {
        try await self.contract.accounts.dataSecurity.posture.findingTypes.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.ListQuery(
                page: page,
                perPage: perPage,
                vendors: vendors,
                types: types,
                origins: origins,
                severities: severities,
                search: search,
                quarantined: quarantined,
                minUpdatedAt: minUpdatedAt,
                maxUpdatedAt: maxUpdatedAt,
                order: order,
                direction: direction
            )
        )
    }

    public func create(
        appliesToAllIntegrations: Bool,
        assetClass: String,
        assetVendor: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create.AssetVendor,
        description: String,
        expression: String,
        name: String,
        severity: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create.Severity,
        integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostureCustomFindingTypeSingleResponse {
        try await self.contract.accounts.dataSecurity.posture.findingTypes.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Create(
                appliesToAllIntegrations: appliesToAllIntegrations,
                assetClass: assetClass,
                assetVendor: assetVendor,
                description: description,
                expression: expression,
                name: name,
                severity: severity,
                integrationIds: integrationIds
            )
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.FindingTypes {
    public struct Validate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.FindingTypes {
    public var validate: Cloudflare.Path.Account.DataSecurity.Posture.FindingTypes.Validate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.FindingTypes.Validate {
    public func create(
        appliesToAllIntegrations: Bool,
        assetClass: String,
        assetVendor: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create.AssetVendor,
        description: String,
        expression: String,
        name: String,
        severity: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create.Severity,
        integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostureValidateFindingTypeResponse {
        try await self.contract.accounts.dataSecurity.posture.findingTypes.validate.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Validate.Request.Create(
                appliesToAllIntegrations: appliesToAllIntegrations,
                assetClass: assetClass,
                assetVendor: assetVendor,
                description: description,
                expression: expression,
                name: name,
                severity: severity,
                integrationIds: integrationIds
            )
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct Findings: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public var findings: Cloudflare.Path.Account.DataSecurity.Posture.Findings { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Findings {
    public func list(
        cursor: String? = nil,
        direction: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Direction? = nil,
        ignored: Bool? = nil,
        integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        observation: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Observation? = nil,
        order: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Order? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        product: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Product? = nil,
        search: String? = nil,
        severity: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Severity? = nil,
        type: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.TypeValue? = nil,
        vendor: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery.Vendor? = nil,
        findingTypeIds: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedFindingList {
        try await self.contract.accounts.dataSecurity.posture.findings.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.ListQuery(
                cursor: cursor,
                direction: direction,
                ignored: ignored,
                integrationId: integrationId,
                maxAfflictionDate: maxAfflictionDate,
                minAfflictionDate: minAfflictionDate,
                observation: observation,
                order: order,
                page: page,
                perPage: perPage,
                product: product,
                search: search,
                severity: severity,
                type: type,
                vendor: vendor,
                findingTypeIds: findingTypeIds
            )
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Findings {
    public struct Export: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Findings {
    public var export: Cloudflare.Path.Account.DataSecurity.Posture.Findings.Export { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Findings.Export {
    public func create(
        ignored: Bool? = nil,
        integrationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        orders: [Cloudflare.PostureFindingExportOrderFilterRequest]? = nil,
        product: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.Product? = nil,
        search: String? = nil,
        severities: [CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.Severities]? = nil,
        vendors: [CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create.Vendors]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostureExportJobResponse {
        try await self.contract.accounts.dataSecurity.posture.findings.export.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Export.Request.Create(
                ignored: ignored,
                integrationId: integrationId,
                maxAfflictionDate: maxAfflictionDate,
                minAfflictionDate: minAfflictionDate,
                orders: orders,
                product: product,
                search: search,
                severities: severities,
                vendors: vendors
            )
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Findings {
    public struct Ignore: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Findings {
    public var ignore: Cloudflare.Path.Account.DataSecurity.Posture.Findings.Ignore { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Findings.Ignore {
    public func create(checks: [String]) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingResponse {
        try await self.contract.accounts.dataSecurity.posture.findings.ignore.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Ignore.Request.Create(checks: checks)
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Findings {
    public struct Unignore: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Findings {
    public var unignore: Cloudflare.Path.Account.DataSecurity.Posture.Findings.Unignore { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Findings.Unignore {
    public func create(checks: [String]) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingResponse {
        try await self.contract.accounts.dataSecurity.posture.findings.unignore.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Unignore.Request.Create(checks: checks)
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct Policies: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public var policies: Cloudflare.Path.Account.DataSecurity.Posture.Policies { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Policies {
    public func list(cursor: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.List {
        try await self.contract.accounts.dataSecurity.posture.policies.list(accountId: self.accountId, CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Request.ListQuery(cursor: cursor))
    }

    public func create(
        actions: Cloudflare.PosturePolicyActionsInput,
        appliesToAllIntegrations: Bool,
        displayName: String,
        enabled: Bool,
        findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        description: String? = nil,
        integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Create {
        try await self.contract.accounts.dataSecurity.posture.policies.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Request.Create(
                actions: actions,
                appliesToAllIntegrations: appliesToAllIntegrations,
                displayName: displayName,
                enabled: enabled,
                findingTypeId: findingTypeId,
                description: description,
                integrationIds: integrationIds
            )
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct PolicyLogs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public var policyLogs: Cloudflare.Path.Account.DataSecurity.Posture.PolicyLogs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.PolicyLogs {
    public func list(
        since: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        until: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        integrationId: String? = nil,
        policyName: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Reply.List {
        try await self.contract.accounts.dataSecurity.posture.policyLogs.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.PolicyLogs.Request.ListQuery(
                since: since,
                until: until,
                integrationId: integrationId,
                policyName: policyName,
                page: page,
                perPage: perPage
            )
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct Remediations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public var remediations: Cloudflare.Path.Account.DataSecurity.Posture.Remediations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Remediations {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Remediations {
    public var jobs: Cloudflare.Path.Account.DataSecurity.Posture.Remediations.Jobs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Remediations.Jobs {
    public func list(
        cursor: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        minUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        maxUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        status: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.Status? = nil,
        triggeredByActor: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.TriggeredByActor>? = nil,
        integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        order: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedRemediationJobList {
        try await self.contract.accounts.dataSecurity.posture.remediations.jobs.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.ListQuery(
                cursor: cursor,
                page: page,
                perPage: perPage,
                search: search,
                minUpdatedAt: minUpdatedAt,
                maxUpdatedAt: maxUpdatedAt,
                status: status,
                triggeredByActor: triggeredByActor,
                integrationId: integrationId,
                order: order,
                direction: direction
            )
        )
    }

    public func create(
        findingInstanceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        remediationTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostureCreateRemediationJobResponse {
        try await self.contract.accounts.dataSecurity.posture.remediations.jobs.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Request.Create(findingInstanceIds: findingInstanceIds, remediationTypeId: remediationTypeId)
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Remediations.Jobs {
    public struct Export: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Remediations.Jobs {
    public var export: Cloudflare.Path.Account.DataSecurity.Posture.Remediations.Jobs.Export { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Remediations.Jobs.Export {
    public func create(
        integrationId: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        maxUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minUpdatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        orders: [Cloudflare.PostureRemediationJobsExportOrderFilterRequest]? = nil,
        search: String? = nil,
        status: [CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export.Request.Create.Status]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostureExportJobResponse {
        try await self.contract.accounts.dataSecurity.posture.remediations.jobs.export.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Remediations.Jobs.Export.Request.Create(
                integrationId: integrationId,
                maxUpdatedAt: maxUpdatedAt,
                minUpdatedAt: minUpdatedAt,
                orders: orders,
                search: search,
                status: status
            )
        )
    }
}
