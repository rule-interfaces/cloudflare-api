public import Cloudflare_Namespace
public import Cloudflare_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Records: Records.Interface, Sendable {
        public protocol Interface {
            func get(accountId: String, jobId: String, recordId: Int64, format: String) async throws(Cloudflare.Failure) -> String
        }
    }
}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Records: HTTP.Interface {}

extension CloudflareContracts14.Accounts.BrowserRendering.Crawl.Records.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "client/v4/accounts"
        \.accountId
        "browser-rendering/crawl"
        \.jobId
        "records"
        \.recordId
        \.format
    }
}
