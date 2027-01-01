public import Cloudflare_Calls_1
public import Cloudflare_Contracts_36
import Cloudflare_Contracts_47
public import Cloudflare_Namespace
public import Cloudflare_Types
public import Cloudflare_Types_1
public import Cloudflare_Types_10
public import Cloudflare_Types_13
public import Cloudflare_Types_14
public import Cloudflare_Types_3
public import Coder
public import Domain
public import HTTP
public import HTTP_Router
public import HTTP_Router_Multipart
public import IETF_RFC_6570
public import JSON

extension Cloudflare.Path.Zone.ApiGateway {
    public struct ExpressionTemplate: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public var expressionTemplate: Cloudflare.Path.Zone.ApiGateway.ExpressionTemplate { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.ExpressionTemplate {
    public struct Fallthrough: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.ExpressionTemplate {
    public var `fallthrough`: Cloudflare.Path.Zone.ApiGateway.ExpressionTemplate.Fallthrough { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.ExpressionTemplate.Fallthrough {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(hosts: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Reply.Create {
        try await self.contract.zones.apiGateway.expressionTemplate.`fallthrough`.create(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.ExpressionTemplate.Fallthrough.Request.Create(hosts: hosts)
        )
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public struct Labels: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public var labels: Cloudflare.Path.Zone.ApiGateway.Labels { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.Direction? = nil,
        source: CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery.Source? = nil,
        filter: String? = nil,
        withMappedResourceCounts: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.Reply.List {
        try await self.contract.zones.apiGateway.labels.list(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.Labels.Request.ListQuery(
                page: page,
                perPage: perPage,
                order: order,
                direction: direction,
                source: source,
                filter: filter,
                withMappedResourceCounts: withMappedResourceCounts
            )
        )
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels {
    public struct Managed: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels {
    public var managed: Cloudflare.Path.Zone.ApiGateway.Labels.Managed { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.Managed {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let name: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.Managed {
    public func callAsFunction(_ name: String) -> Cloudflare.Path.Zone.ApiGateway.Labels.Managed.Item { .init(contract: contract, zoneId: zoneId, name: name) }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.Managed.Item {
    public func get(withMappedResourceCounts: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Reply.Get {
        try await self.contract.zones.apiGateway.labels.managed.get(
            zoneId: self.zoneId,
            name: self.name,
            CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Request.GetQuery(withMappedResourceCounts: withMappedResourceCounts)
        )
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.Managed.Item {
    public struct Resources: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let name: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.Managed.Item {
    public var resources: Cloudflare.Path.Zone.ApiGateway.Labels.Managed.Item.Resources { .init(contract: contract, zoneId: zoneId, name: name) }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.Managed.Item.Resources {
    public struct Operation: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let name: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.Managed.Item.Resources {
    public var operation: Cloudflare.Path.Zone.ApiGateway.Labels.Managed.Item.Resources.Operation { .init(contract: contract, zoneId: zoneId, name: name) }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.Managed.Item.Resources.Operation {
    public func replace(selector: Cloudflare.ApiShieldOperationIdSelector) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Reply.Replace {
        try await self.contract.zones.apiGateway.labels.managed.resources.operation.replace(
            zoneId: self.zoneId,
            name: self.name,
            CloudflareContracts36.Zones.ApiGateway.Labels.Managed.Resources.Operation.Request.Replace(selector: selector)
        )
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels {
    public struct User: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels {
    public var user: Cloudflare.Path.Zone.ApiGateway.Labels.User { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.User {
    public func create(_ request: [Cloudflare.ApiShieldLabelRequest]) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Create {
        try await self.contract.zones.apiGateway.labels.user.create(zoneId: self.zoneId, request)
    }

    public func delete(_ request: [String]) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdRequest {
        try await self.contract.zones.apiGateway.labels.user.delete(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.User {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let name: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.User {
    public func callAsFunction(_ name: String) -> Cloudflare.Path.Zone.ApiGateway.Labels.User.Item { .init(contract: contract, zoneId: zoneId, name: name) }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.User.Item {
    public func get(withMappedResourceCounts: Bool? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Get {
        try await self.contract.zones.apiGateway.labels.user.get(
            zoneId: self.zoneId,
            name: self.name,
            CloudflareContracts36.Zones.ApiGateway.Labels.User.Request.GetQuery(withMappedResourceCounts: withMappedResourceCounts)
        )
    }

    public func replace(description: String? = nil, metadata: JSON? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Replace {
        try await self.contract.zones.apiGateway.labels.user.replace(
            zoneId: self.zoneId,
            name: self.name,
            CloudflareContracts36.Zones.ApiGateway.Labels.User.Request.Replace(description: description, metadata: metadata)
        )
    }

    public func update(description: String? = nil, metadata: JSON? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.Update {
        try await self.contract.zones.apiGateway.labels.user.update(
            zoneId: self.zoneId,
            name: self.name,
            CloudflareContracts36.Zones.ApiGateway.Labels.User.Request.Update(description: description, metadata: metadata)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Reply.DeleteZoneIdName {
        try await self.contract.zones.apiGateway.labels.user.delete(zoneId: self.zoneId, name: self.name)
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.User.Item {
    public struct Resources: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let name: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.User.Item {
    public var resources: Cloudflare.Path.Zone.ApiGateway.Labels.User.Item.Resources { .init(contract: contract, zoneId: zoneId, name: name) }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.User.Item.Resources {
    public struct Operation: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let name: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.User.Item.Resources {
    public var operation: Cloudflare.Path.Zone.ApiGateway.Labels.User.Item.Resources.Operation { .init(contract: contract, zoneId: zoneId, name: name) }
}

extension Cloudflare.Path.Zone.ApiGateway.Labels.User.Item.Resources.Operation {
    public func replace(selector: Cloudflare.ApiShieldOperationIdSelector) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Reply.Replace {
        try await self.contract.zones.apiGateway.labels.user.resources.operation.replace(
            zoneId: self.zoneId,
            name: self.name,
            CloudflareContracts36.Zones.ApiGateway.Labels.User.Resources.Operation.Request.Replace(selector: selector)
        )
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public struct Operations: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public var operations: Cloudflare.Path.Zone.ApiGateway.Operations { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Operations {
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        order: CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.Order? = nil,
        direction: CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.Direction? = nil,
        host: [String]? = nil,
        method: [String]? = nil,
        endpoint: String? = nil,
        feature: [CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery.Feature]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldMultipleOperationResponsePaginated {
        try await self.contract.zones.apiGateway.operations.list(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.Operations.Request.ListQuery(
                page: page,
                perPage: perPage,
                order: order,
                direction: direction,
                host: host,
                method: method,
                endpoint: endpoint,
                feature: feature
            )
        )
    }

    public func create(_ request: [Cloudflare.ApiShieldBasicOperation]) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldMultipleOperationResponse {
        try await self.contract.zones.apiGateway.operations.create(zoneId: self.zoneId, request)
    }

    public func delete(_ request: [Cloudflare.ApiShieldObjectWithOperationId]) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldApiResponseCommon {
        try await self.contract.zones.apiGateway.operations.delete(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Operations {
    public struct Item: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Operations {
    public var item: Cloudflare.Path.Zone.ApiGateway.Operations.Item { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Operations.Item {
    public func create(
        endpoint: Coder::Coder.Text<IETF.RFC.`6570`.Template>,
        host: Coder::Coder.Text<Domain::Domain>,
        method: CloudflareContracts36.Zones.ApiGateway.Operations.Item.Request.Create.Method
    ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldSingleOperationResponse {
        try await self.contract.zones.apiGateway.operations.item.create(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.Operations.Item.Request.Create(endpoint: endpoint, host: host, method: method)
        )
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Operations {
    public struct Labels: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Operations {
    public var labels: Cloudflare.Path.Zone.ApiGateway.Operations.Labels { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Operations.Labels {
    public func create(
        selector: Cloudflare.ApiShieldOperationIdSelector,
        managed: Cloudflare.Managed2? = nil,
        user: Cloudflare.Managed2? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdRequest {
        try await self.contract.zones.apiGateway.operations.labels.create(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.CreateZoneIdRequest(selector: selector, managed: managed, user: user)
        )
    }

    public func replace(
        managed: Cloudflare.Managed3,
        selector: Cloudflare.ApiShieldOperationIdSelector,
        user: Cloudflare.Managed3
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdRequest {
        try await self.contract.zones.apiGateway.operations.labels.replace(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.ReplaceZoneIdRequest(managed: managed, selector: selector, user: user)
        )
    }

    public func delete(
        selector: Cloudflare.ApiShieldOperationIdSelector,
        managed: Cloudflare.Managed? = nil,
        user: Cloudflare.Managed? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdRequest {
        try await self.contract.zones.apiGateway.operations.labels.delete(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.DeleteZoneIdRequest(selector: selector, managed: managed, user: user)
        )
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Operations {
    public struct SchemaValidation: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Operations {
    public var schemaValidation: Cloudflare.Path.Zone.ApiGateway.Operations.SchemaValidation { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Operations.SchemaValidation {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        _ request: [String: Cloudflare.ApiShieldOldOperationSchemaValidationSettingsMultipleRequestEntry]
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.SchemaValidation.Reply.Update {
        try await self.contract.zones.apiGateway.operations.schemaValidation.update(zoneId: self.zoneId, request)
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public struct Schemas: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public var schemas: Cloudflare.Path.Zone.ApiGateway.Schemas { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Schemas {
    public func get(
        host: [String]? = nil,
        feature: [CloudflareContracts36.Zones.ApiGateway.Schemas.Request.GetQuery.Feature]? = nil,
        includeSchemaKind: [String]? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldSchemaResponseWithThresholds {
        try await self.contract.zones.apiGateway.schemas.get(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.Schemas.Request.GetQuery(host: host, feature: feature, includeSchemaKind: includeSchemaKind)
        )
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public struct Settings: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public var settings: Cloudflare.Path.Zone.ApiGateway.Settings { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Settings {
    public struct SchemaValidation: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Settings {
    public var schemaValidation: Cloudflare.Path.Zone.ApiGateway.Settings.SchemaValidation { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Settings.SchemaValidation {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldOldZoneSchemaValidationSettings {
        try await self.contract.zones.apiGateway.settings.schemaValidation.get(zoneId: self.zoneId)
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func replace(
        validationDefaultMitigationAction: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace.ValidationDefaultMitigationAction,
        validationOverrideMitigationAction: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace.ValidationOverrideMitigationAction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldOldZoneSchemaValidationSettings {
        try await self.contract.zones.apiGateway.settings.schemaValidation.replace(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Replace(
                validationDefaultMitigationAction: validationDefaultMitigationAction,
                validationOverrideMitigationAction: validationOverrideMitigationAction
            )
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func update(
        validationDefaultMitigationAction: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update.ValidationDefaultMitigationAction? = nil,
        validationOverrideMitigationAction: CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update.ValidationOverrideMitigationAction? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldOldZoneSchemaValidationSettings {
        try await self.contract.zones.apiGateway.settings.schemaValidation.update(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.Settings.SchemaValidation.Request.Update(
                validationDefaultMitigationAction: validationDefaultMitigationAction,
                validationOverrideMitigationAction: validationOverrideMitigationAction
            )
        )
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public struct UserSchemas: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public var userSchemas: Cloudflare.Path.Zone.ApiGateway.UserSchemas { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.UserSchemas {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        page: Int64? = nil,
        perPage: Int64? = nil,
        omitSource: Bool? = nil,
        validationEnabled: Bool? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.List {
        try await self.contract.zones.apiGateway.userSchemas.list(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.ListQuery(page: page, perPage: perPage, omitSource: omitSource, validationEnabled: validationEnabled)
        )
    }

    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func create(
        file: HTTP.Body.Multipart.File,
        name: String? = nil,
        validationEnabled: CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create.Values.ValidationEnabled? = nil
    ) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.UserSchemas.Reply.Create {
        try await self.contract.zones.apiGateway.userSchemas.create(
            zoneId: self.zoneId,
            CloudflareContracts36.Zones.ApiGateway.UserSchemas.Request.Create(file: file, name: name, validationEnabled: validationEnabled)
        )
    }
}

extension Cloudflare.Path.Zone.ApiGateway.UserSchemas {
    public struct Hosts: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.UserSchemas {
    public var hosts: Cloudflare.Path.Zone.ApiGateway.UserSchemas.Hosts { .init(contract: contract, zoneId: zoneId) }
}

extension Cloudflare.Path.Zone.ApiGateway.UserSchemas.Hosts {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(page: Int64? = nil, perPage: Int64? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Reply.List {
        try await self.contract.zones.apiGateway.userSchemas.hosts.list(zoneId: self.zoneId, CloudflareContracts36.Zones.ApiGateway.UserSchemas.Hosts.Request.ListQuery(page: page, perPage: perPage))
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public struct Operation: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let operationId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway {
    public func operation(_ operationId: String) -> Cloudflare.Path.Zone.ApiGateway.Operation { .init(contract: contract, zoneId: zoneId, operationId: operationId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Operation {
    public func get(
        feature: [CloudflareContracts36.Zones.ApiGateway.Operations.Request.GetQuery.Feature]? = nil,
        withSchemas: Bool? = nil
    ) async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldSingleOperationResponse {
        try await self.contract.zones.apiGateway.operations.get(
            zoneId: self.zoneId,
            operationId: self.operationId,
            CloudflareContracts36.Zones.ApiGateway.Operations.Request.GetQuery(feature: feature, withSchemas: withSchemas)
        )
    }

    public func delete() async throws(Cloudflare.Failure) -> Cloudflare.ApiShieldApiResponseCommon {
        try await self.contract.zones.apiGateway.operations.delete(zoneId: self.zoneId, operationId: self.operationId)
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Operation {
    public struct Labels: Sendable {
        package let contract: CloudflareContracts.API
        package let zoneId: String
        package let operationId: String
    }
}

extension Cloudflare.Path.Zone.ApiGateway.Operation {
    public var labels: Cloudflare.Path.Zone.ApiGateway.Operation.Labels { .init(contract: contract, zoneId: zoneId, operationId: operationId) }
}

extension Cloudflare.Path.Zone.ApiGateway.Operation.Labels {
    public func create(managed: [String]? = nil, user: [String]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.CreateZoneIdOperationId {
        try await self.contract.zones.apiGateway.operations.labels.create(
            zoneId: self.zoneId,
            operationId: self.operationId,
            CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.CreateZoneIdOperationId(managed: managed, user: user)
        )
    }

    public func replace(managed: [String]? = nil, user: [String]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.ReplaceZoneIdOperationId {
        try await self.contract.zones.apiGateway.operations.labels.replace(
            zoneId: self.zoneId,
            operationId: self.operationId,
            CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.ReplaceZoneIdOperationId(managed: managed, user: user)
        )
    }

    public func delete(managed: [String]? = nil, user: [String]? = nil) async throws(Cloudflare.Failure) -> CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Reply.DeleteZoneIdOperationId {
        try await self.contract.zones.apiGateway.operations.labels.delete(
            zoneId: self.zoneId,
            operationId: self.operationId,
            CloudflareContracts36.Zones.ApiGateway.Operations.Labels.Request.DeleteZoneIdOperationId(managed: managed, user: user)
        )
    }
}
