// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "vercel-api",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Vercel", targets: ["Vercel"]),
        .library(name: "Vercel HTTP Client", targets: ["Vercel HTTP Client"]),
        .library(name: "Vercel Test Support", targets: ["Vercel Test Support"]),
    ],
    traits: [
        .trait(name: "HTTPClient", description: "Vercel HTTP Client: the API's origin and the token over http-client"),
        .trait(name: "Generator", description: "Vercel Generator: writes the Generated folders from the pinned description"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/interface", branch: "main"),
        .package(url: "https://github.com/rule-codes/http", branch: "main"),
        .package(url: "https://github.com/rule-codes/http-router", branch: "main", traits: ["Either", "Form", "Interface", "JSON", "Stream"]),
        .package(url: "https://github.com/rule-codes/form", branch: "main", traits: ["Domain", "IETF_RFC_3339", "IETF_RFC_3986", "IETF_RFC_4291", "IETF_RFC_791", "Macros"]),
        .package(
            url: "https://github.com/rule-codes/openapi",
            branch: "main",
            traits: [.trait(name: "Command", condition: .when(traits: ["Generator"]))]
        ),
        .package(
            url: "https://github.com/rule-codes/http-client",
            branch: "main",
            traits: [.trait(name: "Interface", condition: .when(traits: ["HTTPClient"]))]
        ),
        .package(url: "https://github.com/rule-codes/json", branch: "main", traits: ["Domain", "IETF_RFC_3339", "IETF_RFC_3986", "IETF_RFC_4291", "IETF_RFC_791", "Macros"]),
        .package(url: "https://github.com/rule-codes/coder", branch: "main", traits: ["Macros", "Syntax"]),
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        .package(url: "https://github.com/rule-codes/email", branch: "main", traits: ["Form", "JSON"]),
        .package(url: "https://github.com/rule-codes/domain", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3339", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4291", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-6750", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-791", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-9110", branch: "main"),
    ],
    targets: [
        .target(
            name: "Vercel Types 1",
            dependencies: [
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Types 2",
            dependencies: [
                .target(name: "Vercel Types 1"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Types 3",
            dependencies: [
                .target(name: "Vercel Types 1"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Types",
            dependencies: [
                .target(name: "Vercel Types 1"),
                .target(name: "Vercel Types 2"),
                .target(name: "Vercel Types 3"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 1",
            dependencies: [
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 1"),
                .target(name: "Vercel Types 2"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Email", package: "email"),
                .product(name: "Email Form", package: "email"),
                .product(name: "Email JSON", package: "email"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 2",
            dependencies: [
                .target(name: "Vercel Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 3",
            dependencies: [
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 2"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 4",
            dependencies: [
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 1"),
                .target(name: "Vercel Types 2"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 5",
            dependencies: [
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 1"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3986", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 6",
            dependencies: [
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 1"),
                .target(name: "Vercel Types 2"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 7",
            dependencies: [
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 1"),
                .target(name: "Vercel Types 2"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 8",
            dependencies: [
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 2"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 9",
            dependencies: [
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 1"),
                .target(name: "Vercel Types 2"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Domain", package: "domain"),
                .product(name: "Email", package: "email"),
                .product(name: "Email Form", package: "email"),
                .product(name: "Email JSON", package: "email"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Domain", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form IETF RFC 3986", package: "form"),
                .product(name: "Form IETF RFC 4291", package: "form"),
                .product(name: "Form IETF RFC 791", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 4291", package: "ietf-rfc-4291"),
                .product(name: "IETF RFC 791", package: "ietf-rfc-791"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Domain", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON IETF RFC 4291", package: "json"),
                .product(name: "JSON IETF RFC 791", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 10",
            dependencies: [
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 1"),
                .target(name: "Vercel Types 2"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 11",
            dependencies: [
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 1"),
                .target(name: "Vercel Types 2"),
                .target(name: "Vercel Types 3"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3986", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 12",
            dependencies: [
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 2"),
                .product(name: "Coder", package: "coder"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Email", package: "email"),
                .product(name: "Email Form", package: "email"),
                .product(name: "Email JSON", package: "email"),
                .product(name: "Form", package: "form"),
                .product(name: "Form IETF RFC 3339", package: "form"),
                .product(name: "Form IETF RFC 3986", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON IETF RFC 3339", package: "json"),
                .product(name: "JSON IETF RFC 3986", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 13",
            dependencies: [
                .target(name: "Vercel Contracts 1"),
                .target(name: "Vercel Types"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 14",
            dependencies: [
                .target(name: "Vercel Contracts 3"),
                .target(name: "Vercel Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 15",
            dependencies: [
                .target(name: "Vercel Contracts 10"),
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 1"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 16",
            dependencies: [
                .target(name: "Vercel Contracts 10"),
                .target(name: "Vercel Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 17",
            dependencies: [
                .target(name: "Vercel Contracts 10"),
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 2"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 18",
            dependencies: [
                .target(name: "Vercel Contracts 10"),
                .target(name: "Vercel Contracts 9"),
                .target(name: "Vercel Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 19",
            dependencies: [
                .target(name: "Vercel Contracts 1"),
                .target(name: "Vercel Contracts 10"),
                .target(name: "Vercel Contracts 13"),
                .target(name: "Vercel Contracts 14"),
                .target(name: "Vercel Contracts 15"),
                .target(name: "Vercel Contracts 16"),
                .target(name: "Vercel Contracts 17"),
                .target(name: "Vercel Contracts 2"),
                .target(name: "Vercel Contracts 3"),
                .target(name: "Vercel Contracts 4"),
                .target(name: "Vercel Types"),
                .product(name: "Coder Macros", package: "coder"),
                .product(name: "Form", package: "form"),
                .product(name: "Form Macros", package: "form"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Form", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router JSON", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json"),
                .product(name: "JSON Macros", package: "json")
            ]
        ),
        .target(
            name: "Vercel Contracts 20",
            dependencies: [
                .target(name: "Vercel Contracts 1"),
                .target(name: "Vercel Contracts 13"),
                .target(name: "Vercel Contracts 14"),
                .target(name: "Vercel Contracts 19"),
                .target(name: "Vercel Contracts 2"),
                .target(name: "Vercel Contracts 3"),
                .target(name: "Vercel Contracts 4"),
                .target(name: "Vercel Contracts 5"),
                .target(name: "Vercel Contracts 6"),
                .target(name: "Vercel Contracts 7"),
                .target(name: "Vercel Contracts 8"),
                .target(name: "Vercel Contracts 9"),
                .target(name: "Vercel Types"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "Interface", package: "interface")
            ]
        ),
        .target(
            name: "Vercel Calls 1",
            dependencies: [
                .target(name: "Vercel Contracts 1"),
                .target(name: "Vercel Contracts 10"),
                .target(name: "Vercel Contracts 11"),
                .target(name: "Vercel Contracts 12"),
                .target(name: "Vercel Contracts 13"),
                .target(name: "Vercel Contracts 14"),
                .target(name: "Vercel Contracts 15"),
                .target(name: "Vercel Contracts 16"),
                .target(name: "Vercel Contracts 17"),
                .target(name: "Vercel Contracts 18"),
                .target(name: "Vercel Contracts 19"),
                .target(name: "Vercel Contracts 2"),
                .target(name: "Vercel Contracts 20"),
                .target(name: "Vercel Contracts 3"),
                .target(name: "Vercel Contracts 4"),
                .target(name: "Vercel Contracts 5"),
                .target(name: "Vercel Contracts 6"),
                .target(name: "Vercel Contracts 7"),
                .target(name: "Vercel Contracts 8"),
                .target(name: "Vercel Contracts 9"),
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 1"),
                .target(name: "Vercel Types 2"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json")
            ]
        ),
        .target(
            name: "Vercel",
            dependencies: [
                .target(name: "Vercel Calls 1"),
                .target(name: "Vercel Contracts 1"),
                .target(name: "Vercel Contracts 10"),
                .target(name: "Vercel Contracts 11"),
                .target(name: "Vercel Contracts 12"),
                .target(name: "Vercel Contracts 13"),
                .target(name: "Vercel Contracts 14"),
                .target(name: "Vercel Contracts 15"),
                .target(name: "Vercel Contracts 16"),
                .target(name: "Vercel Contracts 17"),
                .target(name: "Vercel Contracts 18"),
                .target(name: "Vercel Contracts 19"),
                .target(name: "Vercel Contracts 2"),
                .target(name: "Vercel Contracts 20"),
                .target(name: "Vercel Contracts 3"),
                .target(name: "Vercel Contracts 4"),
                .target(name: "Vercel Contracts 5"),
                .target(name: "Vercel Contracts 6"),
                .target(name: "Vercel Contracts 7"),
                .target(name: "Vercel Contracts 8"),
                .target(name: "Vercel Contracts 9"),
                .target(name: "Vercel Types"),
                .target(name: "Vercel Types 1"),
                .target(name: "Vercel Types 2"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Coder", package: "coder"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Interface", package: "http-router"),
                .product(name: "HTTP Router Reply", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 3339", package: "ietf-rfc-3339"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "Interface", package: "interface"),
                .product(name: "JSON", package: "json")
            ]
        ),
        .target(
            name: "Vercel HTTP Client",
            dependencies: [
                .target(name: "Vercel"),
                .product(name: "HTTP", package: "http", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 6750", package: "ietf-rfc-6750", condition: .when(traits: ["HTTPClient"])),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110", condition: .when(traits: ["HTTPClient"]))
            ]
        ),
        .target(
            name: "Vercel Test Support",
            dependencies: [
                .target(name: "Vercel")
            ]
        ),
        .executableTarget(
            name: "Vercel Generator",
            dependencies: [
                .product(name: "OpenAPI Interface Command", package: "openapi", condition: .when(traits: ["Generator"]))
            ]
        ),
        .testTarget(
            name: "Vercel Tests",
            dependencies: [
                .target(name: "Vercel"),
                .target(name: "Vercel HTTP Client"),
                .target(name: "Vercel Test Support"),
                .product(name: "Byte", package: "byte"),
                .product(name: "HTTP", package: "http"),
                .product(name: "HTTP Router", package: "http-router"),
                .product(name: "HTTP Router Stream", package: "http-router"),
                .product(name: "IETF RFC 9110", package: "ietf-rfc-9110"),
                .product(name: "HTTP Client", package: "http-client", condition: .when(traits: ["HTTPClient"])),
                .product(name: "HTTP Client Interface", package: "http-client", condition: .when(traits: ["HTTPClient"]))
            ]
        ),
        .testTarget(
            name: "Vercel Test Support Tests",
            dependencies: [
                .target(name: "Vercel"),
                .target(name: "Vercel Test Support")
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
