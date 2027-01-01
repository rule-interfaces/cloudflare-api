public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_17
public import Cloudflare_Contracts_18
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_8
public import Coder
import Form_IETF_RFC_3339
import Form_IETF_RFC_4122
import Form_IETF_RFC_4648
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_4648
public import IETF_RFC_9562

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct Webhooks: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public var webhooks: Cloudflare.Path.Account.DataSecurity.Posture.Webhooks { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Webhooks {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.PostureWebhookListResponse { try await self.contract.accounts.dataSecurity.posture.webhooks.list(accountId: self.accountId) }

    public func create(
        authenticationType: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create.AuthenticationType,
        destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        label: String,
        headers: [Cloudflare.PostureWebhookHeaderInput]? = nil,
        signingSecret: String? = nil,
        status: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Create {
        try await self.contract.accounts.dataSecurity.posture.webhooks.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Create(
                authenticationType: authenticationType,
                destinationUrl: destinationUrl,
                label: label,
                headers: headers,
                signingSecret: signingSecret,
                status: status
            )
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Webhooks {
    public struct Evaluate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Webhooks {
    public var evaluate: Cloudflare.Path.Account.DataSecurity.Posture.Webhooks.Evaluate { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Webhooks.Evaluate {
    public func create(
        authenticationType: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Request.Create.AuthenticationType,
        destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        headers: [Cloudflare.PostureWebhookHeaderInput]? = nil,
        signingSecret: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Reply.Create {
        try await self.contract.accounts.dataSecurity.posture.webhooks.evaluate.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Evaluate.Request.Create(
                authenticationType: authenticationType,
                destinationUrl: destinationUrl,
                headers: headers,
                signingSecret: signingSecret
            )
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Webhooks {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Webhooks {
    public var jobs: Cloudflare.Path.Account.DataSecurity.Posture.Webhooks.Jobs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Webhooks.Jobs {
    public func create(
        findingInstanceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>],
        webhookIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostureCreateWebhookJobsResponse {
        try await self.contract.accounts.dataSecurity.posture.webhooks.jobs.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Jobs.Request.Create(findingInstanceIds: findingInstanceIds, webhookIds: webhookIds)
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct AssetClass: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let assetClass: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public func assetClass(_ assetClass: String) -> Cloudflare.Path.Account.DataSecurity.Posture.AssetClass { .init(contract: contract, accountId: accountId, assetClass: assetClass) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.AssetClass {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostureAssetSchemaResponse {
        try await self.contract.accounts.dataSecurity.posture.assetSchemas.get(accountId: self.accountId, assetClass: self.assetClass)
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.AssetClass {
    public struct ActionTypes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let assetClass: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.AssetClass {
    public var actionTypes: Cloudflare.Path.Account.DataSecurity.Posture.AssetClass.ActionTypes { .init(contract: contract, accountId: accountId, assetClass: assetClass) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.AssetClass.ActionTypes {
    public func list(cursor: String? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.PostureAssetActionTypePaginatedListResponse {
        try await self.contract.accounts.dataSecurity.posture.assetSchemas.actionTypes.list(
            accountId: self.accountId,
            assetClass: self.assetClass,
            CloudflareContracts17.Accounts.DataSecurity.Posture.AssetSchemas.ActionTypes.Request.ListQuery(cursor: cursor, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct Export: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let id: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public func export(_ id: String) -> Cloudflare.Path.Account.DataSecurity.Posture.Export { .init(contract: contract, accountId: accountId, id: id) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Export {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostureExportJobResponse {
        try await self.contract.accounts.dataSecurity.posture.exports.get(accountId: self.accountId, id: self.id)
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct FindingType: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public func findingType(_ findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.DataSecurity.Posture.FindingType {
        .init(contract: contract, accountId: accountId, findingTypeId: findingTypeId)
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.FindingType {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingTypeResponse {
        try await self.contract.accounts.dataSecurity.posture.findingTypes.get(accountId: self.accountId, findingTypeId: self.findingTypeId)
    }

    public func replace(
        appliesToAllIntegrations: Bool,
        description: String? = nil,
        integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        name: String? = nil,
        severity: CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Replace.Severity? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostureCustomFindingTypeSingleResponse {
        try await self.contract.accounts.dataSecurity.posture.findingTypes.replace(
            accountId: self.accountId,
            findingTypeId: self.findingTypeId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.Request.Replace(
                appliesToAllIntegrations: appliesToAllIntegrations,
                description: description,
                integrationIds: integrationIds,
                name: name,
                severity: severity
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.dataSecurity.posture.findingTypes.delete(accountId: self.accountId, findingTypeId: self.findingTypeId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.FindingType {
    public struct RemediationTypes: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let findingTypeId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.FindingType {
    public var remediationTypes: Cloudflare.Path.Account.DataSecurity.Posture.FindingType.RemediationTypes { .init(contract: contract, accountId: accountId, findingTypeId: findingTypeId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.FindingType.RemediationTypes {
    public func list(
        integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        cursor: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedRemediationTypeList {
        try await self.contract.accounts.dataSecurity.posture.findingTypes.remediationTypes.list(
            accountId: self.accountId,
            findingTypeId: self.findingTypeId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.FindingTypes.RemediationTypes.Request.ListQuery(integrationId: integrationId, cursor: cursor, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct Finding: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let findingId: IETF.RFC.`4648`.Base64.Bytes
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public func finding(_ findingId: IETF.RFC.`4648`.Base64.Bytes) -> Cloudflare.Path.Account.DataSecurity.Posture.Finding { .init(contract: contract, accountId: accountId, findingId: findingId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingResponse {
        try await self.contract.accounts.dataSecurity.posture.findings.get(accountId: self.accountId, findingId: self.findingId)
    }

    public func resetFindingSeverity() async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingResponse {
        try await self.contract.accounts.dataSecurity.posture.findings.resetFindingSeverity(accountId: self.accountId, findingId: self.findingId)
    }

    public func tuneFindingSeverity(newSeverity: Int64) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingResponse {
        try await self.contract.accounts.dataSecurity.posture.findings.tuneFindingSeverity(
            accountId: self.accountId,
            findingId: self.findingId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Request.TuneFindingSeverity(newSeverity: newSeverity)
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding {
    public struct Instances: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let findingId: IETF.RFC.`4648`.Base64.Bytes
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding {
    public var instances: Cloudflare.Path.Account.DataSecurity.Posture.Finding.Instances { .init(contract: contract, accountId: accountId, findingId: findingId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding.Instances {
    public func list(
        archived: Bool? = nil,
        cursor: String? = nil,
        direction: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.Direction? = nil,
        maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        order: CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.Order? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        remediationStatuses: Cloudflare.Joined<CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery.RemediationStatuses>? = nil,
        findingInstanceIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        assetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PosturePaginatedFindingInstanceList {
        try await self.contract.accounts.dataSecurity.posture.findings.instances.list(
            accountId: self.accountId,
            findingId: self.findingId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Request.ListQuery(
                archived: archived,
                cursor: cursor,
                direction: direction,
                maxAfflictionDate: maxAfflictionDate,
                minAfflictionDate: minAfflictionDate,
                order: order,
                page: page,
                perPage: perPage,
                search: search,
                remediationStatuses: remediationStatuses,
                findingInstanceIds: findingInstanceIds,
                assetIds: assetIds
            )
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding.Instances {
    public struct Archive: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let findingId: IETF.RFC.`4648`.Base64.Bytes
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding.Instances {
    public var archive: Cloudflare.Path.Account.DataSecurity.Posture.Finding.Instances.Archive { .init(contract: contract, accountId: accountId, findingId: findingId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding.Instances.Archive {
    public func create(checkInstances: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingInstanceResponse {
        try await self.contract.accounts.dataSecurity.posture.findings.instances.archive.create(
            accountId: self.accountId,
            findingId: self.findingId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Archive.Request.Create(checkInstances: checkInstances)
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding.Instances {
    public struct Unarchive: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let findingId: IETF.RFC.`4648`.Base64.Bytes
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding.Instances {
    public var unarchive: Cloudflare.Path.Account.DataSecurity.Posture.Finding.Instances.Unarchive { .init(contract: contract, accountId: accountId, findingId: findingId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding.Instances.Unarchive {
    public func create(checkInstances: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]) async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingInstanceResponse {
        try await self.contract.accounts.dataSecurity.posture.findings.instances.unarchive.create(
            accountId: self.accountId,
            findingId: self.findingId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Unarchive.Request.Create(checkInstances: checkInstances)
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding {
    public struct Instance: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let findingId: IETF.RFC.`4648`.Base64.Bytes
        package let instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding {
    public func instance(_ instanceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.DataSecurity.Posture.Finding.Instance {
        .init(contract: contract, accountId: accountId, findingId: findingId, instanceId: instanceId)
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Finding.Instance {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostureFindingInstanceResponse {
        try await self.contract.accounts.dataSecurity.posture.findings.instances.get(accountId: self.accountId, findingId: self.findingId, instanceId: self.instanceId)
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct StorageNamespace: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let storageNamespaceId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public func storageNamespace(_ storageNamespaceId: String) -> Cloudflare.Path.Account.DataSecurity.Posture.StorageNamespace {
        .init(contract: contract, accountId: accountId, storageNamespaceId: storageNamespaceId)
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.StorageNamespace {
    public struct Instances: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let storageNamespaceId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.StorageNamespace {
    public var instances: Cloudflare.Path.Account.DataSecurity.Posture.StorageNamespace.Instances { .init(contract: contract, accountId: accountId, storageNamespaceId: storageNamespaceId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.StorageNamespace.Instances {
    public struct Export: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let storageNamespaceId: String
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.StorageNamespace.Instances {
    public var export: Cloudflare.Path.Account.DataSecurity.Posture.StorageNamespace.Instances.Export { .init(contract: contract, accountId: accountId, storageNamespaceId: storageNamespaceId) }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.StorageNamespace.Instances.Export {
    public func create(
        archived: Bool? = nil,
        maxAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        minAfflictionDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        orders: [Cloudflare.PostureFindingInstanceExportOrderFilterRequest]? = nil,
        search: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostureExportJobResponse {
        try await self.contract.accounts.dataSecurity.posture.findings.instances.export.create(
            accountId: self.accountId,
            storageNamespaceId: self.storageNamespaceId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Findings.Instances.Export.Request.Create(
                archived: archived,
                maxAfflictionDate: maxAfflictionDate,
                minAfflictionDate: minAfflictionDate,
                orders: orders,
                search: search
            )
        )
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public func policy(_ policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.DataSecurity.Posture.Policy {
        .init(contract: contract, accountId: accountId, policyId: policyId)
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Policy {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Get {
        try await self.contract.accounts.dataSecurity.posture.policies.get(accountId: self.accountId, policyId: self.policyId)
    }

    public func replace(
        actions: Cloudflare.PosturePolicyActionsInput,
        appliesToAllIntegrations: Bool,
        displayName: String,
        enabled: Bool,
        description: String? = nil,
        integrationIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Replace {
        try await self.contract.accounts.dataSecurity.posture.policies.replace(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Request.Replace(
                actions: actions,
                appliesToAllIntegrations: appliesToAllIntegrations,
                displayName: displayName,
                enabled: enabled,
                description: description,
                integrationIds: integrationIds
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Policies.Reply.Delete {
        try await self.contract.accounts.dataSecurity.posture.policies.delete(accountId: self.accountId, policyId: self.policyId)
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public struct Webhook: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture {
    public func webhook(_ webhookId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.DataSecurity.Posture.Webhook {
        .init(contract: contract, accountId: accountId, webhookId: webhookId)
    }
}

extension Cloudflare.Path.Account.DataSecurity.Posture.Webhook {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostureWebhookResponse {
        try await self.contract.accounts.dataSecurity.posture.webhooks.get(accountId: self.accountId, webhookId: self.webhookId)
    }

    public func replace(
        authenticationType: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace.AuthenticationType,
        destinationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        label: String,
        status: CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace.Status,
        headers: [Cloudflare.PostureWebhookHeaderInput]? = nil,
        signingSecret: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.Replace {
        try await self.contract.accounts.dataSecurity.posture.webhooks.replace(
            accountId: self.accountId,
            webhookId: self.webhookId,
            CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Request.Replace(
                authenticationType: authenticationType,
                destinationUrl: destinationUrl,
                label: label,
                status: status,
                headers: headers,
                signingSecret: signingSecret
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.PostureApiResponseCommon {
        try await self.contract.accounts.dataSecurity.posture.webhooks.delete(accountId: self.accountId, webhookId: self.webhookId)
    }

    public func evaluate() async throws(Cloudflare.Failure) -> CloudflareContracts17.Accounts.DataSecurity.Posture.Webhooks.Reply.EvaluateWebhookId {
        try await self.contract.accounts.dataSecurity.posture.webhooks.evaluateWebhookId(accountId: self.accountId, webhookId: self.webhookId)
    }
}

extension Cloudflare.Path.Account {
    public struct Devices: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var devices: Cloudflare.Path.Account.Devices { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.TeamsDevicesDevicesResponse { try await self.contract.accounts.devices.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Devices {
    public struct ClientVersions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Devices {
    public var clientVersions: Cloudflare.Path.Account.Devices.ClientVersions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Devices.ClientVersions {
    public func list(
        targetEnvironment: String,
        releaseTrack: CloudflareContracts18.Accounts.Devices.ClientVersions.Request.ListQuery.ReleaseTrack,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts18.Accounts.Devices.ClientVersions.Reply.List {
        try await self.contract.accounts.devices.clientVersions.list(
            accountId: self.accountId,
            CloudflareContracts18.Accounts.Devices.ClientVersions.Request.ListQuery(targetEnvironment: targetEnvironment, releaseTrack: releaseTrack, page: page, perPage: perPage)
        )
    }
}
