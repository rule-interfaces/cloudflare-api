public import Cloudflare_Calls_1
public import Cloudflare_Calls_2
public import Cloudflare_Contracts_29
public import Cloudflare_Contracts_30
public import Cloudflare_Contracts_43
import Cloudflare_Contracts_48
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_11
public import Cloudflare_Types_12
public import Cloudflare_Types_13
public import Cloudflare_Types_2
public import Cloudflare_Types_3
public import Cloudflare_Types_5
public import Cloudflare_Types_9
public import Coder
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON

extension Cloudflare.Path.Account.Token {
    public struct Value: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let tokenId: String
    }
}

extension Cloudflare.Path.Account.Token {
    public var value: Cloudflare.Path.Account.Token.Value { .init(contract: contract, accountId: accountId, tokenId: tokenId) }
}

extension Cloudflare.Path.Account.Token.Value {
    public func replace() async throws(Cloudflare.Failure) -> Cloudflare.IamResponseSingleValue {
        try await self.contract.accounts.tokens.value.replace(accountId: self.accountId, tokenId: self.tokenId)
    }
}

extension Cloudflare.Path.Account {
    public struct Script: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let scriptName: String
    }
}

extension Cloudflare.Path.Account {
    public func script(_ scriptName: String) -> Cloudflare.Path.Account.Script { .init(contract: contract, accountId: accountId, scriptName: scriptName) }
}

extension Cloudflare.Path.Account.Script {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.WorGetScriptTriggersReply {
        try await self.contract.accounts.triggers.get(accountId: self.accountId, scriptName: self.scriptName)
    }

    public func replace(_ request: [Cloudflare.Triggers]) async throws(Cloudflare.Failure) -> Cloudflare.WorGetScriptTriggersReply {
        try await self.contract.accounts.triggers.replace(accountId: self.accountId, scriptName: self.scriptName, request)
    }

    public func update(_ request: [Cloudflare.Triggers]) async throws(Cloudflare.Failure) -> Cloudflare.WorGetScriptTriggersReply {
        try await self.contract.accounts.triggers.update(accountId: self.accountId, scriptName: self.scriptName, request)
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts29.Accounts.Triggers.Reply.Delete {
        try await self.contract.accounts.triggers.delete(accountId: self.accountId, scriptName: self.scriptName)
    }
}

extension Cloudflare.Path.Account {
    public struct Workflow: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
    }
}

extension Cloudflare.Path.Account {
    public func workflow(_ workflowName: String) -> Cloudflare.Path.Account.Workflow { .init(contract: contract, accountId: accountId, workflowName: workflowName) }
}

extension Cloudflare.Path.Account.Workflow {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Reply.Get {
        try await self.contract.accounts.workflows.get(accountId: self.accountId, workflowName: self.workflowName)
    }

    public func replace(
        className: String,
        scriptName: String,
        concurrency: Cloudflare.Concurrency? = nil,
        defaultRetention: Cloudflare.DefaultRetention2? = nil,
        jurisdiction: CloudflareContracts30.Accounts.Workflows.Request.Replace.Jurisdiction? = nil,
        limits: Cloudflare.Limits3? = nil,
        schedules: [CloudflareContracts30.Accounts.Workflows.Request.Replace.Schedules]? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Reply.Replace {
        try await self.contract.accounts.workflows.replace(
            accountId: self.accountId,
            workflowName: self.workflowName,
            CloudflareContracts30.Accounts.Workflows.Request.Replace(
                className: className,
                scriptName: scriptName,
                concurrency: concurrency,
                defaultRetention: defaultRetention,
                jurisdiction: jurisdiction,
                limits: limits,
                schedules: schedules
            )
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WorDeleteConcurrencyKeyReply {
        try await self.contract.accounts.workflows.delete(accountId: self.accountId, workflowName: self.workflowName)
    }
}

extension Cloudflare.Path.Account.Workflow {
    public struct Instances: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
    }
}

extension Cloudflare.Path.Account.Workflow {
    public var instances: Cloudflare.Path.Account.Workflow.Instances { .init(contract: contract, accountId: accountId, workflowName: workflowName) }
}

extension Cloudflare.Path.Account.Workflow.Instances {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        cursor: String? = nil,
        direction: CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery.Direction? = nil,
        status: CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery.Status? = nil,
        dateStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        dateEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Reply.List {
        try await self.contract.accounts.workflows.instances.list(
            accountId: self.accountId,
            workflowName: self.workflowName,
            CloudflareContracts30.Accounts.Workflows.Instances.Request.ListQuery(
                page: page,
                perPage: perPage,
                cursor: cursor,
                direction: direction,
                status: status,
                dateStart: dateStart,
                dateEnd: dateEnd
            )
        )
    }

    public func create(
        instanceId: String? = nil,
        instanceRetention: Cloudflare.InstanceRetention? = nil,
        locationHint: CloudflareContracts30.Accounts.Workflows.Instances.Request.Create.LocationHint? = nil,
        params: String? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Reply.Create {
        try await self.contract.accounts.workflows.instances.create(
            accountId: self.accountId,
            workflowName: self.workflowName,
            CloudflareContracts30.Accounts.Workflows.Instances.Request.Create(instanceId: instanceId, instanceRetention: instanceRetention, locationHint: locationHint, params: params)
        )
    }
}

extension Cloudflare.Path.Account.Workflow.Instances {
    public struct Batch: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
    }
}

extension Cloudflare.Path.Account.Workflow.Instances {
    public var batch: Cloudflare.Path.Account.Workflow.Instances.Batch { .init(contract: contract, accountId: accountId, workflowName: workflowName) }
}

extension Cloudflare.Path.Account.Workflow.Instances.Batch {
    public func create(
        _ request: [CloudflareContracts30.Accounts.Workflows.Instances.Batch.Request.CreateBody]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Batch.Reply.Create {
        try await self.contract.accounts.workflows.instances.batch.create(accountId: self.accountId, workflowName: self.workflowName, request)
    }
}

extension Cloudflare.Path.Account.Workflow.Instances.Batch {
    public struct Delete: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
    }
}

extension Cloudflare.Path.Account.Workflow.Instances.Batch {
    public var delete: Cloudflare.Path.Account.Workflow.Instances.Batch.Delete { .init(contract: contract, accountId: accountId, workflowName: workflowName) }
}

extension Cloudflare.Path.Account.Workflow.Instances.Batch.Delete {
    public func create(instances: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Reply.Create {
        try await self.contract.accounts.workflows.instances.batch.delete.create(
            accountId: self.accountId,
            workflowName: self.workflowName,
            CloudflareContracts30.Accounts.Workflows.Instances.Batch.Delete.Request.Create(instances: instances)
        )
    }
}

extension Cloudflare.Path.Account.Workflow.Instances.Batch {
    public struct Terminate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
    }
}

extension Cloudflare.Path.Account.Workflow.Instances.Batch {
    public var terminate: Cloudflare.Path.Account.Workflow.Instances.Batch.Terminate { .init(contract: contract, accountId: accountId, workflowName: workflowName) }
}

extension Cloudflare.Path.Account.Workflow.Instances.Batch.Terminate {
    public func create(_ request: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Batch.Terminate.Reply.Create {
        try await self.contract.accounts.workflows.instances.batch.terminate.create(accountId: self.accountId, workflowName: self.workflowName, request)
    }
}

extension Cloudflare.Path.Account.Workflow.Instances {
    public struct Terminate: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
    }
}

extension Cloudflare.Path.Account.Workflow.Instances {
    public var terminate: Cloudflare.Path.Account.Workflow.Instances.Terminate { .init(contract: contract, accountId: accountId, workflowName: workflowName) }
}

extension Cloudflare.Path.Account.Workflow.Instances.Terminate {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Terminate.Reply.Get {
        try await self.contract.accounts.workflows.instances.terminate.get(accountId: self.accountId, workflowName: self.workflowName)
    }
}

extension Cloudflare.Path.Account.Workflow {
    public struct Versions: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
    }
}

extension Cloudflare.Path.Account.Workflow {
    public var versions: Cloudflare.Path.Account.Workflow.Versions { .init(contract: contract, accountId: accountId, workflowName: workflowName) }
}

extension Cloudflare.Path.Account.Workflow.Versions {
    public func list(perPage: Int64? = nil, page: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Versions.Reply.List {
        try await self.contract.accounts.workflows.versions.list(
            accountId: self.accountId,
            workflowName: self.workflowName,
            CloudflareContracts30.Accounts.Workflows.Versions.Request.ListQuery(perPage: perPage, page: page)
        )
    }
}

extension Cloudflare.Path.Account.Workflow {
    public struct Instance: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
        package let instanceId: String
    }
}

extension Cloudflare.Path.Account.Workflow {
    public func instance(_ instanceId: String) -> Cloudflare.Path.Account.Workflow.Instance { .init(contract: contract, accountId: accountId, workflowName: workflowName, instanceId: instanceId) }
}

extension Cloudflare.Path.Account.Workflow.Instance {
    public func get(
        simple: CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery.Simple? = nil,
        order: CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery.Order? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Reply.Get {
        try await self.contract.accounts.workflows.instances.get(
            accountId: self.accountId,
            workflowName: self.workflowName,
            instanceId: self.instanceId,
            CloudflareContracts30.Accounts.Workflows.Instances.Request.GetQuery(simple: simple, order: order)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.WorDeleteWorkflowInstanceReply {
        try await self.contract.accounts.workflows.instances.delete(accountId: self.accountId, workflowName: self.workflowName, instanceId: self.instanceId)
    }
}

extension Cloudflare.Path.Account.Workflow.Instance {
    public struct Events: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
        package let instanceId: String
    }
}

extension Cloudflare.Path.Account.Workflow.Instance {
    public var events: Cloudflare.Path.Account.Workflow.Instance.Events { .init(contract: contract, accountId: accountId, workflowName: workflowName, instanceId: instanceId) }
}

extension Cloudflare.Path.Account.Workflow.Instance {
    public struct Status: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
        package let instanceId: String
    }
}

extension Cloudflare.Path.Account.Workflow.Instance {
    public var status: Cloudflare.Path.Account.Workflow.Instance.Status { .init(contract: contract, accountId: accountId, workflowName: workflowName, instanceId: instanceId) }
}

extension Cloudflare.Path.Account.Workflow.Instance.Status {
    public func update(
        _ request: CloudflareContracts30.Accounts.Workflows.Instances.Status.Request.UpdateBody
    ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Status.Reply.Update {
        try await self.contract.accounts.workflows.instances.status.update(accountId: self.accountId, workflowName: self.workflowName, instanceId: self.instanceId, request)
    }
}

extension Cloudflare.Path.Account.Workflow.Instance {
    public struct Step: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
        package let instanceId: String
    }
}

extension Cloudflare.Path.Account.Workflow.Instance {
    public var step: Cloudflare.Path.Account.Workflow.Instance.Step { .init(contract: contract, accountId: accountId, workflowName: workflowName, instanceId: instanceId) }
}

extension Cloudflare.Path.Account.Workflow.Instance.Step {
    public func get(
        name: String,
        type: CloudflareContracts30.Accounts.Workflows.Instances.Step.Request.GetQuery.TypeValue,
        attempt: Int64? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Step.Reply.Get {
        try await self.contract.accounts.workflows.instances.step.get(
            accountId: self.accountId,
            workflowName: self.workflowName,
            instanceId: self.instanceId,
            CloudflareContracts30.Accounts.Workflows.Instances.Step.Request.GetQuery(name: name, type: type, attempt: attempt)
        )
    }
}

extension Cloudflare.Path.Account.Workflow.Instance {
    public struct Subscribe: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
        package let instanceId: String
    }
}

extension Cloudflare.Path.Account.Workflow.Instance {
    public var subscribe: Cloudflare.Path.Account.Workflow.Instance.Subscribe { .init(contract: contract, accountId: accountId, workflowName: workflowName, instanceId: instanceId) }
}

extension Cloudflare.Path.Account.Workflow.Instance.Subscribe {
    public struct Token: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
        package let instanceId: String
    }
}

extension Cloudflare.Path.Account.Workflow.Instance.Subscribe {
    public var token: Cloudflare.Path.Account.Workflow.Instance.Subscribe.Token { .init(contract: contract, accountId: accountId, workflowName: workflowName, instanceId: instanceId) }
}

extension Cloudflare.Path.Account.Workflow.Instance.Subscribe.Token {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Instances.Subscribe.Token.Reply.Get {
        try await self.contract.accounts.workflows.instances.subscribe.token.get(accountId: self.accountId, workflowName: self.workflowName, instanceId: self.instanceId)
    }
}

extension Cloudflare.Path.Account.Workflow.Instance {
    public struct EventType: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
        package let instanceId: String
        package let eventType: String
    }
}

extension Cloudflare.Path.Account.Workflow.Instance {
    public func eventType(_ eventType: String) -> Cloudflare.Path.Account.Workflow.Instance.EventType {
        .init(contract: contract, accountId: accountId, workflowName: workflowName, instanceId: instanceId, eventType: eventType)
    }
}

extension Cloudflare.Path.Account.Workflow.Instance.EventType {
    public func update(_ request: JSON) async throws(Cloudflare.Failure) -> Cloudflare.WorDeleteWorkflowInstanceReply {
        try await self.contract.accounts.workflows.instances.events.update(accountId: self.accountId, workflowName: self.workflowName, instanceId: self.instanceId, eventType: self.eventType, request)
    }
}

extension Cloudflare.Path.Account.Workflow {
    public struct Version: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
        package let versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Workflow {
    public func version(_ versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.Workflow.Version {
        .init(contract: contract, accountId: accountId, workflowName: workflowName, versionId: versionId)
    }
}

extension Cloudflare.Path.Account.Workflow.Version {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Versions.Reply.Get {
        try await self.contract.accounts.workflows.versions.get(accountId: self.accountId, workflowName: self.workflowName, versionId: self.versionId)
    }
}

extension Cloudflare.Path.Account.Workflow.Version {
    public struct Dag: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
        package let versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Workflow.Version {
    public var dag: Cloudflare.Path.Account.Workflow.Version.Dag { .init(contract: contract, accountId: accountId, workflowName: workflowName, versionId: versionId) }
}

extension Cloudflare.Path.Account.Workflow.Version.Dag {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Versions.Dag.Reply.Get {
        try await self.contract.accounts.workflows.versions.dag.get(accountId: self.accountId, workflowName: self.workflowName, versionId: self.versionId)
    }
}

extension Cloudflare.Path.Account.Workflow.Version {
    public struct Graph: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let workflowName: String
        package let versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.Workflow.Version {
    public var graph: Cloudflare.Path.Account.Workflow.Version.Graph { .init(contract: contract, accountId: accountId, workflowName: workflowName, versionId: versionId) }
}

extension Cloudflare.Path.Account.Workflow.Version.Graph {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts30.Accounts.Workflows.Versions.Graph.Reply.Get {
        try await self.contract.accounts.workflows.versions.graph.get(accountId: self.accountId, workflowName: self.workflowName, versionId: self.versionId)
    }
}

extension Cloudflare.Path.Account {
    public struct User: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account {
    public func user(_ userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Cloudflare.Path.Account.User { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Cloudflare.Path.Account.User {
    public func get(
        timestampBetween: String? = nil,
        timeZone: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil,
        orderBy: CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery.OrderBy? = nil,
        direction: CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery.Direction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringRiskEventsResponse {
        try await self.contract.accounts.ztRiskScoring.get(
            accountId: self.accountId,
            userId: self.userId,
            CloudflareContracts30.Accounts.ZtRiskScoring.Request.GetQuery(timestampBetween: timestampBetween, timeZone: timeZone, page: page, perPage: perPage, orderBy: orderBy, direction: direction)
        )
    }

    public func reset() async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringEmptyResponse {
        try await self.contract.accounts.ztRiskScoring.reset(accountId: self.accountId, userId: self.userId)
    }
}

extension Cloudflare.Path.Account.User {
    public struct EventClusters: Sendable {
        package let contract: CloudflareContracts.API
        package let accountId: String
        package let userId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Cloudflare.Path.Account.User {
    public var eventClusters: Cloudflare.Path.Account.User.EventClusters { .init(contract: contract, accountId: accountId, userId: userId) }
}

extension Cloudflare.Path.Account.User.EventClusters {
    public func get(
        timestampBetween: String? = nil,
        timeZone: String? = nil,
        page: Int64? = nil,
        perPage: Int64? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.RiskScoringRiskEventClustersResponse {
        try await self.contract.accounts.ztRiskScoring.eventClusters.get(
            accountId: self.accountId,
            userId: self.userId,
            CloudflareContracts30.Accounts.ZtRiskScoring.EventClusters.Request.GetQuery(timestampBetween: timestampBetween, timeZone: timeZone, page: page, perPage: perPage)
        )
    }
}

extension Cloudflare.Path {
    public struct Certificate: Sendable {
        package let contract: CloudflareContracts.API
        package let certificateId: String
    }
}

extension Cloudflare.Path {
    public func certificate(_ certificateId: String) -> Cloudflare.Path.Certificate { .init(contract: contract, certificateId: certificateId) }
}

extension Cloudflare.Path.Certificate {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateResponseSingle2 {
        try await self.contract.certificates.get(certificateId: self.certificateId)
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.TlsCertificatesAndHostnamesCertificateRevokeResponse {
        try await self.contract.certificates.delete(certificateId: self.certificateId)
    }
}

extension Cloudflare.Path {
    public struct Membership: Sendable {
        package let contract: CloudflareContracts.API
        package let membershipId: String
    }
}

extension Cloudflare.Path {
    public func membership(_ membershipId: String) -> Cloudflare.Path.Membership { .init(contract: contract, membershipId: membershipId) }
}

extension Cloudflare.Path.Membership {
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.IamSingleMembershipResponseWithPolicies { try await self.contract.memberships.get(membershipId: self.membershipId) }

    public func replace(status: CloudflareContracts43.Memberships.Request.Replace.Status) async throws(Cloudflare.Failure) -> Cloudflare.IamSingleMembershipResponseWithPolicies {
        try await self.contract.memberships.replace(membershipId: self.membershipId, CloudflareContracts43.Memberships.Request.Replace(status: status))
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts43.Memberships.Reply.Delete { try await self.contract.memberships.delete(membershipId: self.membershipId) }
}

extension Cloudflare.Path {
    public struct Organization: Sendable {
        package let contract: CloudflareContracts.API
        package let organizationId: String
    }
}

extension Cloudflare.Path {
    public func organization(_ organizationId: String) -> Cloudflare.Path.Organization { .init(contract: contract, organizationId: organizationId) }
}

extension Cloudflare.Path.Organization {
    public func get() async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Reply.Get { try await self.contract.organizations.get(organizationId: self.organizationId) }

    public func replace(name: String? = nil, parentId: String? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Reply.Replace {
        try await self.contract.organizations.replace(organizationId: self.organizationId, CloudflareContracts43.Organizations.Request.Replace(name: name, parentId: parentId))
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Reply.Delete { try await self.contract.organizations.delete(organizationId: self.organizationId) }

    public func membersBatchCreate(members: [Cloudflare.OrganizationsCreateSingleMember]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts43.Organizations.Reply.MembersBatchCreate {
        try await self.contract.organizations.membersBatchCreate(organizationId: self.organizationId, CloudflareContracts43.Organizations.Request.MembersBatchCreate(members: members))
    }
}
