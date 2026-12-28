#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_19

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts19.V1.Projects.Token.route", expected: 3) { Benchmark.consume(VercelContracts19.V1.Projects.Token.route) }
            Self.record("VercelContracts19.V1.Projects.Pause.route", expected: 3) { Benchmark.consume(VercelContracts19.V1.Projects.Pause.route) }
            Self.record("VercelContracts19.V1.Projects.Unpause.route", expected: 3) { Benchmark.consume(VercelContracts19.V1.Projects.Unpause.route) }
            Self.record("VercelContracts19.V1.Security.AttackMode.Create.route", expected: 2) { Benchmark.consume(VercelContracts19.V1.Security.AttackMode.Create.route) }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Get.route", expected: 3) {
                Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Config.ScriptSrcPreview.Get.route)
            }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Config.Get.route", expected: 2) { Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Config.Get.route) }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Config.Replace.route", expected: 2) { Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Config.Replace.route) }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Inventory.Clear.Create.route)
            }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Inventory.Delete.route", expected: 2) { Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Inventory.Delete.route) }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.List.route", expected: 3) {
                Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Resources.ConnectSrc.PatternSuggestions.List.route)
            }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.List.route", expected: 3) {
                Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Resources.ScriptSrc.PatternSuggestions.List.route)
            }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Batch.Create.route)
            }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Resources.Approve.Create.route)
            }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Resources.Reject.Batch.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Resources.Reject.Batch.Create.route)
            }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Resources.Reject.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Resources.Reject.Create.route)
            }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Create.route", expected: 2) {
                Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Resources.Delete.Batch.Create.route)
            }
            Self.record("VercelContracts19.V1.Security.PageIntegrity.Resources.List.route", expected: 2) { Benchmark.consume(VercelContracts19.V1.Security.PageIntegrity.Resources.List.route) }
        }
    }
#endif
