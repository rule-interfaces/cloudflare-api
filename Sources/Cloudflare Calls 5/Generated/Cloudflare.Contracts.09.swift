public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_6
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public struct BlockSenders: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public var blockSenders: Cloudflare.Path.Account.EmailSecurity.Settings.BlockSenders { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.BlockSenders {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        order: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.Direction? = nil,
        patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery.PatternType? = nil,
        pattern: String? = nil,
        expired: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.List {
        try await self.contract.accounts.emailSecurity.settings.blockSenders.list(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.ListQuery(
                page: page,
                perPage: perPage,
                search: search,
                order: order,
                direction: direction,
                patternType: patternType,
                pattern: pattern,
                expired: expired
            )
        )
    }

    public func create(
        isRegex: Bool,
        pattern: String,
        patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Create.PatternType,
        comments: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.blockSenders.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Create(
                isRegex: isRegex,
                pattern: pattern,
                patternType: patternType,
                comments: comments,
                createdAt: createdAt,
                expiresAt: expiresAt,
                id: id,
                lastModified: lastModified,
                modifiedAt: modifiedAt
            )
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.BlockSenders {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.BlockSenders {
    public var batch: Cloudflare.Path.Account.EmailSecurity.Settings.BlockSenders.Batch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.BlockSenders.Batch {
    public func create(
        deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Deletes],
        patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Patches],
        posts: [Cloudflare.EmailSecurityCreateBlockedSender],
        puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create.Puts]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.blockSenders.batch.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Batch.Request.Create(deletes: deletes, patches: patches, posts: posts, puts: puts)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.BlockSenders {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let patternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.BlockSenders {
    public func callAsFunction(_ patternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.EmailSecurity.Settings.BlockSenders.Item {
        .init(contract: contract, accountId: accountId, patternId: patternId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.BlockSenders.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Get {
        try await self.contract.accounts.emailSecurity.settings.blockSenders.get(accountId: self.accountId, patternId: self.patternId)
    }

    public func replace(
        isRegex: Bool,
        pattern: String,
        patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Replace.PatternType,
        comments: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Replace {
        try await self.contract.accounts.emailSecurity.settings.blockSenders.replace(
            accountId: self.accountId,
            patternId: self.patternId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Replace(
                isRegex: isRegex,
                pattern: pattern,
                patternType: patternType,
                comments: comments,
                createdAt: createdAt,
                expiresAt: expiresAt,
                id: id,
                lastModified: lastModified,
                modifiedAt: modifiedAt
            )
        )
    }

    public func update(
        comments: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        isRegex: Bool? = nil,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pattern: String? = nil,
        patternType: CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Update.PatternType? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Update {
        try await self.contract.accounts.emailSecurity.settings.blockSenders.update(
            accountId: self.accountId,
            patternId: self.patternId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Request.Update(
                comments: comments,
                createdAt: createdAt,
                expiresAt: expiresAt,
                id: id,
                isRegex: isRegex,
                lastModified: lastModified,
                modifiedAt: modifiedAt,
                pattern: pattern,
                patternType: patternType
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.BlockSenders.Reply.Delete {
        try await self.contract.accounts.emailSecurity.settings.blockSenders.delete(accountId: self.accountId, patternId: self.patternId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public struct ContentPolicies: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public var contentPolicies: Cloudflare.Path.Account.EmailSecurity.Settings.ContentPolicies { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.ContentPolicies {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        order: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery.Direction? = nil,
        enabled: Bool? = nil,
        name: String? = nil,
        expired: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.List {
        try await self.contract.accounts.emailSecurity.settings.contentPolicies.list(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.ListQuery(
                page: page,
                perPage: perPage,
                search: search,
                order: order,
                direction: direction,
                enabled: enabled,
                name: name,
                expired: expired
            )
        )
    }

    public func create(
        enabled: Bool,
        name: String,
        pattern: String,
        targets: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Create.Targets],
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        notes: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.contentPolicies.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Create(
                enabled: enabled,
                name: name,
                pattern: pattern,
                targets: targets,
                createdAt: createdAt,
                expiresAt: expiresAt,
                id: id,
                modifiedAt: modifiedAt,
                notes: notes
            )
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.ContentPolicies {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.ContentPolicies {
    public var batch: Cloudflare.Path.Account.EmailSecurity.Settings.ContentPolicies.Batch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.ContentPolicies.Batch {
    public func create(
        deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Deletes],
        patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Patches],
        posts: [Cloudflare.EmailSecurityCreateContentPolicy],
        puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create.Puts]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.contentPolicies.batch.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Batch.Request.Create(deletes: deletes, patches: patches, posts: posts, puts: puts)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.ContentPolicies {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.ContentPolicies {
    public func callAsFunction(_ policyId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.EmailSecurity.Settings.ContentPolicies.Item {
        .init(contract: contract, accountId: accountId, policyId: policyId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.ContentPolicies.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Get {
        try await self.contract.accounts.emailSecurity.settings.contentPolicies.get(accountId: self.accountId, policyId: self.policyId)
    }

    public func update(
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        enabled: Bool? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        notes: String? = nil,
        pattern: String? = nil,
        targets: [CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Update.Targets]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Update {
        try await self.contract.accounts.emailSecurity.settings.contentPolicies.update(
            accountId: self.accountId,
            policyId: self.policyId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Request.Update(
                createdAt: createdAt,
                enabled: enabled,
                expiresAt: expiresAt,
                id: id,
                modifiedAt: modifiedAt,
                name: name,
                notes: notes,
                pattern: pattern,
                targets: targets
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ContentPolicies.Reply.Delete {
        try await self.contract.accounts.emailSecurity.settings.contentPolicies.delete(accountId: self.accountId, policyId: self.policyId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public struct Domains: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public var domains: Cloudflare.Path.Account.EmailSecurity.Settings.Domains { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.Domains {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        order: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.Direction? = nil,
        allowedDeliveryMode: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.AllowedDeliveryMode? = nil,
        domain: [String]? = nil,
        activeDeliveryMode: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.ActiveDeliveryMode? = nil,
        integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        status: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery.Status? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.List {
        try await self.contract.accounts.emailSecurity.settings.domains.list(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.ListQuery(
                page: page,
                perPage: perPage,
                search: search,
                order: order,
                direction: direction,
                allowedDeliveryMode: allowedDeliveryMode,
                domain: domain,
                activeDeliveryMode: activeDeliveryMode,
                integrationId: integrationId,
                status: status
            )
        )
    }

    public func create(
        allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.AllowedDeliveryModes],
        domain: String,
        dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.DropDispositions],
        ipRestrictions: [String],
        regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.Regions],
        folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create.Folder? = nil,
        integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        lookbackHops: Int64? = nil,
        requireTlsInbound: Bool? = nil,
        requireTlsOutbound: Bool? = nil,
        transport: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.domains.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Create(
                allowedDeliveryModes: allowedDeliveryModes,
                domain: domain,
                dropDispositions: dropDispositions,
                ipRestrictions: ipRestrictions,
                regions: regions,
                folder: folder,
                integrationId: integrationId,
                lookbackHops: lookbackHops,
                requireTlsInbound: requireTlsInbound,
                requireTlsOutbound: requireTlsOutbound,
                transport: transport
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(
        _ request: [Cloudflare.EmailSecurityDeleteDomainsRequest]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdRequest {
        try await self.contract.accounts.emailSecurity.settings.domains.delete(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.Domains {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.Domains {
    public var batch: Cloudflare.Path.Account.EmailSecurity.Settings.Domains.Batch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.Domains.Batch {
    public func create(
        deletes: [Cloudflare.EmailSecurityDeleteDomainsRequest],
        patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Patches],
        posts: [Cloudflare.EmailSecurityCreateDomain],
        puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create.Puts]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.domains.batch.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Batch.Request.Create(deletes: deletes, patches: patches, posts: posts, puts: puts)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public struct ImpersonationRegistry: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public var impersonationRegistry: Cloudflare.Path.Account.EmailSecurity.Settings.ImpersonationRegistry { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.ImpersonationRegistry {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        order: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.Direction? = nil,
        provenance: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery.Provenance? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.List {
        try await self.contract.accounts.emailSecurity.settings.impersonationRegistry.list(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.ListQuery(
                page: page,
                perPage: perPage,
                search: search,
                order: order,
                direction: direction,
                provenance: provenance
            )
        )
    }

    public func create(
        email: String,
        isEmailRegex: Bool,
        name: String,
        comments: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        directoryId: Int64? = nil,
        directoryNodeId: Int64? = nil,
        externalDirectoryNodeId: String? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        provenance: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Create.Provenance? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.impersonationRegistry.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Create(
                email: email,
                isEmailRegex: isEmailRegex,
                name: name,
                comments: comments,
                createdAt: createdAt,
                directoryId: directoryId,
                directoryNodeId: directoryNodeId,
                externalDirectoryNodeId: externalDirectoryNodeId,
                id: id,
                lastModified: lastModified,
                modifiedAt: modifiedAt,
                provenance: provenance
            )
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public struct SendingDomainRestrictions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public var sendingDomainRestrictions: Cloudflare.Path.Account.EmailSecurity.Settings.SendingDomainRestrictions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.SendingDomainRestrictions {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        order: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.List {
        try await self.contract.accounts.emailSecurity.settings.sendingDomainRestrictions.list(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.ListQuery(page: page, perPage: perPage, search: search, order: order, direction: direction)
        )
    }

    public func create(
        domain: String,
        exclude: [String],
        comments: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.sendingDomainRestrictions.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.Create(
                domain: domain,
                exclude: exclude,
                comments: comments,
                createdAt: createdAt,
                id: id,
                lastModified: lastModified,
                modifiedAt: modifiedAt
            )
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.SendingDomainRestrictions {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.SendingDomainRestrictions {
    public var batch: Cloudflare.Path.Account.EmailSecurity.Settings.SendingDomainRestrictions.Batch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.SendingDomainRestrictions.Batch {
    public func create(deletes: [Cloudflare.Deletes]) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.sendingDomainRestrictions.batch.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Batch.Request.Create(deletes: deletes)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public struct TrustedDomains: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public var trustedDomains: Cloudflare.Path.Account.EmailSecurity.Settings.TrustedDomains { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.TrustedDomains {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        search: String? = nil,
        order: CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Request.ListQuery.Direction? = nil,
        isRecent: Bool? = nil,
        isSimilarity: Bool? = nil,
        pattern: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Reply.List {
        try await self.contract.accounts.emailSecurity.settings.trustedDomains.list(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Request.ListQuery(
                page: page,
                perPage: perPage,
                search: search,
                order: order,
                direction: direction,
                isRecent: isRecent,
                isSimilarity: isSimilarity,
                pattern: pattern
            )
        )
    }

    public func create(
        isRecent: Bool,
        isRegex: Bool,
        isSimilarity: Bool,
        pattern: String,
        comments: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.trustedDomains.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Request.Create(
                isRecent: isRecent,
                isRegex: isRegex,
                isSimilarity: isSimilarity,
                pattern: pattern,
                comments: comments,
                createdAt: createdAt,
                id: id,
                lastModified: lastModified,
                modifiedAt: modifiedAt
            )
        )
    }
}
