#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cloudflare_Contracts_12
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.Chat.Completions.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.Chat.Completions.Create.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.Logs.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.Logs.List.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.List.route", expected: 4) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.List.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.Create.route", expected: 4) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.Create.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.Get.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.Update.route", expected: 4) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.Jobs.Update.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.Stats.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.Stats.Get.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.List.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.List.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.Create.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.Get.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.Replace.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.Delete.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Instances.Search.route", expected: 4) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Instances.Search.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat.Completions.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Chat.Completions.Create.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.List.route", expected: 6) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Chunks.List.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Download.Get.route", expected: 6) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Download.Get.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.List.route", expected: 6) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Logs.List.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.List.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Create.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Replace.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Replace.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Get.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Update.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Delete.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Items.Delete.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Logs.List.route", expected: 6) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Logs.List.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.List.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.List.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Create.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Create.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Get.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Update.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Jobs.Update.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Stats.Get.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Stats.Get.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.List.route", expected: 4) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.List.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Create.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Get.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Replace.route", expected: 4) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Replace.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Update.route", expected: 4) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Update.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Delete.route", expected: 4) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Delete.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.PurgeCache.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.PurgeCache.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Search.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Instances.Search.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Chat.Completions.Create.route)
            }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.List.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.List.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Create.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Get.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Replace.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Delete.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Namespaces.Search.route", expected: 4) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Namespaces.Search.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Tokens.List.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Tokens.List.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Tokens.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Tokens.Create.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Tokens.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Tokens.Get.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Tokens.Replace.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Tokens.Replace.route) }
            Self.record("CloudflareContracts12.Accounts.AiSearch.Tokens.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.AiSearch.Tokens.Delete.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Authors.Search.List.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Authors.Search.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("CloudflareContracts12.Accounts.Ai.Finetunes.Public.List.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Finetunes.Public.List.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Create.route", expected: 4) {
                Benchmark.consume(CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Create.route)
            }
            Self.record("CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Get.route", expected: 4) {
                Benchmark.consume(CloudflareContracts12.Accounts.Ai.Finetunes.FinetuneAssets.Get.route)
            }
            Self.record("CloudflareContracts12.Accounts.Ai.Finetunes.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Finetunes.Get.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Finetunes.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Finetunes.Create.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Finetunes.Delete.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Finetunes.Delete.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Get.route", expected: 4) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Models.Cf.Schema.Get.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Models.Cf.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Models.Cf.Get.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Models.Schema.GetAccountIdQuery.route", expected: 3) {
                Benchmark.consume(CloudflareContracts12.Accounts.Ai.Models.Schema.GetAccountIdQuery.route)
            }
            Self.record("CloudflareContracts12.Accounts.Ai.Models.Schema.GetAccountIdAuthor.route", expected: 5) {
                Benchmark.consume(CloudflareContracts12.Accounts.Ai.Models.Schema.GetAccountIdAuthor.route)
            }
            Self.record("CloudflareContracts12.Accounts.Ai.Models.Search.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Models.Search.Get.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Models.List.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Models.List.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Models.Get.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Models.Get.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Run.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Run.Create.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Run.Run.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Run.Run.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Tasks.Search.List.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Tasks.Search.List.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported.List.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Tomarkdown.Supported.List.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Tomarkdown.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Tomarkdown.Create.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.Create.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.CreateStream.route", expected: 3) {
                Benchmark.consume(CloudflareContracts12.Accounts.Ai.V1.Chat.Completions.CreateStream.route)
            }
            Self.record("CloudflareContracts12.Accounts.Ai.V1.Embeddings.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.V1.Embeddings.Create.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.V1.Messages.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.V1.Messages.Create.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.V1.Messages.CreateStream.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.V1.Messages.CreateStream.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.V1.Responses.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.V1.Responses.Create.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.V1.Responses.CreateStream.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.V1.Responses.CreateStream.route) }
            Self.record("CloudflareContracts12.Accounts.Ai.Websearch.Create.route", expected: 3) { Benchmark.consume(CloudflareContracts12.Accounts.Ai.Websearch.Create.route) }
        }
    }
#endif
