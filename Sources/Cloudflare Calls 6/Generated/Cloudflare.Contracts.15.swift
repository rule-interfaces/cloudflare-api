public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_25
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_3
public import Cloudflare_Types_8
public import HTTP
public import HTTP_Router_Reply

extension Cloudflare.Path.Account.R2.Bucket {
    public struct Cors: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public var cors: Cloudflare.Path.Account.R2.Bucket.Cors { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2.Bucket.Cors {
    public func get(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Cors.Request.GetHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Cors.Reply.Get {
        try await self.contract.accounts.r2.buckets.cors.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Cors.Request.GetHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func replace(
        rules: [Cloudflare.R2CorsRule]? = nil,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Cors.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Cors.Reply.Replace {
        try await self.contract.accounts.r2.buckets.cors.replace(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Cors.Request.ReplaceHeaders(cfR2Jurisdiction: cfR2Jurisdiction),
            CloudflareContracts25.Accounts.R2.Buckets.Cors.Request.Replace(rules: rules)
        )
    }

    public func delete(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Cors.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Cors.Reply.Delete {
        try await self.contract.accounts.r2.buckets.cors.delete(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Cors.Request.DeleteHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public struct CustomDomains: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public var customDomains: Cloudflare.Path.Account.R2.Bucket.CustomDomains { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2.Bucket.CustomDomains {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Request.GetHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Reply.Get {
        try await self.contract.accounts.r2.buckets.customDomains.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Request.GetHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        domain: String,
        zoneId: String,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Request.CreateHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Reply.Create {
        try await self.contract.accounts.r2.buckets.customDomains.create(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Request.CreateHeaders(cfR2Jurisdiction: cfR2Jurisdiction),
            CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Request.Create(domain: domain, zoneId: zoneId)
        )
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public struct Domains: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public var domains: Cloudflare.Path.Account.R2.Bucket.Domains { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2.Bucket.Domains {
    public struct Custom: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket.Domains {
    public var custom: Cloudflare.Path.Account.R2.Bucket.Domains.Custom { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2.Bucket.Domains.Custom {
    public func get(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameHeaders {
        try await self.contract.accounts.r2.buckets.domains.custom.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func create(
        domain: String,
        enabled: Bool,
        zoneId: String,
        ciphers: [String]? = nil,
        minTls: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Create.MinTLS? = nil,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.CreateHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Create {
        try await self.contract.accounts.r2.buckets.domains.custom.create(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.CreateHeaders(cfR2Jurisdiction: cfR2Jurisdiction),
            CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Create(domain: domain, enabled: enabled, zoneId: zoneId, ciphers: ciphers, minTls: minTls)
        )
    }
}

extension Cloudflare.Path.Account.R2.Bucket.Domains {
    public struct Managed: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket.Domains {
    public var managed: Cloudflare.Path.Account.R2.Bucket.Domains.Managed { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2.Bucket.Domains.Managed {
    public func get(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.GetHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Get {
        try await self.contract.accounts.r2.buckets.domains.managed.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.GetHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func replace(
        enabled: Bool,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Reply.Replace {
        try await self.contract.accounts.r2.buckets.domains.managed.replace(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.ReplaceHeaders(cfR2Jurisdiction: cfR2Jurisdiction),
            CloudflareContracts25.Accounts.R2.Buckets.Domains.Managed.Request.Replace(enabled: enabled)
        )
    }
}

extension Cloudflare.Path.Account.R2.Bucket.Domains {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let domain: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket.Domains {
    public func domain(_ domain: String) -> Cloudflare.Path.Account.R2.Bucket.Domains.Domain { .init(contract: contract, accountId: accountId, bucketName: bucketName, domain: domain) }
}

extension Cloudflare.Path.Account.R2.Bucket.Domains.Domain {
    public func get(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameDomainHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.GetAccountIdBucketNameDomain {
        try await self.contract.accounts.r2.buckets.domains.custom.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            domain: self.domain,
            CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.GetAccountIdBucketNameDomainHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func replace(
        ciphers: [String]? = nil,
        enabled: Bool? = nil,
        minTls: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Replace.MinTLS? = nil,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Replace {
        try await self.contract.accounts.r2.buckets.domains.custom.replace(
            accountId: self.accountId,
            bucketName: self.bucketName,
            domain: self.domain,
            CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.ReplaceHeaders(cfR2Jurisdiction: cfR2Jurisdiction),
            CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.Replace(ciphers: ciphers, enabled: enabled, minTls: minTls)
        )
    }

    public func delete(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Reply.Delete {
        try await self.contract.accounts.r2.buckets.domains.custom.delete(
            accountId: self.accountId,
            bucketName: self.bucketName,
            domain: self.domain,
            CloudflareContracts25.Accounts.R2.Buckets.Domains.Custom.Request.DeleteHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public struct Jobs: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public var jobs: Cloudflare.Path.Account.R2.Bucket.Jobs { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2.Bucket.Jobs {
    public func get(
        jobType: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery.JobType? = nil,
        status: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery.Status? = nil,
        maxKeys: Int64? = nil,
        continuationToken: String? = nil,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQueryHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameQuery {
        try await self.contract.accounts.r2.buckets.jobs.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQuery(jobType: jobType, status: status, maxKeys: maxKeys, continuationToken: continuationToken),
            CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameQueryHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func create(
        _ headers: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateHeaders,
        _ request: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.CreateBody
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.Create {
        try await self.contract.accounts.r2.buckets.jobs.create(accountId: self.accountId, bucketName: self.bucketName, headers, request)
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public struct Lifecycle: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public var lifecycle: Cloudflare.Path.Account.R2.Bucket.Lifecycle { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2.Bucket.Lifecycle {
    public func get(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.GetHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Get {
        try await self.contract.accounts.r2.buckets.lifecycle.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.GetHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func replace(
        rules: [Cloudflare.R2LifecycleRule]? = nil,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Reply.Replace {
        try await self.contract.accounts.r2.buckets.lifecycle.replace(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.ReplaceHeaders(cfR2Jurisdiction: cfR2Jurisdiction),
            CloudflareContracts25.Accounts.R2.Buckets.Lifecycle.Request.Replace(rules: rules)
        )
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public struct LocalUploads: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public var localUploads: Cloudflare.Path.Account.R2.Bucket.LocalUploads { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2.Bucket.LocalUploads {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Get {
        try await self.contract.accounts.r2.buckets.localUploads.get(accountId: self.accountId, bucketName: self.bucketName)
    }

    public func replace(enabled: Bool) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Reply.Replace {
        try await self.contract.accounts.r2.buckets.localUploads.replace(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.LocalUploads.Request.Replace(enabled: enabled)
        )
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public struct Lock: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public var lock: Cloudflare.Path.Account.R2.Bucket.Lock { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2.Bucket.Lock {
    public func get(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lock.Request.GetHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Lock.Reply.Get {
        try await self.contract.accounts.r2.buckets.lock.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Lock.Request.GetHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func replace(
        rules: [Cloudflare.R2BucketLockRule]? = nil,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lock.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Lock.Reply.Replace {
        try await self.contract.accounts.r2.buckets.lock.replace(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Lock.Request.ReplaceHeaders(cfR2Jurisdiction: cfR2Jurisdiction),
            CloudflareContracts25.Accounts.R2.Buckets.Lock.Request.Replace(rules: rules)
        )
    }

    public func delete(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Lock.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Lock.Reply.Delete {
        try await self.contract.accounts.r2.buckets.lock.delete(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Lock.Request.DeleteHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public struct Objects: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public var objects: Cloudflare.Path.Account.R2.Bucket.Objects { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2.Bucket.Objects {
    public func list(
        perPage: Int64? = nil,
        prefix: String? = nil,
        delimiter: String? = nil,
        cursor: String? = nil,
        startAfter: String? = nil,
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.List {
        try await self.contract.accounts.r2.buckets.objects.list(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListQuery(perPage: perPage, prefix: prefix, delimiter: delimiter, cursor: cursor, startAfter: startAfter),
            CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ListHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func delete(
        _ query: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQuery,
        _ headers: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameQueryHeaders,
        _ request: [String]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameQuery {
        try await self.contract.accounts.r2.buckets.objects.delete(accountId: self.accountId, bucketName: self.bucketName, query, headers, request)
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public struct Sippy: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public var sippy: Cloudflare.Path.Account.R2.Bucket.Sippy { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.R2.Bucket.Sippy {
    public func get(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.GetHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Get {
        try await self.contract.accounts.r2.buckets.sippy.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.GetHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func replace(
        _ headers: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceHeaders,
        _ request: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.ReplaceBody
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Replace {
        try await self.contract.accounts.r2.buckets.sippy.replace(accountId: self.accountId, bucketName: self.bucketName, headers, request)
    }

    public func delete(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Sippy.Reply.Delete {
        try await self.contract.accounts.r2.buckets.sippy.delete(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts25.Accounts.R2.Buckets.Sippy.Request.DeleteHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public struct Domain: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let domain: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public func domain(_ domain: String) -> Cloudflare.Path.Account.R2.Bucket.Domain { .init(contract: contract, accountId: accountId, bucketName: bucketName, domain: domain) }
}

extension Cloudflare.Path.Account.R2.Bucket.Domain {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Reply.Delete {
        try await self.contract.accounts.r2.buckets.customDomains.delete(
            accountId: self.accountId,
            bucketName: self.bucketName,
            domain: self.domain,
            CloudflareContracts25.Accounts.R2.Buckets.CustomDomains.Request.DeleteHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public struct Job: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let jobId: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public func job(_ jobId: String) -> Cloudflare.Path.Account.R2.Bucket.Job { .init(contract: contract, accountId: accountId, bucketName: bucketName, jobId: jobId) }
}

extension Cloudflare.Path.Account.R2.Bucket.Job {
    public func get(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameJobIdHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Jobs.Reply.GetAccountIdBucketNameJobId {
        try await self.contract.accounts.r2.buckets.jobs.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            jobId: self.jobId,
            CloudflareContracts25.Accounts.R2.Buckets.Jobs.Request.GetAccountIdBucketNameJobIdHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public struct Object: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let objectKey: String
    }
}

extension Cloudflare.Path.Account.R2.Bucket {
    public func object(_ objectKey: String) -> Cloudflare.Path.Account.R2.Bucket.Object { .init(contract: contract, accountId: accountId, bucketName: bucketName, objectKey: objectKey) }
}

extension Cloudflare.Path.Account.R2.Bucket.Object {
    public func get(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders.Values.CfR2Jurisdiction? = nil,
        ifNoneMatch: String? = nil,
        ifModifiedSince: String? = nil
    ) async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.r2.buckets.objects.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            objectKey: self.objectKey,
            CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders(cfR2Jurisdiction: cfR2Jurisdiction, ifNoneMatch: ifNoneMatch, ifModifiedSince: ifModifiedSince)
        ).body
    }

    public func replace(
        _ headers: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.ReplaceHeaders,
        _ request: [Byte]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.Replace {
        try await self.contract.accounts.r2.buckets.objects.replace(accountId: self.accountId, bucketName: self.bucketName, objectKey: self.objectKey, headers, request)
    }

    public func delete(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameObjectKeyHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.DeleteAccountIdBucketNameObjectKey {
        try await self.contract.accounts.r2.buckets.objects.delete(
            accountId: self.accountId,
            bucketName: self.bucketName,
            objectKey: self.objectKey,
            CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.DeleteAccountIdBucketNameObjectKeyHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func getReply(
        cfR2Jurisdiction: CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders.Values.CfR2Jurisdiction? = nil,
        ifNoneMatch: String? = nil,
        ifModifiedSince: String? = nil
    ) async throws(Cloudflare.Failure) -> HTTP.Reply.Message<CloudflareContracts25.Accounts.R2.Buckets.Objects.Reply.GetHeaders, [Byte]> {
        try await self.contract.accounts.r2.buckets.objects.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            objectKey: self.objectKey,
            CloudflareContracts25.Accounts.R2.Buckets.Objects.Request.GetHeaders(cfR2Jurisdiction: cfR2Jurisdiction, ifNoneMatch: ifNoneMatch, ifModifiedSince: ifModifiedSince)
        )
    }
}
