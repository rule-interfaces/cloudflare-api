public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_19
import Cloudflare_Contracts_47
import Cloudflare_Contracts_48
public import Cloudflare_Contracts_6
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_7
public import Cloudflare_Types_8
public import Coder
public import Email
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep {
    public struct ActionLog: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let investigateId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep {
    public var actionLog: Cloudflare.Path.Account.EmailSecurity.InvestigateStep.ActionLog { .init(contract: contract, accountId: accountId, investigateId: investigateId) }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep.ActionLog {
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Reply.List {
        try await self.contract.accounts.emailSecurity.investigate.actionLog.list(
            accountId: self.accountId,
            investigateId: self.investigateId,
            CloudflareContracts6.Accounts.EmailSecurity.Investigate.ActionLog.Request.ListQuery(page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep {
    public struct Detections: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let investigateId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep {
    public var detections: Cloudflare.Path.Account.EmailSecurity.InvestigateStep.Detections { .init(contract: contract, accountId: accountId, investigateId: investigateId) }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep.Detections {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Detections.Reply.Get {
        try await self.contract.accounts.emailSecurity.investigate.detections.get(accountId: self.accountId, investigateId: self.investigateId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep {
    public struct Raw: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let investigateId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep {
    public var raw: Cloudflare.Path.Account.EmailSecurity.InvestigateStep.Raw { .init(contract: contract, accountId: accountId, investigateId: investigateId) }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep.Raw {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Raw.Reply.Get {
        try await self.contract.accounts.emailSecurity.investigate.raw.get(accountId: self.accountId, investigateId: self.investigateId)
    }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep {
    public struct Trace: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let investigateId: String
    }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep {
    public var trace: Cloudflare.Path.Account.EmailSecurity.InvestigateStep.Trace { .init(contract: contract, accountId: accountId, investigateId: investigateId) }
}

extension Cloudflare.Path.Account.EmailSecurity.InvestigateStep.Trace {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts6.Accounts.EmailSecurity.Investigate.Trace.Reply.Get {
        try await self.contract.accounts.emailSecurity.investigate.trace.get(accountId: self.accountId, investigateId: self.investigateId)
    }
}

extension Cloudflare.Path.Account {
    public struct Email: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var email: Cloudflare.Path.Account.Email { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email {
    public struct Routing: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Email {
    public var routing: Cloudflare.Path.Account.Email.Routing { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email.Routing {
    public struct Addresses: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Email.Routing {
    public var addresses: Cloudflare.Path.Account.Email.Routing.Addresses { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email.Routing.Addresses {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        direction: CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.ListQuery.Direction? = nil,
        verified: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.EmailDestinationAddressesResponseCollection {
        try await self.contract.accounts.email.routing.addresses.list(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.ListQuery(page: page, perPage: perPage, direction: direction, verified: verified)
        )
    }

    public func create(email: String) async throws(Cloudflare.Failure) -> Cloudflare.EmailDestinationAddressResponseSingle {
        try await self.contract.accounts.email.routing.addresses.create(accountId: self.accountId, CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.Create(email: email))
    }
}

extension Cloudflare.Path.Account.Email.Routing {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Email.Routing {
    public var rules: Cloudflare.Path.Account.Email.Routing.Rules { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email.Routing.Rules {
    public func list(page: Int64? = nil, perPage: Int64? = nil, enabled: Bool? = nil) async throws(Cloudflare.Failure) -> Cloudflare.EmailAccountRulesResponseCollection {
        try await self.contract.accounts.email.routing.rules.list(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Email.Routing.Rules.Request.ListQuery(page: page, perPage: perPage, enabled: enabled)
        )
    }
}

extension Cloudflare.Path.Account.Email.Routing.Rules {
    public struct Plan: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Email.Routing.Rules {
    public var plan: Cloudflare.Path.Account.Email.Routing.Rules.Plan { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email.Routing.Rules.Plan {
    public func create(
        ownerWorkerTag: String,
        catchAllRules: [Cloudflare.EmailAccountRulesPlanCatchAllEntry]? = nil,
        rules: [Cloudflare.EmailAccountRulesPlanRule]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.EmailAccountRulesPlanResponseSingle {
        try await self.contract.accounts.email.routing.rules.plan.create(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Email.Routing.Rules.Plan.Request.Create(ownerWorkerTag: ownerWorkerTag, catchAllRules: catchAllRules, rules: rules)
        )
    }
}

extension Cloudflare.Path.Account.Email.Routing {
    public struct DestinationAddress: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let destinationAddressIdentifier: String
    }
}

extension Cloudflare.Path.Account.Email.Routing {
    public func destinationAddress(_ destinationAddressIdentifier: String) -> Cloudflare.Path.Account.Email.Routing.DestinationAddress {
        .init(contract: contract, accountId: accountId, destinationAddressIdentifier: destinationAddressIdentifier)
    }
}

extension Cloudflare.Path.Account.Email.Routing.DestinationAddress {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.EmailDestinationAddressResponseSingle {
        try await self.contract.accounts.email.routing.addresses.get(accountId: self.accountId, destinationAddressIdentifier: self.destinationAddressIdentifier)
    }

    public func update(status: CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.Update.Status) async throws(Cloudflare.Failure) -> Cloudflare.EmailDestinationAddressResponseSingle {
        try await self.contract.accounts.email.routing.addresses.update(
            accountId: self.accountId,
            destinationAddressIdentifier: self.destinationAddressIdentifier,
            CloudflareContracts19.Accounts.Email.Routing.Addresses.Request.Update(status: status)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.EmailDestinationAddressResponseSingle {
        try await self.contract.accounts.email.routing.addresses.delete(accountId: self.accountId, destinationAddressIdentifier: self.destinationAddressIdentifier)
    }
}

extension Cloudflare.Path.Account.Email {
    public struct Sending: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Email {
    public var sending: Cloudflare.Path.Account.Email.Sending { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email.Sending {
    public struct Limits: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Email.Sending {
    public var limits: Cloudflare.Path.Account.Email.Sending.Limits { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email.Sending.Limits {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingLimitsResponseSingle { try await self.contract.accounts.email.sending.limits.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Email.Sending {
    public struct Messages: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Email.Sending {
    public var messages: Cloudflare.Path.Account.Email.Sending.Messages { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email.Sending {
    public struct Reputation: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Email.Sending {
    public var reputation: Cloudflare.Path.Account.Email.Sending.Reputation { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email.Sending.Reputation {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingReputationResponseSingle { try await self.contract.accounts.email.sending.reputation.get(accountId: self.accountId) }
}

extension Cloudflare.Path.Account.Email.Sending {
    public struct Send: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Email.Sending {
    public var send: Cloudflare.Path.Account.Email.Sending.Send { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email.Sending.Send {
    public func create(
        from: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.From,
        subject: String,
        attachments: [CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Attachments]? = nil,
        bcc: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Bcc? = nil,
        cc: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.Cc? = nil,
        headers: [String: String]? = nil,
        html: String? = nil,
        replyTo: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.ReplyTo? = nil,
        text: String? = nil,
        to: CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create.To? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingAccountSendBuilderReply {
        try await self.contract.accounts.email.sending.send.create(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Email.Sending.Send.Request.Create(
                from: from,
                subject: subject,
                attachments: attachments,
                bcc: bcc,
                cc: cc,
                headers: headers,
                html: html,
                replyTo: replyTo,
                text: text,
                to: to
            )
        )
    }
}

extension Cloudflare.Path.Account.Email.Sending {
    public struct SendRaw: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Email.Sending {
    public var sendRaw: Cloudflare.Path.Account.Email.Sending.SendRaw { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email.Sending.SendRaw {
    public func create(from: String, mimeMessage: String, recipients: [String]) async throws(Cloudflare.Failure) -> Cloudflare.EmailSendingAccountSendBuilderReply {
        try await self.contract.accounts.email.sending.sendRaw.create(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Email.Sending.SendRaw.Request.Create(from: from, mimeMessage: mimeMessage, recipients: recipients)
        )
    }
}

extension Cloudflare.Path.Account.Email.Sending {
    public struct Suppressions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Email.Sending {
    public var suppressions: Cloudflare.Path.Account.Email.Sending.Suppressions { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email.Sending.Suppressions {
    public func list(
        perPage: Int64? = nil,
        cursor: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        search: String? = nil,
        reason: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery.Reason? = nil,
        scopeType: CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery.ScopeType? = nil,
        scopeValue: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Email.Sending.Suppressions.Reply.List {
        try await self.contract.accounts.email.sending.suppressions.list(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.ListQuery(
                perPage: perPage,
                cursor: cursor,
                email: email,
                search: search,
                reason: reason,
                scopeType: scopeType,
                scopeValue: scopeValue
            )
        )
    }

    public func create(
        email: Coder::Coder.Text<Email::Email.Address>,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        note: String? = nil,
        scope: Cloudflare.Scope? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostPublicCreateSendingSuppressionReply {
        try await self.contract.accounts.email.sending.suppressions.create(
            accountId: self.accountId,
            CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.Create(email: email, expiresAt: expiresAt, note: note, scope: scope)
        )
    }
}

extension Cloudflare.Path.Account.Email.Sending.Suppressions {
    public struct Bulk: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.Email.Sending.Suppressions {
    public var bulk: Cloudflare.Path.Account.Email.Sending.Suppressions.Bulk { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Email.Sending.Suppressions.Bulk {
    public func create(
        items: [CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Request.Create.Items]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Reply.Create {
        try await self.contract.accounts.email.sending.suppressions.bulk.create(accountId: self.accountId, CloudflareContracts19.Accounts.Email.Sending.Suppressions.Bulk.Request.Create(items: items))
    }
}

extension Cloudflare.Path.Account.Email.Sending {
    public struct Message: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let messageId: String
    }
}

extension Cloudflare.Path.Account.Email.Sending {
    public func message(_ messageId: String) -> Cloudflare.Path.Account.Email.Sending.Message { .init(contract: contract, accountId: accountId, messageId: messageId) }
}

extension Cloudflare.Path.Account.Email.Sending.Message {
    public func get() async throws(Cloudflare.Failure) -> [Byte] { try await self.contract.accounts.email.sending.messages.get(accountId: self.accountId, messageId: self.messageId) }
}

extension Cloudflare.Path.Account.Email.Sending {
    public struct Suppression: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let suppressionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Email.Sending {
    public func suppression(_ suppressionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Email.Sending.Suppression {
        .init(contract: contract, accountId: accountId, suppressionId: suppressionId)
    }
}

extension Cloudflare.Path.Account.Email.Sending.Suppression {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.GetPublicGetSendingSuppressionReply {
        try await self.contract.accounts.email.sending.suppressions.get(accountId: self.accountId, suppressionId: self.suppressionId)
    }

    public func update(
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        note: String? = nil,
        scope: JSON? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.GetPublicGetSendingSuppressionReply {
        try await self.contract.accounts.email.sending.suppressions.update(
            accountId: self.accountId,
            suppressionId: self.suppressionId,
            CloudflareContracts19.Accounts.Email.Sending.Suppressions.Request.Update(expiresAt: expiresAt, note: note, scope: scope)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.PostPublicCreateSendingSuppressionReply {
        try await self.contract.accounts.email.sending.suppressions.delete(accountId: self.accountId, suppressionId: self.suppressionId)
    }
}

extension Cloudflare.Path.Account {
    public struct Entitlements: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var entitlements: Cloudflare.Path.Account.Entitlements { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.Entitlements {
    public func list() async throws(Cloudflare.Failure) -> Cloudflare.EntitlementsEntitlementsResponse? { try await self.contract.accounts.entitlements.list(accountId: self.accountId).body }

    public func listReply() async throws(Cloudflare.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, Cloudflare.EntitlementsEntitlementsResponse?> {
        try await self.contract.accounts.entitlements.list(accountId: self.accountId)
    }
}

extension Cloudflare.Path.Account {
    public struct EventNotifications: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account {
    public var eventNotifications: Cloudflare.Path.Account.EventNotifications { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EventNotifications {
    public struct R2: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
    }
}

extension Cloudflare.Path.Account.EventNotifications {
    public var r2: Cloudflare.Path.Account.EventNotifications.R2 { .init(contract: contract, accountId: accountId) }
}

extension Cloudflare.Path.Account.EventNotifications {
    public struct Bucket: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.EventNotifications {
    public func bucket(_ bucketName: String) -> Cloudflare.Path.Account.EventNotifications.Bucket { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.EventNotifications.Bucket {
    public struct Configuration: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.EventNotifications.Bucket {
    public var configuration: Cloudflare.Path.Account.EventNotifications.Bucket.Configuration { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.EventNotifications.Bucket.Configuration {
    public func get(
        cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request.GetHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Reply.Get {
        try await self.contract.accounts.eventNotifications.r2.configuration.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Request.GetHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }
}

extension Cloudflare.Path.Account.EventNotifications.Bucket.Configuration {
    public struct Queues: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
    }
}

extension Cloudflare.Path.Account.EventNotifications.Bucket.Configuration {
    public var queues: Cloudflare.Path.Account.EventNotifications.Bucket.Configuration.Queues { .init(contract: contract, accountId: accountId, bucketName: bucketName) }
}

extension Cloudflare.Path.Account.EventNotifications.Bucket.Configuration {
    public struct Queue: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let bucketName: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.EventNotifications.Bucket.Configuration {
    public func queue(_ queueId: String) -> Cloudflare.Path.Account.EventNotifications.Bucket.Configuration.Queue {
        .init(contract: contract, accountId: accountId, bucketName: bucketName, queueId: queueId)
    }
}

extension Cloudflare.Path.Account.EventNotifications.Bucket.Configuration.Queue {
    public func get(
        cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.GetHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Get {
        try await self.contract.accounts.eventNotifications.r2.configuration.queues.get(
            accountId: self.accountId,
            bucketName: self.bucketName,
            queueId: self.queueId,
            CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.GetHeaders(cfR2Jurisdiction: cfR2Jurisdiction)
        )
    }

    public func replace(
        rules: [Cloudflare.R2Rule],
        cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.ReplaceHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Replace {
        try await self.contract.accounts.eventNotifications.r2.configuration.queues.replace(
            accountId: self.accountId,
            bucketName: self.bucketName,
            queueId: self.queueId,
            CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.ReplaceHeaders(cfR2Jurisdiction: cfR2Jurisdiction),
            CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.Replace(rules: rules)
        )
    }

    public func delete(
        ruleIds: [String]? = nil,
        cfR2Jurisdiction: CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.DeleteHeaders.Values.CfR2Jurisdiction? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Reply.Delete {
        try await self.contract.accounts.eventNotifications.r2.configuration.queues.delete(
            accountId: self.accountId,
            bucketName: self.bucketName,
            queueId: self.queueId,
            CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.DeleteHeaders(cfR2Jurisdiction: cfR2Jurisdiction),
            CloudflareContracts19.Accounts.EventNotifications.R2.Configuration.Queues.Request.Delete(ruleIds: ruleIds)
        )
    }
}
