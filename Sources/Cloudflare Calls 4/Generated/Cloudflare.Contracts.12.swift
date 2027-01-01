public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_16
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_12
public import Cloudflare_Types_14
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Coder
public import Domain
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9562

extension Cloudflare.Path.Account.Cni {
    public struct Slot: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let slot: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cni {
    public func slot(_ slot: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cni.Slot { .init(contract: contract, accountId: accountId, slot: slot) }
}

extension Cloudflare.Path.Account.Cni.Slot {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.NscSlotInfo { try await self.contract.accounts.cni.slots.get(accountId: self.accountId, slot: self.slot) }
}

extension Cloudflare.Path.Account {
    public struct Connectivity: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var connectivity: Cloudflare.Path.Account.Connectivity { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Connectivity {
    public struct Directory: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Connectivity {
    public var directory: Cloudflare.Path.Account.Connectivity.Directory { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Connectivity.Directory {
    public struct Services: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Connectivity.Directory {
    public var services: Cloudflare.Path.Account.Connectivity.Directory.Services { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Connectivity.Directory.Services {
    public func list(
        type: CloudflareContracts16.Accounts.Connectivity.Directory.Services.Request.ListQuery.TypeValue? = nil,
        page: Int32? = nil,
        perPage: Int32? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.List {
        try await self.contract.accounts.connectivity.directory.services.list(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.Connectivity.Directory.Services.Request.ListQuery(type: type, page: page, perPage: perPage)
        )
    }

    public func create(_ request: Cloudflare.InfraServiceConfig) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Create {
        try await self.contract.accounts.connectivity.directory.services.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Connectivity.Directory {
    public struct Service: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let serviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Connectivity.Directory {
    public func service(_ serviceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Connectivity.Directory.Service {
        .init(contract: contract, accountId: accountId, serviceId: serviceId)
    }
}

extension Cloudflare.Path.Account.Connectivity.Directory.Service {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Get {
        try await self.contract.accounts.connectivity.directory.services.get(accountId: self.accountId, serviceId: self.serviceId)
    }

    public func replace(_ request: Cloudflare.InfraServiceConfig) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Connectivity.Directory.Services.Reply.Replace {
        try await self.contract.accounts.connectivity.directory.services.replace(accountId: self.accountId, serviceId: self.serviceId, request)
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.connectivity.directory.services.delete(accountId: self.accountId, serviceId: self.serviceId) }
}

extension Cloudflare.Path.Account {
    public struct Containers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var containers: Cloudflare.Path.Account.Containers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Containers {
    public struct Applications: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Containers {
    public var applications: Cloudflare.Path.Account.Containers.Applications { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Containers.Applications {
    public func list(
        perPage: Int64? = nil,
        pageToken: String? = nil,
        name: String? = nil,
        image: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Reply.List {
        try await self.contract.accounts.containers.applications.list(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.Containers.Applications.Request.ListQuery(perPage: perPage, pageToken: pageToken, name: name, image: image)
        )
    }

    public func create(_ request: Cloudflare.CcContainersCreateApplicationRequest) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Reply.Create {
        try await self.contract.accounts.containers.applications.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.Containers {
    public struct ImagePreparations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Containers {
    public var imagePreparations: Cloudflare.Path.Account.Containers.ImagePreparations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Containers.ImagePreparations {
    public func create(image: String) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.ImagePreparations.Reply.Create {
        try await self.contract.accounts.containers.imagePreparations.create(accountId: self.accountId, CloudflareContracts16.Accounts.Containers.ImagePreparations.Request.Create(image: image)).body
    }

    public func createReply(image: String) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts16.Accounts.Containers.ImagePreparations.Reply.Create> {
        try await self.contract.accounts.containers.imagePreparations.create(accountId: self.accountId, CloudflareContracts16.Accounts.Containers.ImagePreparations.Request.Create(image: image))
    }
}

extension Cloudflare.Path.Account.Containers {
    public struct Registries: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Containers {
    public var registries: Cloudflare.Path.Account.Containers.Registries { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Containers.Registries {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Registries.Reply.List {
        try await self.contract.accounts.containers.registries.list(accountId: self.accountId)
    }

    public func create(
        auth: Cloudflare.CcContainersImageRegistryAuth,
        domain: String,
        kind: CloudflareContracts16.Accounts.Containers.Registries.Request.Create.Kind,
        isPublic: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Registries.Reply.Create {
        try await self.contract.accounts.containers.registries.create(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.Containers.Registries.Request.Create(auth: auth, domain: domain, kind: kind, isPublic: isPublic)
        )
    }
}

extension Cloudflare.Path.Account.Containers {
    public struct Snapshots: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Containers {
    public var snapshots: Cloudflare.Path.Account.Containers.Snapshots { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Containers.Snapshots {
    public func list(
        applicationId: String? = nil,
        perPage: Int64? = nil,
        pageToken: String? = nil,
        jurisdiction: CloudflareContracts16.Accounts.Containers.Snapshots.Request.ListQuery.Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Snapshots.Reply.List {
        try await self.contract.accounts.containers.snapshots.list(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.Containers.Snapshots.Request.ListQuery(applicationId: applicationId, perPage: perPage, pageToken: pageToken, jurisdiction: jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account.Containers {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Containers {
    public var usage: Cloudflare.Path.Account.Containers.Usage { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Containers.Usage {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Usage.Reply.Get {
        try await self.contract.accounts.containers.usage.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Containers {
    public struct Application: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let applicationId: String
    }
}

extension Cloudflare.Path.Account.Containers {
    public func application(_ applicationId: String) -> Cloudflare.Path.Account.Containers.Application { .init(contract: contract, accountId: accountId, applicationId: applicationId) }
}

extension Cloudflare.Path.Account.Containers.Application {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Reply.Get {
        try await self.contract.accounts.containers.applications.get(accountId: self.accountId, applicationId: self.applicationId)
    }

    public func update(
        configuration: Cloudflare.CcContainersModifyApplicationConfiguration? = nil,
        constraints: Cloudflare.CcApplicationConstraints? = nil,
        maxInstances: Int64? = nil,
        observability: Cloudflare.CcApplicationObservability? = nil,
        rolloutActiveGracePeriod: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Reply.Update {
        try await self.contract.accounts.containers.applications.update(
            accountId: self.accountId,
            applicationId: self.applicationId,
            CloudflareContracts16.Accounts.Containers.Applications.Request.Update(
                configuration: configuration,
                constraints: constraints,
                maxInstances: maxInstances,
                observability: observability,
                rolloutActiveGracePeriod: rolloutActiveGracePeriod
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Reply.Delete {
        try await self.contract.accounts.containers.applications.delete(accountId: self.accountId, applicationId: self.applicationId)
    }

    public func rollouts(
        description: String,
        strategy: CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts.Strategy,
        targetConfiguration: Cloudflare.CcModifyUserDeploymentConfiguration,
        kind: CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts.Kind? = nil,
        percentage: Int64? = nil,
        stepPercentage: Int64? = nil,
        steps: [Cloudflare.CcRolloutStepRequest]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Reply.Rollouts {
        try await self.contract.accounts.containers.applications.rollouts(
            accountId: self.accountId,
            applicationId: self.applicationId,
            CloudflareContracts16.Accounts.Containers.Applications.Request.Rollouts(
                description: description,
                strategy: strategy,
                targetConfiguration: targetConfiguration,
                kind: kind,
                percentage: percentage,
                stepPercentage: stepPercentage,
                steps: steps
            )
        )
    }
}

extension Cloudflare.Path.Account.Containers.Application {
    public struct Instances: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let applicationId: String
    }
}

extension Cloudflare.Path.Account.Containers.Application {
    public var instances: Cloudflare.Path.Account.Containers.Application.Instances { .init(contract: contract, accountId: accountId, applicationId: applicationId) }
}

extension Cloudflare.Path.Account.Containers.Application.Instances {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        perPage: Int64? = nil,
        pageToken: String? = nil,
        state: CloudflareContracts16.Accounts.Containers.Applications.Instances.Request.GetAccountIdApplicationIdQuery.State? = nil,
        namePrefix: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Instances.Reply.GetAccountIdApplicationIdQuery {
        try await self.contract.accounts.containers.applications.instances.get(
            accountId: self.accountId,
            applicationId: self.applicationId,
            CloudflareContracts16.Accounts.Containers.Applications.Instances.Request.GetAccountIdApplicationIdQuery(perPage: perPage, pageToken: pageToken, state: state, namePrefix: namePrefix)
        )
    }
}

extension Cloudflare.Path.Account.Containers.Application {
    public struct InstancesV2: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let applicationId: String
    }
}

extension Cloudflare.Path.Account.Containers.Application {
    public var instancesV2: Cloudflare.Path.Account.Containers.Application.InstancesV2 { .init(contract: contract, accountId: accountId, applicationId: applicationId) }
}

extension Cloudflare.Path.Account.Containers.Application.InstancesV2 {
    public func list(
        perPage: Int64? = nil,
        pageToken: String? = nil,
        state: CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Request.ListQuery.State? = nil,
        namePrefix: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Reply.List {
        try await self.contract.accounts.containers.applications.instancesV2.list(
            accountId: self.accountId,
            applicationId: self.applicationId,
            CloudflareContracts16.Accounts.Containers.Applications.InstancesV2.Request.ListQuery(perPage: perPage, pageToken: pageToken, state: state, namePrefix: namePrefix)
        )
    }
}

extension Cloudflare.Path.Account.Containers.Application {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let applicationId: String
    }
}

extension Cloudflare.Path.Account.Containers.Application {
    public var versions: Cloudflare.Path.Account.Containers.Application.Versions { .init(contract: contract, accountId: accountId, applicationId: applicationId) }
}

extension Cloudflare.Path.Account.Containers.Application.Versions {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Versions.Reply.List {
        try await self.contract.accounts.containers.applications.versions.list(accountId: self.accountId, applicationId: self.applicationId)
    }
}

extension Cloudflare.Path.Account.Containers.Application {
    public struct Instance: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let applicationId: String
        package let instanceId: String
    }
}

extension Cloudflare.Path.Account.Containers.Application {
    public func instance(_ instanceId: String) -> Cloudflare.Path.Account.Containers.Application.Instance {
        .init(contract: contract, accountId: accountId, applicationId: applicationId, instanceId: instanceId)
    }
}

extension Cloudflare.Path.Account.Containers.Application.Instance {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Applications.Instances.Reply.GetAccountIdApplicationIdInstanceId {
        try await self.contract.accounts.containers.applications.instances.get(accountId: self.accountId, applicationId: self.applicationId, instanceId: self.instanceId)
    }
}

extension Cloudflare.Path.Account.Containers {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domain: String
    }
}

extension Cloudflare.Path.Account.Containers {
    public func domain(_ domain: String) -> Cloudflare.Path.Account.Containers.Domain { .init(contract: contract, accountId: accountId, domain: domain) }
}

extension Cloudflare.Path.Account.Containers.Domain {
    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Registries.Reply.Delete {
        try await self.contract.accounts.containers.registries.delete(accountId: self.accountId, domain: self.domain)
    }

    public func credentials(
        expirationMinutes: Int64? = nil,
        permissions: [CloudflareContracts16.Accounts.Containers.Registries.Request.Credentials.Permissions]? = nil,
        service: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Registries.Reply.Credentials {
        try await self.contract.accounts.containers.registries.credentials(
            accountId: self.accountId,
            domain: self.domain,
            CloudflareContracts16.Accounts.Containers.Registries.Request.Credentials(expirationMinutes: expirationMinutes, permissions: permissions, service: service)
        )
    }
}

extension Cloudflare.Path.Account.Containers {
    public struct Snapshot: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let snapshotId: String
    }
}

extension Cloudflare.Path.Account.Containers {
    public func snapshot(_ snapshotId: String) -> Cloudflare.Path.Account.Containers.Snapshot { .init(contract: contract, accountId: accountId, snapshotId: snapshotId) }
}

extension Cloudflare.Path.Account.Containers.Snapshot {
    public func get(
        jurisdiction: CloudflareContracts16.Accounts.Containers.Snapshots.Request.GetQuery.Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Snapshots.Reply.Get {
        try await self.contract.accounts.containers.snapshots.get(
            accountId: self.accountId,
            snapshotId: self.snapshotId,
            CloudflareContracts16.Accounts.Containers.Snapshots.Request.GetQuery(jurisdiction: jurisdiction)
        )
    }

    public func delete(
        jurisdiction: CloudflareContracts16.Accounts.Containers.Snapshots.Request.DeleteQuery.Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts16.Accounts.Containers.Snapshots.Reply.DeleteReply {
        try await self.contract.accounts.containers.snapshots.delete(
            accountId: self.accountId,
            snapshotId: self.snapshotId,
            CloudflareContracts16.Accounts.Containers.Snapshots.Request.DeleteQuery(jurisdiction: jurisdiction)
        ).body
    }

    public func deleteReply(
        jurisdiction: CloudflareContracts16.Accounts.Containers.Snapshots.Request.DeleteQuery.Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, CloudflareContracts16.Accounts.Containers.Snapshots.Reply.DeleteReply> {
        try await self.contract.accounts.containers.snapshots.delete(
            accountId: self.accountId,
            snapshotId: self.snapshotId,
            CloudflareContracts16.Accounts.Containers.Snapshots.Request.DeleteQuery(jurisdiction: jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account {
    public struct CustomCsrs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var customCsrs: Cloudflare.Path.Account.CustomCsrs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CustomCsrs {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseCollection2 {
        try await self.contract.accounts.customCsrs.list(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.CustomCsrs.Request.ListQuery(page: page, perPage: perPage, order: order, direction: direction)
        )
    }

    public func create(
        commonName: String,
        country: String,
        locality: String,
        organization: String,
        sans: [String],
        state: String,
        description: String? = nil,
        keyType: CloudflareContracts16.Accounts.CustomCsrs.Request.Create.KeyType? = nil,
        name: String? = nil,
        organizationalUnit: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCustomCsrResponseSingle2 {
        try await self.contract.accounts.customCsrs.create(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.CustomCsrs.Request.Create(
                commonName: commonName,
                country: country,
                locality: locality,
                organization: organization,
                sans: sans,
                state: state,
                description: description,
                keyType: keyType,
                name: name,
                organizationalUnit: organizationalUnit
            )
        )
    }
}

extension Cloudflare.Path.Account {
    public struct CustomNs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var customNs: Cloudflare.Path.Account.CustomNs { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CustomNs {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversAcnsResponseCollection { try await self.contract.accounts.customNs.list(accountId: self.accountId) }

    public func create(nsName: Coder::Coder.Text<Domain::Domain>, nsSet: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.DnsCustomNameserversAcnsResponseSingle {
        try await self.contract.accounts.customNs.create(accountId: self.accountId, CloudflareContracts16.Accounts.CustomNs.Request.Create(nsName: nsName, nsSet: nsSet))
    }
}

extension Cloudflare.Path.Account {
    public struct CustomPages: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var customPages: Cloudflare.Path.Account.CustomPages { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CustomPages {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomPageResultList { try await self.contract.accounts.customPages.list(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.CustomPages {
    public struct Assets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CustomPages {
    public var assets: Cloudflare.Path.Account.CustomPages.Assets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CustomPages.Assets {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResultList {
        try await self.contract.accounts.customPages.assets.list(accountId: self.accountId, CloudflareContracts16.Accounts.CustomPages.Assets.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(description: String, name: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult {
        try await self.contract.accounts.customPages.assets.create(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.CustomPages.Assets.Request.Create(description: description, name: name, url: url)
        )
    }
}
