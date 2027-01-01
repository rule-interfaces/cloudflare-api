public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_15
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_6
public import Coder
public import IETF_RFC_9562

extension Cloudflare.Path.Account {
    public struct Builds: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var builds: Cloudflare.Path.Account.Builds { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Builds {
    public struct Account: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Builds {
    public var account: Cloudflare.Path.Account.Builds.Account { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Builds.Account {
    public struct Limits: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Builds.Account {
    public var limits: Cloudflare.Path.Account.Builds.Account.Limits { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Builds.Account.Limits {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Account.Limits.Reply.Get {
        try await self.contract.accounts.builds.account.limits.get(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account.Builds {
    public struct Builds: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Builds {
    public var builds: Cloudflare.Path.Account.Builds.Builds { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Builds.Builds {
    public func get(versionIds: String) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Builds.Reply.GetAccountIdQuery {
        try await self.contract.accounts.builds.builds.get(accountId: self.accountId, CloudflareContracts15.Accounts.Builds.Builds.Request.GetAccountIdQuery(versionIds: versionIds))
    }
}

extension Cloudflare.Path.Account.Builds.Builds {
    public struct Latest: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Builds.Builds {
    public var latest: Cloudflare.Path.Account.Builds.Builds.Latest { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Builds.Builds.Latest {
    public func get(externalScriptIds: String) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Builds.Latest.Reply.Get {
        try await self.contract.accounts.builds.builds.latest.get(accountId: self.accountId, CloudflareContracts15.Accounts.Builds.Builds.Latest.Request.GetQuery(externalScriptIds: externalScriptIds))
    }
}

extension Cloudflare.Path.Account.Builds {
    public struct Repos: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Builds {
    public var repos: Cloudflare.Path.Account.Builds.Repos { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Builds.Repos {
    public struct Connections: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Builds.Repos {
    public var connections: Cloudflare.Path.Account.Builds.Repos.Connections { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Builds.Repos.Connections {
    public func replace(
        providerAccountId: String,
        providerAccountName: String,
        providerType: CloudflareContracts15.Accounts.Builds.Repos.Connections.Request.Replace.ProviderType,
        repoId: String,
        repoName: String
    ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Repos.Connections.Reply.Replace {
        try await self.contract.accounts.builds.repos.connections.replace(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.Builds.Repos.Connections.Request.Replace(
                providerAccountId: providerAccountId,
                providerAccountName: providerAccountName,
                providerType: providerType,
                repoId: repoId,
                repoName: repoName
            )
        )
    }
}

extension Cloudflare.Path.Account.Builds.Repos {
    public struct RepoConnection: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let repoConnectionUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Builds.Repos {
    public func repoConnection(_ repoConnectionUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Builds.Repos.RepoConnection {
        .init(contract: contract, accountId: accountId, repoConnectionUuid: repoConnectionUuid)
    }
}

extension Cloudflare.Path.Account.Builds.Repos.RepoConnection {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.BuildsAPIResponse {
        try await self.contract.accounts.builds.repos.connections.delete(accountId: self.accountId, repoConnectionUuid: self.repoConnectionUuid)
    }
}

extension Cloudflare.Path.Account.Builds {
    public struct Tokens: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Builds {
    public var tokens: Cloudflare.Path.Account.Builds.Tokens { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Builds.Tokens {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Tokens.Reply.List {
        try await self.contract.accounts.builds.tokens.list(accountId: self.accountId, CloudflareContracts15.Accounts.Builds.Tokens.Request.ListQuery(page: page, perPage: perPage))
    }

    public func create(buildTokenName: String, buildTokenSecret: String, cloudflareTokenId: String) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Tokens.Reply.Create {
        try await self.contract.accounts.builds.tokens.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.Builds.Tokens.Request.Create(buildTokenName: buildTokenName, buildTokenSecret: buildTokenSecret, cloudflareTokenId: cloudflareTokenId)
        )
    }
}

extension Cloudflare.Path.Account.Builds {
    public struct Triggers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Builds {
    public var triggers: Cloudflare.Path.Account.Builds.Triggers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Builds.Triggers {
    public func create(
        branchExcludes: [String],
        branchIncludes: [String],
        buildCommand: String,
        buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        deployCommand: String,
        externalScriptId: String,
        pathExcludes: [String],
        pathIncludes: [String],
        repoConnectionUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        rootDirectory: String,
        triggerName: String,
        buildCachingEnabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Triggers.Reply.Create {
        try await self.contract.accounts.builds.triggers.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.Builds.Triggers.Request.Create(
                branchExcludes: branchExcludes,
                branchIncludes: branchIncludes,
                buildCommand: buildCommand,
                buildTokenUuid: buildTokenUuid,
                deployCommand: deployCommand,
                externalScriptId: externalScriptId,
                pathExcludes: pathExcludes,
                pathIncludes: pathIncludes,
                repoConnectionUuid: repoConnectionUuid,
                rootDirectory: rootDirectory,
                triggerName: triggerName,
                buildCachingEnabled: buildCachingEnabled
            )
        )
    }
}

extension Cloudflare.Path.Account.Builds {
    public struct Workers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Builds {
    public var workers: Cloudflare.Path.Account.Builds.Workers { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Builds.Workers {
    public func create(
        gitRepository: Cloudflare.BuildsCreateWorkerGitRepositoryInput,
        previewsBaseConfig: Cloudflare.BuildsCreateWorkerBuildSettingsInput,
        previewsEnabled: Bool,
        productionSettings: Cloudflare.BuildsCreateWorkerBuildSettingsInput,
        scriptTag: String
    ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Reply.Create {
        try await self.contract.accounts.builds.workers.create(
            accountId: self.accountId,
            CloudflareContracts15.Accounts.Builds.Workers.Request.Create(
                gitRepository: gitRepository,
                previewsBaseConfig: previewsBaseConfig,
                previewsEnabled: previewsEnabled,
                productionSettings: productionSettings,
                scriptTag: scriptTag
            )
        )
    }
}

extension Cloudflare.Path.Account.Builds {
    public struct Build: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Builds {
    public func build(_ buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Builds.Build { .init(contract: contract, accountId: accountId, buildUuid: buildUuid) }
}

extension Cloudflare.Path.Account.Builds.Build {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Builds.Reply.GetAccountIdBuildUuid {
        try await self.contract.accounts.builds.builds.get(accountId: self.accountId, buildUuid: self.buildUuid)
    }
}

extension Cloudflare.Path.Account.Builds.Build {
    public struct Cancel: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Builds.Build {
    public var cancel: Cloudflare.Path.Account.Builds.Build.Cancel { .init(contract: contract, accountId: accountId, buildUuid: buildUuid) }
}

extension Cloudflare.Path.Account.Builds.Build.Cancel {
    public func replace() async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Builds.Cancel.Reply.Replace {
        try await self.contract.accounts.builds.builds.cancel.replace(accountId: self.accountId, buildUuid: self.buildUuid)
    }
}

extension Cloudflare.Path.Account.Builds.Build {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let buildUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Builds.Build {
    public var logs: Cloudflare.Path.Account.Builds.Build.Logs { .init(contract: contract, accountId: accountId, buildUuid: buildUuid) }
}

extension Cloudflare.Path.Account.Builds.Build.Logs {
    public func get(cursor: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Builds.Logs.Reply.Get {
        try await self.contract.accounts.builds.builds.logs.get(
            accountId: self.accountId,
            buildUuid: self.buildUuid,
            CloudflareContracts15.Accounts.Builds.Builds.Logs.Request.GetQuery(cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Account.Builds {
    public struct Repo: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let providerType: String
        package let providerAccountId: String
        package let repoId: String
    }
}

extension Cloudflare.Path.Account.Builds {
    public func repo(_ providerType: String, _ providerAccountId: String, _ repoId: String) -> Cloudflare.Path.Account.Builds.Repo {
        .init(contract: contract, accountId: accountId, providerType: providerType, providerAccountId: providerAccountId, repoId: repoId)
    }
}

extension Cloudflare.Path.Account.Builds.Repo {
    public struct ConfigAutofill: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let providerType: String
        package let providerAccountId: String
        package let repoId: String
    }
}

extension Cloudflare.Path.Account.Builds.Repo {
    public var configAutofill: Cloudflare.Path.Account.Builds.Repo.ConfigAutofill {
        .init(contract: contract, accountId: accountId, providerType: providerType, providerAccountId: providerAccountId, repoId: repoId)
    }
}

extension Cloudflare.Path.Account.Builds.Repo.ConfigAutofill {
    public func get(branch: String, rootDirectory: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill.Reply.Get {
        try await self.contract.accounts.builds.repos.configAutofill.get(
            accountId: self.accountId,
            providerType: self.providerType,
            providerAccountId: self.providerAccountId,
            repoId: self.repoId,
            CloudflareContracts15.Accounts.Builds.Repos.ConfigAutofill.Request.GetQuery(branch: branch, rootDirectory: rootDirectory)
        )
    }
}

extension Cloudflare.Path.Account.Builds {
    public struct BuildToken: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Builds {
    public func buildToken(_ buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Builds.BuildToken {
        .init(contract: contract, accountId: accountId, buildTokenUuid: buildTokenUuid)
    }
}

extension Cloudflare.Path.Account.Builds.BuildToken {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.BuildsAPIResponse {
        try await self.contract.accounts.builds.tokens.delete(accountId: self.accountId, buildTokenUuid: self.buildTokenUuid)
    }
}

extension Cloudflare.Path.Account.Builds {
    public struct Trigger: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Builds {
    public func trigger(_ triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Builds.Trigger { .init(contract: contract, accountId: accountId, triggerUuid: triggerUuid) }
}

extension Cloudflare.Path.Account.Builds.Trigger {
    public func update(
        branchExcludes: [String]? = nil,
        branchIncludes: [String]? = nil,
        buildCachingEnabled: Bool? = nil,
        buildCommand: String? = nil,
        buildTokenUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        deployCommand: String? = nil,
        pathExcludes: [String]? = nil,
        pathIncludes: [String]? = nil,
        rootDirectory: String? = nil,
        triggerName: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Triggers.Reply.Update {
        try await self.contract.accounts.builds.triggers.update(
            accountId: self.accountId,
            triggerUuid: self.triggerUuid,
            CloudflareContracts15.Accounts.Builds.Triggers.Request.Update(
                branchExcludes: branchExcludes,
                branchIncludes: branchIncludes,
                buildCachingEnabled: buildCachingEnabled,
                buildCommand: buildCommand,
                buildTokenUuid: buildTokenUuid,
                deployCommand: deployCommand,
                pathExcludes: pathExcludes,
                pathIncludes: pathIncludes,
                rootDirectory: rootDirectory,
                triggerName: triggerName
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.BuildsAPIResponse {
        try await self.contract.accounts.builds.triggers.delete(accountId: self.accountId, triggerUuid: self.triggerUuid)
    }

    public func builds(
        branch: String? = nil,
        commitHash: String? = nil,
        seedRepo: Cloudflare.BuildsBuildSeedRepoInput? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Triggers.Reply.Builds {
        try await self.contract.accounts.builds.triggers.builds(
            accountId: self.accountId,
            triggerUuid: self.triggerUuid,
            CloudflareContracts15.Accounts.Builds.Triggers.Request.Builds(branch: branch, commitHash: commitHash, seedRepo: seedRepo)
        )
    }

    public func purgeBuildCache() async throws(Cloudflare.Failure) -> Cloudflare.BuildsAPIResponse {
        try await self.contract.accounts.builds.triggers.purgeBuildCache(accountId: self.accountId, triggerUuid: self.triggerUuid)
    }
}

extension Cloudflare.Path.Account.Builds.Trigger {
    public struct EnvironmentVariables: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Builds.Trigger {
    public var environmentVariables: Cloudflare.Path.Account.Builds.Trigger.EnvironmentVariables { .init(contract: contract, accountId: accountId, triggerUuid: triggerUuid) }
}

extension Cloudflare.Path.Account.Builds.Trigger.EnvironmentVariables {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Get {
        try await self.contract.accounts.builds.triggers.environmentVariables.get(accountId: self.accountId, triggerUuid: self.triggerUuid)
    }

    public func update(
        _ request: [String: CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Request.UpdateBody]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Triggers.EnvironmentVariables.Reply.Update {
        try await self.contract.accounts.builds.triggers.environmentVariables.update(accountId: self.accountId, triggerUuid: self.triggerUuid, request)
    }
}

extension Cloudflare.Path.Account.Builds.Trigger {
    public struct EnvironmentVariableKey: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let triggerUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        package let environmentVariableKey: String
    }
}

extension Cloudflare.Path.Account.Builds.Trigger {
    public func environmentVariableKey(_ environmentVariableKey: String) -> Cloudflare.Path.Account.Builds.Trigger.EnvironmentVariableKey {
        .init(contract: contract, accountId: accountId, triggerUuid: triggerUuid, environmentVariableKey: environmentVariableKey)
    }
}

extension Cloudflare.Path.Account.Builds.Trigger.EnvironmentVariableKey {
    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.BuildsAPIResponse {
        try await self.contract.accounts.builds.triggers.environmentVariables.delete(accountId: self.accountId, triggerUuid: self.triggerUuid, environmentVariableKey: self.environmentVariableKey)
    }
}

extension Cloudflare.Path.Account.Builds {
    public struct ExternalScript: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let externalScriptId: String
    }
}

extension Cloudflare.Path.Account.Builds {
    public func externalScript(_ externalScriptId: String) -> Cloudflare.Path.Account.Builds.ExternalScript { .init(contract: contract, accountId: accountId, externalScriptId: externalScriptId) }
}

extension Cloudflare.Path.Account.Builds.ExternalScript {
    public struct Builds: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let externalScriptId: String
    }
}

extension Cloudflare.Path.Account.Builds.ExternalScript {
    public var builds: Cloudflare.Path.Account.Builds.ExternalScript.Builds { .init(contract: contract, accountId: accountId, externalScriptId: externalScriptId) }
}

extension Cloudflare.Path.Account.Builds.ExternalScript.Builds {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply.List {
        try await self.contract.accounts.builds.workers.builds.list(
            accountId: self.accountId,
            externalScriptId: self.externalScriptId,
            CloudflareContracts15.Accounts.Builds.Workers.Builds.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(
        branch: String? = nil,
        commitHash: String? = nil,
        seedRepo: Cloudflare.BuildsBuildSeedRepoInput? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Builds.Reply.Create {
        try await self.contract.accounts.builds.workers.builds.create(
            accountId: self.accountId,
            externalScriptId: self.externalScriptId,
            CloudflareContracts15.Accounts.Builds.Workers.Builds.Request.Create(branch: branch, commitHash: commitHash, seedRepo: seedRepo)
        )
    }
}

extension Cloudflare.Path.Account.Builds.ExternalScript {
    public struct Triggers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let externalScriptId: String
    }
}

extension Cloudflare.Path.Account.Builds.ExternalScript {
    public var triggers: Cloudflare.Path.Account.Builds.ExternalScript.Triggers { .init(contract: contract, accountId: accountId, externalScriptId: externalScriptId) }
}

extension Cloudflare.Path.Account.Builds.ExternalScript.Triggers {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Triggers.Reply.List {
        try await self.contract.accounts.builds.workers.triggers.list(accountId: self.accountId, externalScriptId: self.externalScriptId)
    }
}

extension Cloudflare.Path.Account.Builds {
    public struct ScriptTag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptTag: String
    }
}

extension Cloudflare.Path.Account.Builds {
    public func scriptTag(_ scriptTag: String) -> Cloudflare.Path.Account.Builds.ScriptTag { .init(contract: contract, accountId: accountId, scriptTag: scriptTag) }
}

extension Cloudflare.Path.Account.Builds.ScriptTag {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Reply.Get {
        try await self.contract.accounts.builds.workers.get(accountId: self.accountId, scriptTag: self.scriptTag)
    }

    public func update(
        patchExistingPreviews: CloudflareContracts15.Accounts.Builds.Workers.Request.UpdateQuery.PatchExistingPreviews? = nil,
        gitRepository: CloudflareContracts15.Accounts.Builds.Workers.Request.Update.GitRepository? = nil,
        previewsBaseConfig: Cloudflare.BuildsUpdateWorkerBuildSettingsInput? = nil,
        previewsEnabled: Bool? = nil,
        productionSettings: Cloudflare.BuildsUpdateWorkerBuildSettingsInput? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Reply.Update {
        try await self.contract.accounts.builds.workers.update(
            accountId: self.accountId,
            scriptTag: self.scriptTag,
            CloudflareContracts15.Accounts.Builds.Workers.Request.UpdateQuery(patchExistingPreviews: patchExistingPreviews),
            CloudflareContracts15.Accounts.Builds.Workers.Request.Update(
                gitRepository: gitRepository,
                previewsBaseConfig: previewsBaseConfig,
                previewsEnabled: previewsEnabled,
                productionSettings: productionSettings
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Reply.Delete {
        try await self.contract.accounts.builds.workers.delete(accountId: self.accountId, scriptTag: self.scriptTag)
    }

    public func migrateToPreviews(deployCommand: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts15.Accounts.Builds.Workers.Reply.MigrateToPreviews {
        try await self.contract.accounts.builds.workers.migrateToPreviews(
            accountId: self.accountId,
            scriptTag: self.scriptTag,
            CloudflareContracts15.Accounts.Builds.Workers.Request.MigrateToPreviews(deployCommand: deployCommand)
        )
    }

    public func purgeBuildCache() async throws(Cloudflare.Failure) -> Cloudflare.BuildsAPIResponse {
        try await self.contract.accounts.builds.workers.purgeBuildCache(accountId: self.accountId, scriptTag: self.scriptTag)
    }
}

extension Cloudflare.Path.Account.Builds.ScriptTag {
    public struct Builds: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptTag: String
    }
}

extension Cloudflare.Path.Account.Builds.ScriptTag {
    public var builds: Cloudflare.Path.Account.Builds.ScriptTag.Builds { .init(contract: contract, accountId: accountId, scriptTag: scriptTag) }
}
