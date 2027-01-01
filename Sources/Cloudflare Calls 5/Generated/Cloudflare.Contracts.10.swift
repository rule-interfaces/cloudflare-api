public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_6
public import Cloudflare_Contracts_7
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_2
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Account.EmailSecurity.Settings.TrustedDomains {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.TrustedDomains {
    public var batch: Cloudflare.Path.Account.EmailSecurity.Settings.TrustedDomains.Batch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.TrustedDomains.Batch {
    public func create(
        deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create.Deletes],
        patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create.Patches],
        posts: [Cloudflare.EmailSecurityCreateTrustedDomain],
        puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create.Puts]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.trustedDomains.batch.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Batch.Request.Create(deletes: deletes, patches: patches, posts: posts, puts: puts)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public struct UrlIgnorePatterns: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public var urlIgnorePatterns: Cloudflare.Path.Account.EmailSecurity.Settings.UrlIgnorePatterns { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.UrlIgnorePatterns {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Reply.List {
        try await self.contract.accounts.emailSecurity.settings.urlIgnorePatterns.list(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Request.ListQuery(page: page, perPage: perPage)
        )
    }

    public func create(pattern: String, comments: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.urlIgnorePatterns.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Request.Create(pattern: pattern, comments: comments)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.UrlIgnorePatterns {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.UrlIgnorePatterns {
    public var batch: Cloudflare.Path.Account.EmailSecurity.Settings.UrlIgnorePatterns.Batch { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.UrlIgnorePatterns.Batch {
    public func create(
        deletes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Batch.Request.Create.Deletes],
        patches: [CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Batch.Request.Create.Patches],
        posts: [Cloudflare.EmailSecurityCreateUrlIgnorePattern],
        puts: [CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Batch.Request.Create.Puts]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Batch.Reply.Create {
        try await self.contract.accounts.emailSecurity.settings.urlIgnorePatterns.batch.create(
            accountId: self.accountId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Batch.Request.Create(deletes: deletes, patches: patches, posts: posts, puts: puts)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.UrlIgnorePatterns {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let patternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.UrlIgnorePatterns {
    public func callAsFunction(_ patternId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.EmailSecurity.Settings.UrlIgnorePatterns.Item {
        .init(contract: contract, accountId: accountId, patternId: patternId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.UrlIgnorePatterns.Item {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Reply.Get {
        try await self.contract.accounts.emailSecurity.settings.urlIgnorePatterns.get(accountId: self.accountId, patternId: self.patternId)
    }

    public func update(comments: String? = nil, pattern: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Reply.Update {
        try await self.contract.accounts.emailSecurity.settings.urlIgnorePatterns.update(
            accountId: self.accountId,
            patternId: self.patternId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Request.Update(comments: comments, pattern: pattern)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.UrlIgnorePatterns.Reply.Delete {
        try await self.contract.accounts.emailSecurity.settings.urlIgnorePatterns.delete(accountId: self.accountId, patternId: self.patternId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public func domain(_ domainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.EmailSecurity.Settings.Domain {
        .init(contract: contract, accountId: accountId, domainId: domainId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.Domain {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Get {
        try await self.contract.accounts.emailSecurity.settings.domains.get(accountId: self.accountId, domainId: self.domainId)
    }

    public func replace(
        allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.AllowedDeliveryModes],
        dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.DropDispositions],
        ipRestrictions: [String],
        regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.Regions],
        folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace.Folder? = nil,
        integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        lookbackHops: Int64? = nil,
        requireTlsInbound: Bool? = nil,
        requireTlsOutbound: Bool? = nil,
        transport: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Replace {
        try await self.contract.accounts.emailSecurity.settings.domains.replace(
            accountId: self.accountId,
            domainId: self.domainId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Replace(
                allowedDeliveryModes: allowedDeliveryModes,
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

    public func update(
        allowedDeliveryModes: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.AllowedDeliveryModes]? = nil,
        dropDispositions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.DropDispositions]? = nil,
        folder: CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.Folder? = nil,
        integrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        ipRestrictions: [String]? = nil,
        lookbackHops: Int64? = nil,
        regions: [CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update.Regions]? = nil,
        requireTlsInbound: Bool? = nil,
        requireTlsOutbound: Bool? = nil,
        transport: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.Update {
        try await self.contract.accounts.emailSecurity.settings.domains.update(
            accountId: self.accountId,
            domainId: self.domainId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Request.Update(
                allowedDeliveryModes: allowedDeliveryModes,
                dropDispositions: dropDispositions,
                folder: folder,
                integrationId: integrationId,
                ipRestrictions: ipRestrictions,
                lookbackHops: lookbackHops,
                regions: regions,
                requireTlsInbound: requireTlsInbound,
                requireTlsOutbound: requireTlsOutbound,
                transport: transport
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Reply.DeleteAccountIdDomainId {
        try await self.contract.accounts.emailSecurity.settings.domains.delete(accountId: self.accountId, domainId: self.domainId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.Domain {
    public struct Verification: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let domainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.Domain {
    public var verification: Cloudflare.Path.Account.EmailSecurity.Settings.Domain.Verification { .init(contract: contract, accountId: accountId, domainId: domainId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.Domain.Verification {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.Domains.Verification.Reply.Get {
        try await self.contract.accounts.emailSecurity.settings.domains.verification.get(accountId: self.accountId, domainId: self.domainId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public struct ImpersonationRegistryStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let impersonationRegistryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public func impersonationRegistry(_ impersonationRegistryId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.EmailSecurity.Settings.ImpersonationRegistryStep {
        .init(contract: contract, accountId: accountId, impersonationRegistryId: impersonationRegistryId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.ImpersonationRegistryStep {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Get {
        try await self.contract.accounts.emailSecurity.settings.impersonationRegistry.get(accountId: self.accountId, impersonationRegistryId: self.impersonationRegistryId)
    }

    public func update(
        comments: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        directoryId: Int64? = nil,
        directoryNodeId: Int64? = nil,
        email: String? = nil,
        externalDirectoryNodeId: String? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        isEmailRegex: Bool? = nil,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        name: String? = nil,
        provenance: CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Update.Provenance? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Update {
        try await self.contract.accounts.emailSecurity.settings.impersonationRegistry.update(
            accountId: self.accountId,
            impersonationRegistryId: self.impersonationRegistryId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Request.Update(
                comments: comments,
                createdAt: createdAt,
                directoryId: directoryId,
                directoryNodeId: directoryNodeId,
                email: email,
                externalDirectoryNodeId: externalDirectoryNodeId,
                id: id,
                isEmailRegex: isEmailRegex,
                lastModified: lastModified,
                modifiedAt: modifiedAt,
                name: name,
                provenance: provenance
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.ImpersonationRegistry.Reply.Delete {
        try await self.contract.accounts.emailSecurity.settings.impersonationRegistry.delete(accountId: self.accountId, impersonationRegistryId: self.impersonationRegistryId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public struct SendingDomainRestriction: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let sendingDomainRestrictionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public func sendingDomainRestriction(_ sendingDomainRestrictionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.EmailSecurity.Settings.SendingDomainRestriction {
        .init(contract: contract, accountId: accountId, sendingDomainRestrictionId: sendingDomainRestrictionId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.SendingDomainRestriction {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Get {
        try await self.contract.accounts.emailSecurity.settings.sendingDomainRestrictions.get(accountId: self.accountId, sendingDomainRestrictionId: self.sendingDomainRestrictionId)
    }

    public func update(
        comments: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        domain: String? = nil,
        exclude: [String]? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Update {
        try await self.contract.accounts.emailSecurity.settings.sendingDomainRestrictions.update(
            accountId: self.accountId,
            sendingDomainRestrictionId: self.sendingDomainRestrictionId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Request.Update(
                comments: comments,
                createdAt: createdAt,
                domain: domain,
                exclude: exclude,
                id: id,
                lastModified: lastModified,
                modifiedAt: modifiedAt
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.SendingDomainRestrictions.Reply.Delete {
        try await self.contract.accounts.emailSecurity.settings.sendingDomainRestrictions.delete(accountId: self.accountId, sendingDomainRestrictionId: self.sendingDomainRestrictionId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public struct TrustedDomain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let trustedDomainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings {
    public func trustedDomain(_ trustedDomainId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.EmailSecurity.Settings.TrustedDomain {
        .init(contract: contract, accountId: accountId, trustedDomainId: trustedDomainId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.Settings.TrustedDomain {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Reply.Get {
        try await self.contract.accounts.emailSecurity.settings.trustedDomains.get(accountId: self.accountId, trustedDomainId: self.trustedDomainId)
    }

    public func replace(
        isRecent: Bool,
        isRegex: Bool,
        isSimilarity: Bool,
        pattern: String,
        comments: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Reply.Replace {
        try await self.contract.accounts.emailSecurity.settings.trustedDomains.replace(
            accountId: self.accountId,
            trustedDomainId: self.trustedDomainId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Request.Replace(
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

    public func update(
        comments: String? = nil,
        createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        isRecent: Bool? = nil,
        isRegex: Bool? = nil,
        isSimilarity: Bool? = nil,
        lastModified: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        pattern: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Reply.Update {
        try await self.contract.accounts.emailSecurity.settings.trustedDomains.update(
            accountId: self.accountId,
            trustedDomainId: self.trustedDomainId,
            CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Request.Update(
                comments: comments,
                createdAt: createdAt,
                id: id,
                isRecent: isRecent,
                isRegex: isRegex,
                isSimilarity: isSimilarity,
                lastModified: lastModified,
                modifiedAt: modifiedAt,
                pattern: pattern
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Settings.TrustedDomains.Reply.Delete {
        try await self.contract.accounts.emailSecurity.settings.trustedDomains.delete(accountId: self.accountId, trustedDomainId: self.trustedDomainId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity {
    public struct Submissions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity {
    public var submissions: Cloudflare.Path.Account.EmailSecurity.Submissions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EmailSecurity.Submissions {
    public func list(
        start: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        end: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        type: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.TypeValue? = nil,
        submissionId: String? = nil,
        originalDisposition: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.OriginalDisposition? = nil,
        requestedDisposition: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.RequestedDisposition? = nil,
        outcomeDisposition: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.OutcomeDisposition? = nil,
        status: String? = nil,
        query: String? = nil,
        escalatedFromUser: Bool? = nil,
        order: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery.Direction? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.List {
        try await self.contract.accounts.emailSecurity.submissions.list(
            accountId: self.accountId,
            CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.ListQuery(
                start: start,
                end: end,
                type: type,
                submissionId: submissionId,
                originalDisposition: originalDisposition,
                requestedDisposition: requestedDisposition,
                outcomeDisposition: outcomeDisposition,
                status: status,
                query: query,
                escalatedFromUser: escalatedFromUser,
                order: order,
                direction: direction,
                page: page,
                perPage: perPage
            )
        )
    }

    public func create(
        _ request: CloudflareContracts7.Accounts.EmailSecurity.Submissions.Request.CreateBody
    ) async throws(Cloudflare.Failure) -> CloudflareContracts7.Accounts.EmailSecurity.Submissions.Reply.Create {
        try await self.contract.accounts.emailSecurity.submissions.create(accountId: self.accountId, request)
    }
}

extension Cloudflare.Path.Account.EmailSecurity {
    public struct InvestigateStep: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let investigateId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity {
    public func investigate(_ investigateId: String) -> Cloudflare.Path.Account.EmailSecurity.InvestigateStep { .init(contract: contract, accountId: accountId, investigateId: investigateId) }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep {
    public func get(submission: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Get {
        try await self.contract.accounts.emailSecurity.investigate.get(
            accountId: self.accountId,
            investigateId: self.investigateId,
            CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.GetQuery(submission: submission)
        )
    }

    public func move(
        destination: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId.Destination,
        expectedDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId.ExpectedDisposition? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.MoveInvestigateId {
        try await self.contract.accounts.emailSecurity.investigate.moveInvestigateId(
            accountId: self.accountId,
            investigateId: self.investigateId,
            CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.MoveInvestigateId(destination: destination, expectedDisposition: expectedDisposition)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func reclassify(
        expectedDisposition: CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.Reclassify.ExpectedDisposition,
        emlContent: String? = nil,
        escalatedSubmissionId: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Reply.Reclassify {
        try await self.contract.accounts.emailSecurity.investigate.reclassify(
            accountId: self.accountId,
            investigateId: self.investigateId,
            CloudflareContracts6.Accounts.EmailSecurity.Investigate.Request.Reclassify(expectedDisposition: expectedDisposition, emlContent: emlContent, escalatedSubmissionId: escalatedSubmissionId)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep {
    public struct Preview: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let investigateId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep {
    public var preview: Cloudflare.Path.Account.EmailSecurity.InvestigateStep.Preview { .init(contract: contract, accountId: accountId, investigateId: investigateId) }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep.Preview {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Preview.Reply.Get {
        try await self.contract.accounts.emailSecurity.investigate.preview.get(accountId: self.accountId, investigateId: self.investigateId)
    }
}
