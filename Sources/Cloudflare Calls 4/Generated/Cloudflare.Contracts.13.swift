public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
import Cloudflare_Contracts_16
public import Cloudflare_Contracts_17
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import IETF_RFC_9562

extension Cloudflare.Path.Account.CustomPages {
    public struct PreviewTokens: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.CustomPages {
    public var previewTokens: Cloudflare.Path.Account.CustomPages.PreviewTokens { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.CustomPages.PreviewTokens {
    public func create(act: String, target: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesPreviewTokenResult {
        try await self.contract.accounts.customPages.previewTokens.create(
            accountId: self.accountId,
            CloudflareContracts16.Accounts.CustomPages.PreviewTokens.Request.Create(act: act, target: target, url: url)
        )
    }
}

extension Cloudflare.Path.Account.CustomPages {
    public struct Asset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let assetName: String
    }
}

extension Cloudflare.Path.Account.CustomPages {
    public func asset(_ assetName: String) -> Cloudflare.Path.Account.CustomPages.Asset { .init(contract: contract, accountId: accountId, assetName: assetName) }
}

extension Cloudflare.Path.Account.CustomPages.Asset {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult {
        try await self.contract.accounts.customPages.assets.get(accountId: self.accountId, assetName: self.assetName)
    }

    public func replace(description: String, url: Coder::Coder.Text<IETF.RFC.`3986`.URI>) async throws(Cloudflare.Failure) -> Cloudflare.CustomPagesCustomAssetResult {
        try await self.contract.accounts.customPages.assets.replace(
            accountId: self.accountId,
            assetName: self.assetName,
            CloudflareContracts16.Accounts.CustomPages.Assets.Request.Replace(description: description, url: url)
        )
    }

    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.customPages.assets.delete(accountId: self.accountId, assetName: self.assetName) }
}

extension Cloudflare.Path.Account {
    public struct Cws: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var cws: Cloudflare.Path.Account.Cws { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cws {
    public struct BasicAuthCredentials: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cws {
    public var basicAuthCredentials: Cloudflare.Path.Account.Cws.BasicAuthCredentials { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cws.BasicAuthCredentials {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery.Direction? = nil,
        username: String? = nil,
        deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseBasicAuthCredential {
        try await self.contract.accounts.cws.basicAuthCredentials.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.ListQuery(
                cursor: cursor,
                perPage: perPage,
                order: order,
                direction: direction,
                username: username,
                deploymentId: deploymentId
            )
        )
    }

    public func create(username: String) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseBasicAuthCredential {
        try await self.contract.accounts.cws.basicAuthCredentials.create(accountId: self.accountId, CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Request.Create(username: username))
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct Deployments: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cws {
    public var deployments: Cloudflare.Path.Account.Cws.Deployments { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cws.Deployments {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery.Direction? = nil,
        name: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseDeployment {
        try await self.contract.accounts.cws.deployments.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.Deployments.Request.ListQuery(cursor: cursor, perPage: perPage, order: order, direction: direction, name: name)
        )
    }

    public func create(
        defaultMode: CloudflareContracts17.Accounts.Cws.Deployments.Request.Create.DefaultMode,
        name: String,
        basicAuthCredentialIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        description: String? = nil,
        domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        onErrorAction: CloudflareContracts17.Accounts.Cws.Deployments.Request.Create.OnErrorAction? = nil,
        policySetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        regoRaiseError: Bool? = nil,
        tags: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeployment {
        try await self.contract.accounts.cws.deployments.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.Deployments.Request.Create(
                defaultMode: defaultMode,
                name: name,
                basicAuthCredentialIds: basicAuthCredentialIds,
                description: description,
                domainAclId: domainAclId,
                onErrorAction: onErrorAction,
                policySetIds: policySetIds,
                regoRaiseError: regoRaiseError,
                tags: tags
            )
        )
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct DomainAcls: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cws {
    public var domainAcls: Cloudflare.Path.Account.Cws.DomainAcls { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cws.DomainAcls {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery.Direction? = nil,
        name: String? = nil,
        deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseDomainACL {
        try await self.contract.accounts.cws.domainAcls.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.DomainAcls.Request.ListQuery(cursor: cursor, perPage: perPage, order: order, direction: direction, name: name, deploymentId: deploymentId)
        )
    }

    public func create(
        defaultAction: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Create.DefaultAction,
        name: String,
        entries: [Cloudflare.CwsDomainACLEntry]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDomainACL {
        try await self.contract.accounts.cws.domainAcls.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Create(defaultAction: defaultAction, name: name, entries: entries)
        )
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct Policies: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cws {
    public var policies: Cloudflare.Path.Account.Cws.Policies { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cws.Policies {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery.Direction? = nil,
        name: String? = nil,
        policySetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        packagePath: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponsePolicy {
        try await self.contract.accounts.cws.policies.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.Policies.Request.ListQuery(
                cursor: cursor,
                perPage: perPage,
                order: order,
                direction: direction,
                name: name,
                policySetId: policySetId,
                packagePath: packagePath
            )
        )
    }

    public func create(
        entrypoint: String,
        filter: String,
        name: String,
        regoSource: String,
        description: String? = nil,
        tags: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponsePolicy {
        try await self.contract.accounts.cws.policies.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.Policies.Request.Create(entrypoint: entrypoint, filter: filter, name: name, regoSource: regoSource, description: description, tags: tags)
        )
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct PolicySets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cws {
    public var policySets: Cloudflare.Path.Account.Cws.PolicySets { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cws.PolicySets {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery.Direction? = nil,
        name: String? = nil,
        deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponsePolicySet {
        try await self.contract.accounts.cws.policySets.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.PolicySets.Request.ListQuery(cursor: cursor, perPage: perPage, order: order, direction: direction, name: name, deploymentId: deploymentId)
        )
    }

    public func create(
        name: String,
        description: String? = nil,
        excludeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        includeWorkloadIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        policies: [Cloudflare.CwsPolicySetPolicyInput]? = nil,
        tags: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponsePolicySet {
        try await self.contract.accounts.cws.policySets.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.PolicySets.Request.Create(
                name: name,
                description: description,
                excludeWorkloadIds: excludeWorkloadIds,
                includeWorkloadIds: includeWorkloadIds,
                policies: policies,
                tags: tags
            )
        )
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct RegoMetadata: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cws {
    public var regoMetadata: Cloudflare.Path.Account.Cws.RegoMetadata { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cws.RegoMetadata {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery.Direction? = nil,
        name: String? = nil,
        importPath: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseRegoMetadata {
        try await self.contract.accounts.cws.regoMetadata.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.ListQuery(cursor: cursor, perPage: perPage, order: order, direction: direction, name: name, importPath: importPath)
        )
    }

    public func create(
        data: CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Create.Data,
        importPath: String,
        name: String
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseRegoMetadata {
        try await self.contract.accounts.cws.regoMetadata.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.RegoMetadata.Request.Create(data: data, importPath: importPath, name: name)
        )
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct RegoModules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cws {
    public var regoModules: Cloudflare.Path.Account.Cws.RegoModules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cws.RegoModules {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery.Direction? = nil,
        name: String? = nil,
        packagePath: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseRegoModule {
        try await self.contract.accounts.cws.regoModules.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.RegoModules.Request.ListQuery(cursor: cursor, perPage: perPage, order: order, direction: direction, name: name, packagePath: packagePath)
        )
    }

    public func create(name: String, regoSource: String) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseRegoModule {
        try await self.contract.accounts.cws.regoModules.create(accountId: self.accountId, CloudflareContracts17.Accounts.Cws.RegoModules.Request.Create(name: name, regoSource: regoSource))
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct TenantStructures: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cws {
    public var tenantStructures: Cloudflare.Path.Account.Cws.TenantStructures { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cws.TenantStructures {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery.Direction? = nil,
        name: String? = nil,
        importPath: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseTenantStructure {
        try await self.contract.accounts.cws.tenantStructures.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.TenantStructures.Request.ListQuery(cursor: cursor, perPage: perPage, order: order, direction: direction, name: name, importPath: importPath)
        )
    }

    public func create(
        application: CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Create.Application,
        name: String,
        importPath: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseTenantStructure {
        try await self.contract.accounts.cws.tenantStructures.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.TenantStructures.Request.Create(application: application, name: name, importPath: importPath)
        )
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct Workloads: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Cws {
    public var workloads: Cloudflare.Path.Account.Cws.Workloads { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Cws.Workloads {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery.Direction? = nil,
        name: String? = nil,
        policySetId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseWorkload {
        try await self.contract.accounts.cws.workloads.list(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.Workloads.Request.ListQuery(cursor: cursor, perPage: perPage, order: order, direction: direction, name: name, policySetId: policySetId)
        )
    }

    public func create(filter: String, name: String, description: String? = nil, tags: [String: String]? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseWorkload {
        try await self.contract.accounts.cws.workloads.create(
            accountId: self.accountId,
            CloudflareContracts17.Accounts.Cws.Workloads.Request.Create(filter: filter, name: name, description: description, tags: tags)
        )
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct Credential: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws {
    public func credential(_ credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cws.Credential {
        .init(contract: contract, accountId: accountId, credentialId: credentialId)
    }
}

extension Cloudflare.Path.Account.Cws.Credential {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseBasicAuthCredential {
        try await self.contract.accounts.cws.basicAuthCredentials.get(accountId: self.accountId, credentialId: self.credentialId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult {
        try await self.contract.accounts.cws.basicAuthCredentials.delete(accountId: self.accountId, credentialId: self.credentialId)
    }
}

extension Cloudflare.Path.Account.Cws.Credential {
    public struct Secrets: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws.Credential {
    public var secrets: Cloudflare.Path.Account.Cws.Credential.Secrets { .init(contract: contract, accountId: accountId, credentialId: credentialId) }
}

extension Cloudflare.Path.Account.Cws.Credential.Secrets {
    public func list(
        cursor: String? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsPageResponseBasicAuthSecretResponse {
        try await self.contract.accounts.cws.basicAuthCredentials.secrets.list(
            accountId: self.accountId,
            credentialId: self.credentialId,
            CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.ListQuery(cursor: cursor, perPage: perPage, direction: direction)
        )
    }

    public func create(password: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseBasicAuthSecretResponse {
        try await self.contract.accounts.cws.basicAuthCredentials.secrets.create(
            accountId: self.accountId,
            credentialId: self.credentialId,
            CloudflareContracts17.Accounts.Cws.BasicAuthCredentials.Secrets.Request.Create(password: password, expiresAt: expiresAt)
        )
    }
}

extension Cloudflare.Path.Account.Cws.Credential {
    public struct Secret: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let credentialId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let secretId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws.Credential {
    public func secret(_ secretId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cws.Credential.Secret {
        .init(contract: contract, accountId: accountId, credentialId: credentialId, secretId: secretId)
    }
}

extension Cloudflare.Path.Account.Cws.Credential.Secret {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseBasicAuthSecretResponse {
        try await self.contract.accounts.cws.basicAuthCredentials.secrets.get(accountId: self.accountId, credentialId: self.credentialId, secretId: self.secretId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult {
        try await self.contract.accounts.cws.basicAuthCredentials.secrets.delete(accountId: self.accountId, credentialId: self.credentialId, secretId: self.secretId)
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct Deployment: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws {
    public func deployment(_ deploymentId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cws.Deployment {
        .init(contract: contract, accountId: accountId, deploymentId: deploymentId)
    }
}

extension Cloudflare.Path.Account.Cws.Deployment {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeployment {
        try await self.contract.accounts.cws.deployments.get(accountId: self.accountId, deploymentId: self.deploymentId)
    }

    public func replace(
        defaultMode: CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace.DefaultMode,
        name: String,
        basicAuthCredentialIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        description: String? = nil,
        domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        onErrorAction: CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace.OnErrorAction? = nil,
        policySetIds: [Coder::Coder.Text<IETF.RFC.`9562`.UUID>]? = nil,
        regoRaiseError: Bool? = nil,
        tags: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeployment {
        try await self.contract.accounts.cws.deployments.replace(
            accountId: self.accountId,
            deploymentId: self.deploymentId,
            CloudflareContracts17.Accounts.Cws.Deployments.Request.Replace(
                defaultMode: defaultMode,
                name: name,
                basicAuthCredentialIds: basicAuthCredentialIds,
                description: description,
                domainAclId: domainAclId,
                onErrorAction: onErrorAction,
                policySetIds: policySetIds,
                regoRaiseError: regoRaiseError,
                tags: tags
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult {
        try await self.contract.accounts.cws.deployments.delete(accountId: self.accountId, deploymentId: self.deploymentId)
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct DomainAcl: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws {
    public func domainAcl(_ domainAclId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cws.DomainAcl {
        .init(contract: contract, accountId: accountId, domainAclId: domainAclId)
    }
}

extension Cloudflare.Path.Account.Cws.DomainAcl {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDomainACL {
        try await self.contract.accounts.cws.domainAcls.get(accountId: self.accountId, domainAclId: self.domainAclId)
    }

    public func replace(
        defaultAction: CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Replace.DefaultAction,
        name: String,
        entries: [Cloudflare.CwsDomainACLEntry]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDomainACL {
        try await self.contract.accounts.cws.domainAcls.replace(
            accountId: self.accountId,
            domainAclId: self.domainAclId,
            CloudflareContracts17.Accounts.Cws.DomainAcls.Request.Replace(defaultAction: defaultAction, name: name, entries: entries)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult {
        try await self.contract.accounts.cws.domainAcls.delete(accountId: self.accountId, domainAclId: self.domainAclId)
    }
}

extension Cloudflare.Path.Account.Cws {
    public struct Policy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Cws {
    public func policy(_ policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Cws.Policy { .init(contract: contract, accountId: accountId, policyId: policyId) }
}

extension Cloudflare.Path.Account.Cws.Policy {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponsePolicy { try await self.contract.accounts.cws.policies.get(accountId: self.accountId, policyId: self.policyId) }

    public func replace(
        entrypoint: String,
        filter: String,
        name: String,
        regoSource: String,
        description: String? = nil,
        tags: [String: String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.CwsResponsePolicy {
        try await self.contract.accounts.cws.policies.replace(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts17.Accounts.Cws.Policies.Request.Replace(entrypoint: entrypoint, filter: filter, name: name, regoSource: regoSource, description: description, tags: tags)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.CwsResponseDeletedResult {
        try await self.contract.accounts.cws.policies.delete(accountId: self.accountId, policyId: self.policyId)
    }
}
