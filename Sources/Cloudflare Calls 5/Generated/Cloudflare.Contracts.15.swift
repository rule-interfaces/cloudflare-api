public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_20
public import Cloudflare_Contracts_21
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_7
public import Coder
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.Iam {
    public struct ResourceGroup: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let resourceGroupId: String
    }
}

extension Cloudflare.Path.Account.Iam {
    public func resourceGroup(_ resourceGroupId: String) -> Cloudflare.Path.Account.Iam.ResourceGroup { .init(contract: contract, accountId: accountId, resourceGroupId: resourceGroupId) }
}

extension Cloudflare.Path.Account.Iam.ResourceGroup {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Get {
        try await self.contract.accounts.iam.resourceGroups.get(accountId: self.accountId, resourceGroupId: self.resourceGroupId)
    }

    public func replace(name: String? = nil, scope: Cloudflare.IamCreateScope? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.ResourceGroups.Reply.Replace {
        try await self.contract.accounts.iam.resourceGroups.replace(
            accountId: self.accountId,
            resourceGroupId: self.resourceGroupId,
            CloudflareContracts20.Accounts.Iam.ResourceGroups.Request.Replace(name: name, scope: scope)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId {
        try await self.contract.accounts.iam.resourceGroups.delete(accountId: self.accountId, resourceGroupId: self.resourceGroupId)
    }
}

extension Cloudflare.Path.Account.Iam {
    public struct UserGroup: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userGroupId: String
    }
}

extension Cloudflare.Path.Account.Iam {
    public func userGroup(_ userGroupId: String) -> Cloudflare.Path.Account.Iam.UserGroup { .init(contract: contract, accountId: accountId, userGroupId: userGroupId) }
}

extension Cloudflare.Path.Account.Iam.UserGroup {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Get {
        try await self.contract.accounts.iam.userGroups.get(accountId: self.accountId, userGroupId: self.userGroupId)
    }

    public func replace(
        name: String? = nil,
        policies: [CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace.Policies]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Reply.Replace {
        try await self.contract.accounts.iam.userGroups.replace(
            accountId: self.accountId,
            userGroupId: self.userGroupId,
            CloudflareContracts20.Accounts.Iam.UserGroups.Request.Replace(name: name, policies: policies)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.IamApiResponseSingleId {
        try await self.contract.accounts.iam.userGroups.delete(accountId: self.accountId, userGroupId: self.userGroupId)
    }
}

extension Cloudflare.Path.Account.Iam.UserGroup {
    public struct Members: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userGroupId: String
    }
}

extension Cloudflare.Path.Account.Iam.UserGroup {
    public var members: Cloudflare.Path.Account.Iam.UserGroup.Members { .init(contract: contract, accountId: accountId, userGroupId: userGroupId) }
}

extension Cloudflare.Path.Account.Iam.UserGroup.Members {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        fuzzyEmail: String? = nil,
        direction: CloudflareContracts20.Accounts.Iam.UserGroups.Members.Request.ListQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.List {
        try await self.contract.accounts.iam.userGroups.members.list(
            accountId: self.accountId,
            userGroupId: self.userGroupId,
            CloudflareContracts20.Accounts.Iam.UserGroups.Members.Request.ListQuery(page: page, perPage: perPage, fuzzyEmail: fuzzyEmail, direction: direction)
        )
    }

    public func create(_ request: [Cloudflare.AccountUserGroupMembersUpdateRequest]) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Create {
        try await self.contract.accounts.iam.userGroups.members.create(accountId: self.accountId, userGroupId: self.userGroupId, request)
    }

    public func replace(_ request: [Cloudflare.AccountUserGroupMembersUpdateRequest]) async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Replace {
        try await self.contract.accounts.iam.userGroups.members.replace(accountId: self.accountId, userGroupId: self.userGroupId, request)
    }
}

extension Cloudflare.Path.Account.Iam.UserGroup {
    public struct Member: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userGroupId: String
        package let memberId: String
    }
}

extension Cloudflare.Path.Account.Iam.UserGroup {
    public func member(_ memberId: String) -> Cloudflare.Path.Account.Iam.UserGroup.Member { .init(contract: contract, accountId: accountId, userGroupId: userGroupId, memberId: memberId) }
}

extension Cloudflare.Path.Account.Iam.UserGroup.Member {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Get {
        try await self.contract.accounts.iam.userGroups.members.get(accountId: self.accountId, userGroupId: self.userGroupId, memberId: self.memberId)
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts20.Accounts.Iam.UserGroups.Members.Reply.Delete {
        try await self.contract.accounts.iam.userGroups.members.delete(accountId: self.accountId, userGroupId: self.userGroupId, memberId: self.memberId)
    }
}

extension Cloudflare.Path.Account {
    public struct Images: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var images: Cloudflare.Path.Account.Images { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images {
    public struct V1: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images {
    public var v1: Cloudflare.Path.Account.Images.V1 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V1 {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(page: Int64? = nil, perPage: Int64? = nil, creator: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImagesListResponse {
        try await self.contract.accounts.images.v1.list(accountId: self.accountId, CloudflareContracts21.Accounts.Images.V1.Request.ListQuery(page: page, perPage: perPage, creator: creator))
    }

    public func create(
        file: HTTP.Body.Multipart.File? = nil,
        creator: String? = nil,
        id: String? = nil,
        metadata: Cloudflare.Encoded<JSON>? = nil,
        requireSignedUrls: Bool? = nil,
        url: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageResponseSingle {
        try await self.contract.accounts.images.v1.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Images.V1.Request.Create(file: file, creator: creator, id: id, metadata: metadata, requireSignedUrls: requireSignedUrls, url: url)
        )
    }
}

extension Cloudflare.Path.Account.Images.V1 {
    public struct Config: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images.V1 {
    public var config: Cloudflare.Path.Account.Images.V1.Config { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V1.Config {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ImagesImagesConfigResponse { try await self.contract.accounts.images.v1.config.get(accountId: self.accountId) }

    public func update(flexibleVariants: Bool? = nil, preserveContentCredentials: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImagesConfigResponse {
        try await self.contract.accounts.images.v1.config.update(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Images.V1.Config.Request.Update(flexibleVariants: flexibleVariants, preserveContentCredentials: preserveContentCredentials)
        )
    }
}

extension Cloudflare.Path.Account.Images.V1 {
    public struct DirectUpload: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images.V1 {
    public var directUpload: Cloudflare.Path.Account.Images.V1.DirectUpload { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V1.DirectUpload {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageDirectUploadResponseV1 {
        try await self.contract.accounts.images.v1.directUpload.create(accountId: self.accountId, CloudflareContracts21.Accounts.Images.V1.DirectUpload.Request.Create(expiry: expiry))
    }
}

extension Cloudflare.Path.Account.Images.V1 {
    public struct Keys: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images.V1 {
    public var keys: Cloudflare.Path.Account.Images.V1.Keys { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V1.Keys {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageKeyResponseCollection { try await self.contract.accounts.images.v1.keys.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Images.V1 {
    public struct Stats: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images.V1 {
    public var stats: Cloudflare.Path.Account.Images.V1.Stats { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V1.Stats {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ImagesImagesStatsResponse { try await self.contract.accounts.images.v1.stats.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Images.V1 {
    public struct Variants: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images.V1 {
    public var variants: Cloudflare.Path.Account.Images.V1.Variants { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V1.Variants {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageVariantListResponse { try await self.contract.accounts.images.v1.variants.get(accountId: self.accountId) }

    public func create(id: String, options: Cloudflare.ImagesImageVariantOptions, neverRequireSignedUrls: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageVariantSimpleResponse {
        try await self.contract.accounts.images.v1.variants.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Images.V1.Variants.Request.Create(id: id, options: options, neverRequireSignedUrls: neverRequireSignedUrls)
        )
    }
}

extension Cloudflare.Path.Account.Images.V1 {
    public struct SigningKey: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let signingKeyName: String
    }
}

extension Cloudflare.Path.Account.Images.V1 {
    public func signingKey(_ signingKeyName: String) -> Cloudflare.Path.Account.Images.V1.SigningKey { .init(contract: contract, accountId: accountId, signingKeyName: signingKeyName) }
}

extension Cloudflare.Path.Account.Images.V1.SigningKey {
    public func replace() async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageKeyResponseCollection {
        try await self.contract.accounts.images.v1.keys.replace(accountId: self.accountId, signingKeyName: self.signingKeyName)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageKeyResponseCollection {
        try await self.contract.accounts.images.v1.keys.delete(accountId: self.accountId, signingKeyName: self.signingKeyName)
    }
}

extension Cloudflare.Path.Account.Images.V1 {
    public struct Variant: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let variantId: String
    }
}

extension Cloudflare.Path.Account.Images.V1 {
    public func variant(_ variantId: String) -> Cloudflare.Path.Account.Images.V1.Variant { .init(contract: contract, accountId: accountId, variantId: variantId) }
}

extension Cloudflare.Path.Account.Images.V1.Variant {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageVariantSimpleResponse {
        try await self.contract.accounts.images.v1.variants.get(accountId: self.accountId, variantId: self.variantId)
    }

    public func update(options: Cloudflare.ImagesImageVariantOptions, neverRequireSignedUrls: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageVariantSimpleResponse {
        try await self.contract.accounts.images.v1.variants.update(
            accountId: self.accountId,
            variantId: self.variantId,
            CloudflareContracts21.Accounts.Images.V1.Variants.Request.Update(options: options, neverRequireSignedUrls: neverRequireSignedUrls)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ImagesDeletedResponse {
        try await self.contract.accounts.images.v1.variants.delete(accountId: self.accountId, variantId: self.variantId)
    }
}

extension Cloudflare.Path.Account.Images.V1.Variant {
    public struct Flat: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let variantId: String
    }
}

extension Cloudflare.Path.Account.Images.V1.Variant {
    public var flat: Cloudflare.Path.Account.Images.V1.Variant.Flat { .init(contract: contract, accountId: accountId, variantId: variantId) }
}

extension Cloudflare.Path.Account.Images.V1.Variant.Flat {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageVariantFlatResponse {
        try await self.contract.accounts.images.v1.variants.flat.get(accountId: self.accountId, variantId: self.variantId)
    }
}

extension Cloudflare.Path.Account.Images {
    public struct V2: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images {
    public var v2: Cloudflare.Path.Account.Images.V2 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V2 {
    public func list(
        continuationToken: String? = nil,
        perPage: Int64? = nil,
        sortOrder: CloudflareContracts21.Accounts.Images.V2.Request.ListQuery.SortOrder? = nil,
        creator: String? = nil,
        metaFieldOperator: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImagesListResponseV2 {
        try await self.contract.accounts.images.v2.list(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Images.V2.Request.ListQuery(
                continuationToken: continuationToken,
                perPage: perPage,
                sortOrder: sortOrder,
                creator: creator,
                metaFieldOperator: metaFieldOperator
            )
        )
    }
}

extension Cloudflare.Path.Account.Images.V2 {
    public struct DirectUpload: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images.V2 {
    public var directUpload: Cloudflare.Path.Account.Images.V2.DirectUpload { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V2.DirectUpload {
    public func create(
        creator: String? = nil,
        expiry: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        id: String? = nil,
        metadata: Cloudflare.Encoded<JSON>? = nil,
        requireSignedUrls: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesImageDirectUploadResponseV2 {
        try await self.contract.accounts.images.v2.directUpload.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Images.V2.DirectUpload.Request.Create(creator: creator, expiry: expiry, id: id, metadata: metadata, requireSignedUrls: requireSignedUrls)
        )
    }
}

extension Cloudflare.Path.Account.Images.V2 {
    public struct Metadata: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images.V2 {
    public var metadata: Cloudflare.Path.Account.Images.V2.Metadata { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V2.Metadata {
    public struct Keys: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images.V2.Metadata {
    public var keys: Cloudflare.Path.Account.Images.V2.Metadata.Keys { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V2.Metadata.Keys {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ImagesMetadataKeysResponse { try await self.contract.accounts.images.v2.metadata.keys.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Images.V2 {
    public struct Sourcingkit: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images.V2 {
    public var sourcingkit: Cloudflare.Path.Account.Images.V2.Sourcingkit { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit {
    public struct Migrations: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit {
    public var migrations: Cloudflare.Path.Account.Images.V2.Sourcingkit.Migrations { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migrations {
    public func get(offset: Int64? = nil, limit: Int64? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationListResponse {
        try await self.contract.accounts.images.v2.sourcingkit.migrations.get(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.GetAccountIdQuery(offset: offset, limit: limit)
        )
    }

    public func create(
        sourceId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
        conflictBehaviour: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create.ConflictBehaviour? = nil,
        excludedContentTypes: [CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create.ExcludedContentTypes]? = nil,
        pathPrefix: String? = nil,
        rootDirectory: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationCreateResponse {
        try await self.contract.accounts.images.v2.sourcingkit.migrations.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Migrations.Request.Create(
                sourceId: sourceId,
                conflictBehaviour: conflictBehaviour,
                excludedContentTypes: excludedContentTypes,
                pathPrefix: pathPrefix,
                rootDirectory: rootDirectory
            )
        )
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit {
    public struct Sources: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit {
    public var sources: Cloudflare.Path.Account.Images.V2.Sourcingkit.Sources { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Sources {
    public func get(offset: Int64? = nil, limit: Int64? = nil, name: String? = nil) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitSourceListResponse {
        try await self.contract.accounts.images.v2.sourcingkit.sources.get(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.GetAccountIdQuery(offset: offset, limit: limit, name: name)
        )
    }

    public func create(
        bucket: String,
        name: String,
        secret: JSON,
        vendor: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.Create.Vendor,
        account: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitSourceCreateResponse {
        try await self.contract.accounts.images.v2.sourcingkit.sources.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.Request.Create(bucket: bucket, name: name, secret: secret, vendor: vendor, account: account)
        )
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Sources {
    public struct ConnectivityPrecheck: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Sources {
    public var connectivityPrecheck: Cloudflare.Path.Account.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck {
    public func create(
        bucket: String,
        secret: JSON,
        vendor: CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck.Request.Create.Vendor,
        account: String? = nil,
        region: String? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitConnectivityCheckResponse {
        try await self.contract.accounts.images.v2.sourcingkit.sources.connectivityPrecheck.create(
            accountId: self.accountId,
            CloudflareContracts21.Accounts.Images.V2.Sourcingkit.Sources.ConnectivityPrecheck.Request.Create(bucket: bucket, secret: secret, vendor: vendor, account: account, region: region)
        )
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit {
    public struct Migration: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let migrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit {
    public func migration(_ migrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration {
        .init(contract: contract, accountId: accountId, migrationId: migrationId)
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationSingleResponse {
        try await self.contract.accounts.images.v2.sourcingkit.migrations.get(accountId: self.accountId, migrationId: self.migrationId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ImagesDeletedResponse {
        try await self.contract.accounts.images.v2.sourcingkit.migrations.delete(accountId: self.accountId, migrationId: self.migrationId)
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration {
    public struct Lifecycle: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let migrationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration {
    public var lifecycle: Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration.Lifecycle { .init(contract: contract, accountId: accountId, migrationId: migrationId) }
}

extension Cloudflare.Path.Account.Images.V2.Sourcingkit.Migration.Lifecycle {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ImagesSourcingkitMigrationProgressResponse {
        try await self.contract.accounts.images.v2.sourcingkit.migrations.lifecycle.get(accountId: self.accountId, migrationId: self.migrationId)
    }
}
