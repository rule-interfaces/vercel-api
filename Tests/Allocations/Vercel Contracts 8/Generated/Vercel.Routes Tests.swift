#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Vercel_Contracts_8

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("VercelContracts8.V1.Organizations.Teams.Dsync.Replace.route", expected: 4) { Benchmark.consume(VercelContracts8.V1.Organizations.Teams.Dsync.Replace.route) }
            Self.record("VercelContracts8.V1.Organizations.Teams.List.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Organizations.Teams.List.route) }
            Self.record("VercelContracts8.V1.Organizations.Teams.Create.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Organizations.Teams.Create.route) }
            Self.record("VercelContracts8.V1.Organizations.Teams.Delete.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Organizations.Teams.Delete.route) }
            Self.record("VercelContracts8.V1.Organizations.Dsync.Groups.List.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Organizations.Dsync.Groups.List.route) }
            Self.record("VercelContracts8.V1.Organizations.Dsync.Groups.Get.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Organizations.Dsync.Groups.Get.route) }
            Self.record("VercelContracts8.V1.Organizations.Dsync.Groups.Replace.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Organizations.Dsync.Groups.Replace.route) }
            Self.record("VercelContracts8.V1.Organizations.Dsync.Groups.Delete.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Organizations.Dsync.Groups.Delete.route) }
            Self.record("VercelContracts8.V1.Organizations.List.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.Organizations.List.route) }
            Self.record("VercelContracts8.V1.Organizations.Create.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.Organizations.Create.route) }
            Self.record("VercelContracts8.V1.Organizations.Get.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.Organizations.Get.route) }
            Self.record("VercelContracts8.V1.Organizations.Update.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.Organizations.Update.route) }
            Self.record("VercelContracts8.V1.Storage.Stores.Integration.Direct.Create.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.Storage.Stores.Integration.Direct.Create.route) }
            Self.record("VercelContracts8.V1.User.Delete.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.User.Delete.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.Images.List.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.Images.List.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.Images.Get.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.Images.Get.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.Images.Delete.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.Images.Delete.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.Permissions.All.Delete.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.Permissions.All.Delete.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.Permissions.List.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.Permissions.List.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.Permissions.Create.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.Permissions.Create.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.Permissions.Delete.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.Permissions.Delete.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.Tags.List.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.Tags.List.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.Tags.Get.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.Tags.Get.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.List.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.List.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.Create.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.Create.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.Get.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.Get.route) }
            Self.record("VercelContracts8.V1.Vcr.Repository.Delete.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.Vcr.Repository.Delete.route) }
            Self.record("VercelContracts8.V1.VercelCi.RepositorySettings.Get.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.VercelCi.RepositorySettings.Get.route) }
            Self.record("VercelContracts8.V1.VercelCi.RepositorySettings.Update.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.VercelCi.RepositorySettings.Update.route) }
            Self.record("VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.List.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.VercelCi.TaskAnalyses.Tasks.List.route) }
            Self.record("VercelContracts8.V1.VercelCi.TaskAnalyses.Create.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.VercelCi.TaskAnalyses.Create.route) }
            Self.record("VercelContracts8.V1.VercelCi.TaskAnalyses.Get.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.VercelCi.TaskAnalyses.Get.route) }
            Self.record("VercelContracts8.V1.VercelCi.TaskAnalyses.PullRequest.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.VercelCi.TaskAnalyses.PullRequest.route) }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Get.route", expected: 5) {
                Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.Runs.Logs.Get.route)
            }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.List.route", expected: 3) {
                Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskDefinitions.List.route)
            }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.List.route", expected: 3) {
                Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.TaskRuns.List.route)
            }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Logs.Get.route", expected: 5) {
                Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Logs.Get.route)
            }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.List.route", expected: 5) {
                Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.List.route)
            }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Get.route", expected: 5) {
                Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Runs.Get.route)
            }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.List.route", expected: 4) {
                Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.List.route)
            }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Get.route", expected: 4) {
                Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.JobDefinitions.Get.route)
            }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Get.route", expected: 6) { Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.Logs.Get.route) }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.List.route", expected: 8) {
                Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.TaskLogs.List.route)
            }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.List.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.List.route) }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.Get.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.Get.route) }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.Retry.route", expected: 4) { Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.Retry.route) }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.Cancel.route", expected: 4) { Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.Cancel.route) }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Attempts.Stop.route", expected: 4) { Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Attempts.Stop.route) }
            Self.record("VercelContracts8.V1.VercelCi.Invocations.Tree.Get.route", expected: 3) { Benchmark.consume(VercelContracts8.V1.VercelCi.Invocations.Tree.Get.route) }
            Self.record("VercelContracts8.V1.VercelCi.LogSearch.List.route", expected: 5) { Benchmark.consume(VercelContracts8.V1.VercelCi.LogSearch.List.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("VercelContracts8.V1.Query.WebAnalytics.Visits.Aggregate.Get.route", expected: 4) { Benchmark.consume(VercelContracts8.V1.Query.WebAnalytics.Visits.Aggregate.Get.route) }
            Self.record("VercelContracts8.V1.Query.WebAnalytics.Visits.Count.Get.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.Query.WebAnalytics.Visits.Count.Get.route) }
            Self.record("VercelContracts8.V1.Query.WebAnalytics.Events.Aggregate.Get.route", expected: 4) { Benchmark.consume(VercelContracts8.V1.Query.WebAnalytics.Events.Aggregate.Get.route) }
            Self.record("VercelContracts8.V1.Query.WebAnalytics.Events.Count.Get.route", expected: 2) { Benchmark.consume(VercelContracts8.V1.Query.WebAnalytics.Events.Count.Get.route) }
        }
    }
#endif
