public import Cloudflare_Calls_1
public import Cloudflare_Contracts_43
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_6
public import Cloudflare_Types_8
public import Cloudflare_Types_9
public import Coder
public import Email
public import IETF_RFC_3339
public import IETF_RFC_9562

extension Cloudflare.Path.Organization {
    public struct Accounts: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization {
    public var accounts: Cloudflare.Path.Organization.Accounts { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Accounts {
    public func list(
        accountPubname: String? = nil,
        accountPubnameStartsWith: String? = nil,
        accountPubnameEndsWith: String? = nil,
        accountPubnameContains: String? = nil,
        name: String? = nil,
        nameStartsWith: String? = nil,
        nameEndsWith: String? = nil,
        nameContains: String? = nil,
        status: CloudflareContracts43.Organizations.Accounts.Request.ListQuery.Status? = nil,
        orderBy: String? = nil,
        direction: CloudflareContracts43.Organizations.Accounts.Request.ListQuery.Direction? = nil,
        includeTags: Bool? = nil,
        includeTotal: Bool? = nil,
        includeDescendants: Bool? = nil,
        pageToken: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Accounts.Reply.List {
        try await self.contract.organizations.accounts.list(
            organizationId: self.organizationId,
            CloudflareContracts43.Organizations.Accounts.Request.ListQuery(
                accountPubname: accountPubname,
                accountPubnameStartsWith: accountPubnameStartsWith,
                accountPubnameEndsWith: accountPubnameEndsWith,
                accountPubnameContains: accountPubnameContains,
                name: name,
                nameStartsWith: nameStartsWith,
                nameEndsWith: nameEndsWith,
                nameContains: nameContains,
                status: status,
                orderBy: orderBy,
                direction: direction,
                includeTags: includeTags,
                includeTotal: includeTotal,
                includeDescendants: includeDescendants,
                pageToken: pageToken,
                pageSize: pageSize
            )
        )
    }
}

extension Cloudflare.Path.Organization {
    public struct Billable: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization {
    public var billable: Cloudflare.Path.Organization.Billable { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Billable {
    public struct Usage: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization.Billable {
    public var usage: Cloudflare.Path.Organization.Billable.Usage { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Billable.Usage {
    public func list(
        from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.BillableUsageApiV2UsageResponse {
        try await self.contract.organizations.billable.usage.list(organizationId: self.organizationId, CloudflareContracts43.Organizations.Billable.Usage.Request.ListQuery(from: from, to: to))
    }
}

extension Cloudflare.Path.Organization {
    public struct Invites: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization {
    public var invites: Cloudflare.Path.Organization.Invites { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization {
    public struct Logs: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization {
    public var logs: Cloudflare.Path.Organization.Logs { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Logs {
    public struct Audit: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization.Logs {
    public var audit: Cloudflare.Path.Organization.Logs.Audit { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Logs.Audit {
    public func list(
        since: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        before: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        actionResult: [CloudflareContracts43.Organizations.Logs.Audit.Request.ListQuery.ActionResult]? = nil,
        actionType: [CloudflareContracts43.Organizations.Logs.Audit.Request.ListQuery.ActionType]? = nil,
        actorContext: [CloudflareContracts43.Organizations.Logs.Audit.Request.ListQuery.ActorContext]? = nil,
        actorEmail: [Coder::Coder.Text<Email::Email.Address>]? = nil,
        actorId: [String]? = nil,
        actorIpAddress: [String]? = nil,
        actorTokenId: [String]? = nil,
        actorTokenName: [String]? = nil,
        actorType: [CloudflareContracts43.Organizations.Logs.Audit.Request.ListQuery.ActorType]? = nil,
        id: [String]? = nil,
        rawCfRayId: [String]? = nil,
        rawMethod: [String]? = nil,
        rawStatusCode: [Int64]? = nil,
        rawUri: [String]? = nil,
        resourceId: [String]? = nil,
        resourceProduct: [String]? = nil,
        resourceType: [String]? = nil,
        resourceScope: [String]? = nil,
        actionResultNot: [CloudflareContracts43.Organizations.Logs.Audit.Request.ListQuery.ActionResultNot]? = nil,
        actionTypeNot: [CloudflareContracts43.Organizations.Logs.Audit.Request.ListQuery.ActionTypeNot]? = nil,
        actorContextNot: [CloudflareContracts43.Organizations.Logs.Audit.Request.ListQuery.ActorContextNot]? = nil,
        actorEmailNot: [Coder::Coder.Text<Email::Email.Address>]? = nil,
        actorIdNot: [String]? = nil,
        actorIpAddressNot: [String]? = nil,
        actorTokenIdNot: [String]? = nil,
        actorTokenNameNot: [String]? = nil,
        actorTypeNot: [CloudflareContracts43.Organizations.Logs.Audit.Request.ListQuery.ActorTypeNot]? = nil,
        idNot: [String]? = nil,
        rawCfRayIdNot: [String]? = nil,
        rawMethodNot: [String]? = nil,
        rawStatusCodeNot: [Int64]? = nil,
        rawUriNot: [String]? = nil,
        resourceIdNot: [String]? = nil,
        resourceProductNot: [String]? = nil,
        resourceTypeNot: [String]? = nil,
        resourceScopeNot: [String]? = nil,
        direction: CloudflareContracts43.Organizations.Logs.Audit.Request.ListQuery.Direction? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AaaAuditLogsV2OrgResponseCollection {
        try await self.contract.organizations.logs.audit.list(
            organizationId: self.organizationId,
            CloudflareContracts43.Organizations.Logs.Audit.Request.ListQuery(
                since: since,
                before: before,
                actionResult: actionResult,
                actionType: actionType,
                actorContext: actorContext,
                actorEmail: actorEmail,
                actorId: actorId,
                actorIpAddress: actorIpAddress,
                actorTokenId: actorTokenId,
                actorTokenName: actorTokenName,
                actorType: actorType,
                id: id,
                rawCfRayId: rawCfRayId,
                rawMethod: rawMethod,
                rawStatusCode: rawStatusCode,
                rawUri: rawUri,
                resourceId: resourceId,
                resourceProduct: resourceProduct,
                resourceType: resourceType,
                resourceScope: resourceScope,
                actionResultNot: actionResultNot,
                actionTypeNot: actionTypeNot,
                actorContextNot: actorContextNot,
                actorEmailNot: actorEmailNot,
                actorIdNot: actorIdNot,
                actorIpAddressNot: actorIpAddressNot,
                actorTokenIdNot: actorTokenIdNot,
                actorTokenNameNot: actorTokenNameNot,
                actorTypeNot: actorTypeNot,
                idNot: idNot,
                rawCfRayIdNot: rawCfRayIdNot,
                rawMethodNot: rawMethodNot,
                rawStatusCodeNot: rawStatusCodeNot,
                rawUriNot: rawUriNot,
                resourceIdNot: resourceIdNot,
                resourceProductNot: resourceProductNot,
                resourceTypeNot: resourceTypeNot,
                resourceScopeNot: resourceScopeNot,
                direction: direction,
                limit: limit,
                cursor: cursor
            )
        )
    }
}

extension Cloudflare.Path.Organization.Logs.Audit {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Organization.Logs.Audit {
    public func callAsFunction(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Organization.Logs.Audit.Item { .init(contract: contract, organizationId: organizationId, id: id) }
}

extension Cloudflare.Path.Organization.Logs.Audit.Item {
    public struct History: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Organization.Logs.Audit.Item {
    public var history: Cloudflare.Path.Organization.Logs.Audit.Item.History { .init(contract: contract, organizationId: organizationId, id: id) }
}

extension Cloudflare.Path.Organization.Logs.Audit.Item.History {
    public func list(
        actionTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        since: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        before: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        direction: CloudflareContracts43.Organizations.Logs.Audit.History.Request.ListQuery.Direction? = nil,
        limit: Int64? = nil,
        cursor: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.AaaAuditLogsV2OrgHistoryResponseCollection {
        try await self.contract.organizations.logs.audit.history.list(
            organizationId: self.organizationId,
            id: self.id,
            CloudflareContracts43.Organizations.Logs.Audit.History.Request.ListQuery(actionTime: actionTime, since: since, before: before, direction: direction, limit: limit, cursor: cursor)
        )
    }
}

extension Cloudflare.Path.Organization {
    public struct Members: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization {
    public var members: Cloudflare.Path.Organization.Members { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Members {
    public func list(
        status: [CloudflareContracts43.Organizations.Members.Request.ListQuery.Status]? = nil,
        userEmail: String? = nil,
        userEmailContains: String? = nil,
        userEmailStartsWith: String? = nil,
        userEmailEndsWith: String? = nil,
        pageToken: String? = nil,
        pageSize: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Members.Reply.List {
        try await self.contract.organizations.members.list(
            organizationId: self.organizationId,
            CloudflareContracts43.Organizations.Members.Request.ListQuery(
                status: status,
                userEmail: userEmail,
                userEmailContains: userEmailContains,
                userEmailStartsWith: userEmailStartsWith,
                userEmailEndsWith: userEmailEndsWith,
                pageToken: pageToken,
                pageSize: pageSize
            )
        )
    }

    public func create(member: Cloudflare.OrganizationsCreateSingleMember) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Members.Reply.Create {
        try await self.contract.organizations.members.create(organizationId: self.organizationId, CloudflareContracts43.Organizations.Members.Request.Create(member: member))
    }
}

extension Cloudflare.Path.Organization {
    public struct Policies: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization {
    public var policies: Cloudflare.Path.Organization.Policies { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Policies {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesPolicyCollectionResponse {
        try await self.contract.organizations.policies.get(organizationId: self.organizationId)
    }
}

extension Cloudflare.Path.Organization.Policies {
    public struct DefaultDeny: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization.Policies {
    public var defaultDeny: Cloudflare.Path.Organization.Policies.DefaultDeny { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Policies.DefaultDeny {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesPolicyDetailResponse {
        try await self.contract.organizations.policies.defaultDeny.get(organizationId: self.organizationId)
    }

    public func replace(
        _ headers: CloudflareContracts43.Organizations.Policies.DefaultDeny.Request.ReplaceHeaders,
        _ request: CloudflareContracts43.Organizations.Policies.DefaultDeny.Request.ReplaceBody
    ) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesPolicyUpdateResponse {
        try await self.contract.organizations.policies.defaultDeny.replace(organizationId: self.organizationId, headers, request)
    }
}

extension Cloudflare.Path.Organization.Policies.DefaultDeny {
    public struct Accounts: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization.Policies.DefaultDeny {
    public var accounts: Cloudflare.Path.Organization.Policies.DefaultDeny.Accounts { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Policies.DefaultDeny.Accounts {
    public func get(
        status: CloudflareContracts43.Organizations.Policies.DefaultDeny.Accounts.Request.GetQuery.Status? = nil,
        search: String? = nil,
        hasIssue: Bool? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesAccountsPageResponse {
        try await self.contract.organizations.policies.defaultDeny.accounts.get(
            organizationId: self.organizationId,
            CloudflareContracts43.Organizations.Policies.DefaultDeny.Accounts.Request.GetQuery(status: status, search: search, hasIssue: hasIssue, pageSize: pageSize, pageToken: pageToken)
        )
    }
}

extension Cloudflare.Path.Organization.Policies.DefaultDeny {
    public struct Exclusions: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization.Policies.DefaultDeny {
    public var exclusions: Cloudflare.Path.Organization.Policies.DefaultDeny.Exclusions { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Policies.DefaultDeny.Exclusions {
    public func get(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesExclusionsPageResponse {
        try await self.contract.organizations.policies.defaultDeny.exclusions.get(
            organizationId: self.organizationId,
            CloudflareContracts43.Organizations.Policies.DefaultDeny.Exclusions.Request.GetQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}

extension Cloudflare.Path.Organization.Policies.DefaultDeny {
    public struct ExcludedAccount: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
        package let excludedAccountId: String
    }
}

extension Cloudflare.Path.Organization.Policies.DefaultDeny {
    public func excludedAccount(_ excludedAccountId: String) -> Cloudflare.Path.Organization.Policies.DefaultDeny.ExcludedAccount {
        .init(contract: contract, organizationId: organizationId, excludedAccountId: excludedAccountId)
    }
}

extension Cloudflare.Path.Organization.Policies.DefaultDeny.ExcludedAccount {
    public func replace(ifPolicyRevision: Int64) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesExclusionWriteResponse {
        try await self.contract.organizations.policies.defaultDeny.exclusions.replace(
            organizationId: self.organizationId,
            excludedAccountId: self.excludedAccountId,
            CloudflareContracts43.Organizations.Policies.DefaultDeny.Exclusions.Request.ReplaceHeaders(ifPolicyRevision: ifPolicyRevision)
        )
    }

    public func delete(ifPolicyRevision: Int64) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesExclusionWriteResponse {
        try await self.contract.organizations.policies.defaultDeny.exclusions.delete(
            organizationId: self.organizationId,
            excludedAccountId: self.excludedAccountId,
            CloudflareContracts43.Organizations.Policies.DefaultDeny.Exclusions.Request.DeleteHeaders(ifPolicyRevision: ifPolicyRevision)
        )
    }
}

extension Cloudflare.Path.Organization.Policies {
    public struct EnforceTwofactor: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization.Policies {
    public var enforceTwofactor: Cloudflare.Path.Organization.Policies.EnforceTwofactor { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Policies.EnforceTwofactor {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesPolicyDetailResponse {
        try await self.contract.organizations.policies.enforceTwofactor.get(organizationId: self.organizationId)
    }

    public func replace(
        _ headers: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Request.ReplaceHeaders,
        _ request: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Request.ReplaceBody
    ) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesPolicyUpdateResponse {
        try await self.contract.organizations.policies.enforceTwofactor.replace(organizationId: self.organizationId, headers, request)
    }
}

extension Cloudflare.Path.Organization.Policies.EnforceTwofactor {
    public struct Accounts: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization.Policies.EnforceTwofactor {
    public var accounts: Cloudflare.Path.Organization.Policies.EnforceTwofactor.Accounts { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Policies.EnforceTwofactor.Accounts {
    public func get(
        status: CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts.Request.GetQuery.Status? = nil,
        search: String? = nil,
        hasIssue: Bool? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesAccountsPageResponse {
        try await self.contract.organizations.policies.enforceTwofactor.accounts.get(
            organizationId: self.organizationId,
            CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Accounts.Request.GetQuery(status: status, search: search, hasIssue: hasIssue, pageSize: pageSize, pageToken: pageToken)
        )
    }
}

extension Cloudflare.Path.Organization.Policies.EnforceTwofactor {
    public struct Exclusions: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization.Policies.EnforceTwofactor {
    public var exclusions: Cloudflare.Path.Organization.Policies.EnforceTwofactor.Exclusions { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Policies.EnforceTwofactor.Exclusions {
    public func get(pageSize: Int64? = nil, pageToken: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesExclusionsPageResponse {
        try await self.contract.organizations.policies.enforceTwofactor.exclusions.get(
            organizationId: self.organizationId,
            CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.GetQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }
}

extension Cloudflare.Path.Organization.Policies.EnforceTwofactor {
    public struct ExcludedAccount: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
        package let excludedAccountId: String
    }
}

extension Cloudflare.Path.Organization.Policies.EnforceTwofactor {
    public func excludedAccount(_ excludedAccountId: String) -> Cloudflare.Path.Organization.Policies.EnforceTwofactor.ExcludedAccount {
        .init(contract: contract, organizationId: organizationId, excludedAccountId: excludedAccountId)
    }
}

extension Cloudflare.Path.Organization.Policies.EnforceTwofactor.ExcludedAccount {
    public func replace(ifPolicyRevision: Int64) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesExclusionWriteResponse {
        try await self.contract.organizations.policies.enforceTwofactor.exclusions.replace(
            organizationId: self.organizationId,
            excludedAccountId: self.excludedAccountId,
            CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.ReplaceHeaders(ifPolicyRevision: ifPolicyRevision)
        )
    }

    public func delete(ifPolicyRevision: Int64) async throws(Cloudflare.Failure) -> Cloudflare.OrganizationPoliciesExclusionWriteResponse {
        try await self.contract.organizations.policies.enforceTwofactor.exclusions.delete(
            organizationId: self.organizationId,
            excludedAccountId: self.excludedAccountId,
            CloudflareContracts43.Organizations.Policies.EnforceTwofactor.Exclusions.Request.DeleteHeaders(ifPolicyRevision: ifPolicyRevision)
        )
    }
}

extension Cloudflare.Path.Organization {
    public struct Profile: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization {
    public var profile: Cloudflare.Path.Organization.Profile { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Profile {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.OrganizationsProfileResponse { try await self.contract.organizations.profile.get(organizationId: self.organizationId) }

    public func replace(
        businessAddress: String? = nil,
        businessEmail: String? = nil,
        businessName: String? = nil,
        businessPhone: String? = nil,
        externalMetadata: String? = nil
    ) async throws(Cloudflare.Failure) {
        try await self.contract.organizations.profile.replace(
            organizationId: self.organizationId,
            CloudflareContracts43.Organizations.Profile.Request.Replace(
                businessAddress: businessAddress,
                businessEmail: businessEmail,
                businessName: businessName,
                businessPhone: businessPhone,
                externalMetadata: externalMetadata
            )
        )
    }
}

extension Cloudflare.Path.Organization {
    public struct Shares: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path.Organization {
    public var shares: Cloudflare.Path.Organization.Shares { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization.Shares {
    public func list(
        status: CloudflareContracts43.Organizations.Shares.Request.ListQuery.Status? = nil,
        order: CloudflareContracts43.Organizations.Shares.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts43.Organizations.Shares.Request.ListQuery.Direction? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ResourceSharingShareResponseCollection {
        try await self.contract.organizations.shares.list(
            organizationId: self.organizationId,
            CloudflareContracts43.Organizations.Shares.Request.ListQuery(status: status, order: order, direction: direction, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Organization {
    public struct MemberCode: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
        package let memberCode: String
    }
}

extension Cloudflare.Path.Organization {
    public func memberCode(_ memberCode: String) -> Cloudflare.Path.Organization.MemberCode { .init(contract: contract, organizationId: organizationId, memberCode: memberCode) }
}

extension Cloudflare.Path.Organization.MemberCode {
    public func replace(status: CloudflareContracts43.Organizations.Invites.Request.Replace.Status) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Invites.Reply.Replace {
        try await self.contract.organizations.invites.replace(
            organizationId: self.organizationId,
            memberCode: self.memberCode,
            CloudflareContracts43.Organizations.Invites.Request.Replace(status: status)
        )
    }
}

extension Cloudflare.Path.Organization {
    public struct Member: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
        package let memberId: String
    }
}

extension Cloudflare.Path.Organization {
    public func member(_ memberId: String) -> Cloudflare.Path.Organization.Member { .init(contract: contract, organizationId: organizationId, memberId: memberId) }
}

extension Cloudflare.Path.Organization.Member {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Members.Reply.Get {
        try await self.contract.organizations.members.get(organizationId: self.organizationId, memberId: self.memberId)
    }

    public func replace(policies: [Cloudflare.OrganizationsMemberPolicy]) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Members.Reply.Replace {
        try await self.contract.organizations.members.replace(
            organizationId: self.organizationId,
            memberId: self.memberId,
            CloudflareContracts43.Organizations.Members.Request.Replace(policies: policies)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Members.Reply.Delete {
        try await self.contract.organizations.members.delete(organizationId: self.organizationId, memberId: self.memberId)
    }
}
