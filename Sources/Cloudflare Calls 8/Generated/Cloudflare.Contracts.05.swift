public import Byte
public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_24
public import Cloudflare_Contracts_25
public import Cloudflare_Contracts_26
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_11
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Cloudflare_Types_4
public import Cloudflare_Types_8
public import Coder
public import HTTP
public import HTTP_Router_Interface
public import IETF_RFC_3339

extension Cloudflare.Path.Account {
    public struct Pcap: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let pcapId: String
    }
}

extension Cloudflare.Path.Account {
    public func pcap(_ pcapId: String) -> Cloudflare.Path.Account.Pcap { .init(contract: contract, accountId: accountId, pcapId: pcapId) }
}

extension Cloudflare.Path.Account.Pcap {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.MagicVisibilityPcapsPcapsSingleResponse {
        try await self.contract.accounts.pcaps.get(accountId: self.accountId, pcapId: self.pcapId)
    }
}

extension Cloudflare.Path.Account.Pcap {
    public struct Download: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let pcapId: String
    }
}

extension Cloudflare.Path.Account.Pcap {
    public var download: Cloudflare.Path.Account.Pcap.Download { .init(contract: contract, accountId: accountId, pcapId: pcapId) }
}

extension Cloudflare.Path.Account.Pcap.Download {
    public func get() async throws(Cloudflare.Failure) -> [Byte] { try await self.contract.accounts.pcaps.download.get(accountId: self.accountId, pcapId: self.pcapId) }
}

extension Cloudflare.Path.Account.Pcap {
    public struct Stop: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let pcapId: String
    }
}

extension Cloudflare.Path.Account.Pcap {
    public var stop: Cloudflare.Path.Account.Pcap.Stop { .init(contract: contract, accountId: accountId, pcapId: pcapId) }
}

extension Cloudflare.Path.Account.Pcap.Stop {
    public func replace() async throws(Cloudflare.Failure) { try await self.contract.accounts.pcaps.stop.replace(accountId: self.accountId, pcapId: self.pcapId) }
}

extension Cloudflare.Path.Account {
    public struct Pipeline: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let pipelineName: String
    }
}

extension Cloudflare.Path.Account {
    public func pipeline(_ pipelineName: String) -> Cloudflare.Path.Account.Pipeline { .init(contract: contract, accountId: accountId, pipelineName: pipelineName) }
}

extension Cloudflare.Path.Account.Pipeline {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.PostV4AccountsByAccountIdPipelinesDeprecatedReply {
        try await self.contract.accounts.pipelines.get(accountId: self.accountId, pipelineName: self.pipelineName)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        destination: CloudflareContracts24.Accounts.Pipelines.Request.Replace.Destination,
        name: String,
        source: [CloudflareContracts24.Accounts.Pipelines.Request.Replace.Source]
    ) async throws(Cloudflare.Failure) -> Cloudflare.PostV4AccountsByAccountIdPipelinesDeprecatedReply {
        try await self.contract.accounts.pipelines.replace(
            accountId: self.accountId,
            pipelineName: self.pipelineName,
            CloudflareContracts24.Accounts.Pipelines.Request.Replace(destination: destination, name: name, source: source)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func delete() async throws(Cloudflare.Failure) { try await self.contract.accounts.pipelines.delete(accountId: self.accountId, pipelineName: self.pipelineName) }
}

extension Cloudflare.Path.Account {
    public struct Queue: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account {
    public func queue(_ queueId: String) -> Cloudflare.Path.Account.Queue { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Reply.Get {
        try await self.contract.accounts.queues.get(accountId: self.accountId, queueId: self.queueId)
    }

    public func replace(
        consumers: [Cloudflare.MqConsumerResponse]? = nil,
        consumersTotalCount: Int64? = nil,
        createdOn: String? = nil,
        jurisdiction: CloudflareContracts25.Accounts.Queues.Request.Replace.Jurisdiction? = nil,
        modifiedOn: String? = nil,
        producers: [Cloudflare.MqProducer]? = nil,
        producersTotalCount: Int64? = nil,
        queueId: String? = nil,
        queueName: String? = nil,
        settings: CloudflareContracts25.Accounts.Queues.Request.Replace.Settings? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Reply.Replace {
        try await self.contract.accounts.queues.replace(
            accountId: self.accountId,
            queueId: self.queueId,
            CloudflareContracts25.Accounts.Queues.Request.Replace(
                consumers: consumers,
                consumersTotalCount: consumersTotalCount,
                createdOn: createdOn,
                jurisdiction: jurisdiction,
                modifiedOn: modifiedOn,
                producers: producers,
                producersTotalCount: producersTotalCount,
                queueId: queueId,
                queueName: queueName,
                settings: settings
            )
        )
    }

    public func update(
        consumers: [Cloudflare.MqConsumerResponse]? = nil,
        consumersTotalCount: Int64? = nil,
        createdOn: String? = nil,
        jurisdiction: CloudflareContracts25.Accounts.Queues.Request.Update.Jurisdiction? = nil,
        modifiedOn: String? = nil,
        producers: [Cloudflare.MqProducer]? = nil,
        producersTotalCount: Int64? = nil,
        queueId: String? = nil,
        queueName: String? = nil,
        settings: CloudflareContracts25.Accounts.Queues.Request.Update.Settings? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Reply.Update {
        try await self.contract.accounts.queues.update(
            accountId: self.accountId,
            queueId: self.queueId,
            CloudflareContracts25.Accounts.Queues.Request.Update(
                consumers: consumers,
                consumersTotalCount: consumersTotalCount,
                createdOn: createdOn,
                jurisdiction: jurisdiction,
                modifiedOn: modifiedOn,
                producers: producers,
                producersTotalCount: producersTotalCount,
                queueId: queueId,
                queueName: queueName,
                settings: settings
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MqApiV4Success { try await self.contract.accounts.queues.delete(accountId: self.accountId, queueId: self.queueId) }
}

extension Cloudflare.Path.Account.Queue {
    public struct Consumers: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.Queue {
    public var consumers: Cloudflare.Path.Account.Queue.Consumers { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue.Consumers {
    public func list() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Consumers.Reply.List {
        try await self.contract.accounts.queues.consumers.list(accountId: self.accountId, queueId: self.queueId)
    }

    public func create(_ request: Cloudflare.MqConsumerRequest) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Consumers.Reply.Create {
        try await self.contract.accounts.queues.consumers.create(accountId: self.accountId, queueId: self.queueId, request)
    }
}

extension Cloudflare.Path.Account.Queue {
    public struct Messages: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.Queue {
    public var messages: Cloudflare.Path.Account.Queue.Messages { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public func callAsFunction(
        delaySeconds: Int64? = nil,
        body: CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction.Body? = nil,
        contentType: CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction.ContentType? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Reply.CallAsFunction {
        try await self.contract.accounts.queues.messages(
            accountId: self.accountId,
            queueId: self.queueId,
            CloudflareContracts25.Accounts.Queues.Messages.RequestValues.CallAsFunction(delaySeconds: delaySeconds, body: body, contentType: contentType)
        )
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public struct Ack: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public var ack: Cloudflare.Path.Account.Queue.Messages.Ack { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue.Messages.Ack {
    public func create(acks: [Cloudflare.Acks]? = nil, retries: [Cloudflare.Retries]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Ack.Reply.Create {
        try await self.contract.accounts.queues.messages.ack.create(
            accountId: self.accountId,
            queueId: self.queueId,
            CloudflareContracts25.Accounts.Queues.Messages.Ack.Request.Create(acks: acks, retries: retries)
        )
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public var batch: Cloudflare.Path.Account.Queue.Messages.Batch { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue.Messages.Batch {
    public func create(delaySeconds: Int64? = nil, messages: [Cloudflare.MqQueueMessage]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Batch.Reply.Create {
        try await self.contract.accounts.queues.messages.batch.create(
            accountId: self.accountId,
            queueId: self.queueId,
            CloudflareContracts25.Accounts.Queues.Messages.Batch.Request.Create(delaySeconds: delaySeconds, messages: messages)
        )
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public struct Extend: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public var extend: Cloudflare.Path.Account.Queue.Messages.Extend { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue.Messages.Extend {
    public func create(extend: [Cloudflare.Acks]? = nil, visibilityTimeoutMs: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Extend.Reply.Create {
        try await self.contract.accounts.queues.messages.extend.create(
            accountId: self.accountId,
            queueId: self.queueId,
            CloudflareContracts25.Accounts.Queues.Messages.Extend.Request.Create(extend: extend, visibilityTimeoutMs: visibilityTimeoutMs)
        )
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public struct Peek: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public var peek: Cloudflare.Path.Account.Queue.Messages.Peek { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue.Messages.Peek {
    public func create(batchSize: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Peek.Reply.Create {
        try await self.contract.accounts.queues.messages.peek.create(
            accountId: self.accountId,
            queueId: self.queueId,
            CloudflareContracts25.Accounts.Queues.Messages.Peek.Request.Create(batchSize: batchSize)
        )
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public struct Preview: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public var preview: Cloudflare.Path.Account.Queue.Messages.Preview { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue.Messages.Preview {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(batchSize: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Preview.Reply.Create {
        try await self.contract.accounts.queues.messages.preview.create(
            accountId: self.accountId,
            queueId: self.queueId,
            CloudflareContracts25.Accounts.Queues.Messages.Preview.Request.Create(batchSize: batchSize)
        )
    }
}

extension Cloudflare.Path.Account.Queue.Messages.Preview {
    public struct Ack: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.Queue.Messages.Preview {
    public var ack: Cloudflare.Path.Account.Queue.Messages.Preview.Ack { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue.Messages.Preview.Ack {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        acks: [Cloudflare.Acks]? = nil,
        retries: [Cloudflare.Retries]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Reply.Create {
        try await self.contract.accounts.queues.messages.preview.ack.create(
            accountId: self.accountId,
            queueId: self.queueId,
            CloudflareContracts25.Accounts.Queues.Messages.Preview.Ack.Request.Create(acks: acks, retries: retries)
        )
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public struct Pull: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public var pull: Cloudflare.Path.Account.Queue.Messages.Pull { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue.Messages.Pull {
    public func create(batchSize: Int64? = nil, visibilityTimeoutMs: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Pull.Reply.Create {
        try await self.contract.accounts.queues.messages.pull.create(
            accountId: self.accountId,
            queueId: self.queueId,
            CloudflareContracts25.Accounts.Queues.Messages.Pull.Request.Create(batchSize: batchSize, visibilityTimeoutMs: visibilityTimeoutMs)
        )
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public struct Purge: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.Queue.Messages {
    public var purge: Cloudflare.Path.Account.Queue.Messages.Purge { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue.Messages.Purge {
    public func create(
        refs: [CloudflareContracts25.Accounts.Queues.Messages.Purge.Request.Create.Refs]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Messages.Purge.Reply.Create {
        try await self.contract.accounts.queues.messages.purge.create(accountId: self.accountId, queueId: self.queueId, CloudflareContracts25.Accounts.Queues.Messages.Purge.Request.Create(refs: refs))
    }
}

extension Cloudflare.Path.Account.Queue {
    public struct Metrics: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.Queue {
    public var metrics: Cloudflare.Path.Account.Queue.Metrics { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue.Metrics {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Metrics.Reply.Get {
        try await self.contract.accounts.queues.metrics.get(accountId: self.accountId, queueId: self.queueId)
    }

    public func getStream() async throws(Cloudflare.Failure) -> HTTP.Stream<Cloudflare.MqQueueMetrics, Cloudflare.Failure> {
        try await self.contract.accounts.queues.metrics.getStream(accountId: self.accountId, queueId: self.queueId)
    }
}

extension Cloudflare.Path.Account.Queue {
    public struct Purge: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
    }
}

extension Cloudflare.Path.Account.Queue {
    public var purge: Cloudflare.Path.Account.Queue.Purge { .init(contract: contract, accountId: accountId, queueId: queueId) }
}

extension Cloudflare.Path.Account.Queue.Purge {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Purge.Reply.Get {
        try await self.contract.accounts.queues.purge.get(accountId: self.accountId, queueId: self.queueId)
    }

    public func create(deleteMessagesPermanently: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Purge.Reply.Create {
        try await self.contract.accounts.queues.purge.create(
            accountId: self.accountId,
            queueId: self.queueId,
            CloudflareContracts25.Accounts.Queues.Purge.Request.Create(deleteMessagesPermanently: deleteMessagesPermanently)
        )
    }
}

extension Cloudflare.Path.Account.Queue {
    public struct Consumer: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let queueId: String
        package let consumerId: String
    }
}

extension Cloudflare.Path.Account.Queue {
    public func consumer(_ consumerId: String) -> Cloudflare.Path.Account.Queue.Consumer { .init(contract: contract, accountId: accountId, queueId: queueId, consumerId: consumerId) }
}

extension Cloudflare.Path.Account.Queue.Consumer {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Consumers.Reply.Get {
        try await self.contract.accounts.queues.consumers.get(accountId: self.accountId, queueId: self.queueId, consumerId: self.consumerId)
    }

    public func replace(_ request: Cloudflare.MqConsumerRequest) async throws(Cloudflare.Failure) -> CloudflareContracts25.Accounts.Queues.Consumers.Reply.Replace {
        try await self.contract.accounts.queues.consumers.replace(accountId: self.accountId, queueId: self.queueId, consumerId: self.consumerId, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.MqApiV4Success {
        try await self.contract.accounts.queues.consumers.delete(accountId: self.accountId, queueId: self.queueId, consumerId: self.consumerId)
    }
}

extension Cloudflare.Path.Account {
    public struct Receipt: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let receiptId: String
    }
}

extension Cloudflare.Path.Account {
    public func receipt(_ receiptId: String) -> Cloudflare.Path.Account.Receipt { .init(contract: contract, accountId: accountId, receiptId: receiptId) }
}

extension Cloudflare.Path.Account.Receipt {
    public struct Pdf: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let receiptId: String
    }
}

extension Cloudflare.Path.Account.Receipt {
    public var pdf: Cloudflare.Path.Account.Receipt.Pdf { .init(contract: contract, accountId: accountId, receiptId: receiptId) }
}

extension Cloudflare.Path.Account.Receipt.Pdf {
    public func get(doctype: String? = nil) async throws(Cloudflare.Failure) -> [Byte] {
        try await self.contract.accounts.receipts.pdf.get(accountId: self.accountId, receiptId: self.receiptId, CloudflareContracts25.Accounts.Receipts.Pdf.Request.GetQuery(doctype: doctype))
    }
}

extension Cloudflare.Path.Account {
    public struct Role: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let roleId: String
    }
}

extension Cloudflare.Path.Account {
    public func role(_ roleId: String) -> Cloudflare.Path.Account.Role { .init(contract: contract, accountId: accountId, roleId: roleId) }
}

extension Cloudflare.Path.Account.Role {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSingleRoleResponse { try await self.contract.accounts.roles.get(accountId: self.accountId, roleId: self.roleId) }
}

extension Cloudflare.Path.Account {
    public struct Ruleset: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetId: String
    }
}

extension Cloudflare.Path.Account {
    public func ruleset(_ rulesetId: String) -> Cloudflare.Path.Account.Ruleset { .init(contract: contract, accountId: accountId, rulesetId: rulesetId) }
}

extension Cloudflare.Path.Account.Ruleset {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Reply.Get {
        try await self.contract.accounts.rulesets.get(accountId: self.accountId, rulesetId: self.rulesetId)
    }

    public func replace(
        id: String,
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        version: String,
        dryRun: Bool? = nil,
        description: String? = nil,
        name: String? = nil,
        kind: CloudflareContracts26.Accounts.Rulesets.Request.Replace.Kind? = nil,
        phase: CloudflareContracts26.Accounts.Rulesets.Request.Replace.Phase? = nil,
        rules: [Cloudflare.RulesetsRequestRule]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Reply.Replace {
        try await self.contract.accounts.rulesets.replace(
            accountId: self.accountId,
            rulesetId: self.rulesetId,
            CloudflareContracts26.Accounts.Rulesets.Request.ReplaceQuery(dryRun: dryRun),
            CloudflareContracts26.Accounts.Rulesets.Request.Replace(id: id, lastUpdated: lastUpdated, version: version, description: description, name: name, kind: kind, phase: phase, rules: rules)
        )
    }

    public func delete(dryRun: Bool? = nil) async throws(Cloudflare.Failure) {
        try await self.contract.accounts.rulesets.delete(accountId: self.accountId, rulesetId: self.rulesetId, CloudflareContracts26.Accounts.Rulesets.Request.DeleteQuery(dryRun: dryRun))
    }
}

extension Cloudflare.Path.Account.Ruleset {
    public struct Rules: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let rulesetId: String
    }
}

extension Cloudflare.Path.Account.Ruleset {
    public var rules: Cloudflare.Path.Account.Ruleset.Rules { .init(contract: contract, accountId: accountId, rulesetId: rulesetId) }
}

extension Cloudflare.Path.Account.Ruleset.Rules {
    public func create(
        lastUpdated: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        version: String,
        dryRun: Bool? = nil,
        position: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Position? = nil,
        action: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.Action? = nil,
        actionParameters: CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create.ActionParameters? = nil,
        categories: [String]? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        exposedCredentialCheck: Cloudflare.RulesetsRuleExposedCredentialCheck? = nil,
        expression: String? = nil,
        id: String? = nil,
        logging: Cloudflare.RulesetsRuleLogging? = nil,
        ratelimit: Cloudflare.RulesetsRuleRatelimit? = nil,
        ref: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts26.Accounts.Rulesets.Rules.Reply.Create {
        try await self.contract.accounts.rulesets.rules.create(
            accountId: self.accountId,
            rulesetId: self.rulesetId,
            CloudflareContracts26.Accounts.Rulesets.Rules.Request.CreateQuery(dryRun: dryRun),
            CloudflareContracts26.Accounts.Rulesets.Rules.Request.Create(
                lastUpdated: lastUpdated,
                version: version,
                position: position,
                action: action,
                actionParameters: actionParameters,
                categories: categories,
                description: description,
                enabled: enabled,
                exposedCredentialCheck: exposedCredentialCheck,
                expression: expression,
                id: id,
                logging: logging,
                ratelimit: ratelimit,
                ref: ref
            )
        )
    }
}
