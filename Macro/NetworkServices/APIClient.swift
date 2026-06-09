// APIClient.swift
// Core HTTP engine. All network calls go through here.
// Handles auth headers, JSON encoding/decoding, and error mapping.

import Foundation

// ── Error types ───────────────────────────────────────────────────────────────

enum APIError: LocalizedError {
    case unauthorized
    case notFound(String)
    case conflict(String)
    case badRequest(String)
    case serverError(String)
    case decodingError(Error)
    case unknown(Int, String)

    var errorDescription: String? {
        switch self {
        case .unauthorized:           return "Session expired. Please sign in again."
        case .notFound(let msg):      return msg
        case .conflict(let msg):      return msg
        case .badRequest(let msg):    return msg
        case .serverError(let msg):   return "Server error: \(msg)"
        case .decodingError(let e):   return "Decoding error: \(e.localizedDescription)"
        case .unknown(let code, let msg): return "Error \(code): \(msg)"
        }
    }
}

// ── Error response shape from edge functions ──────────────────────────────────

private struct APIErrorResponse: Decodable {
    let error: String
}

// ── Client ────────────────────────────────────────────────────────────────────

class APIClient {

    static let shared = APIClient()
    private init() {}

    // Injected by AuthService after sign-in
    var accessToken: String?

    // ── JSON request ──────────────────────────────────────────────────────────

    func request<T: Decodable>(
        _ endpoint: APIConfig.Endpoint,
        method: String = "GET",
        body: Encodable? = nil
    ) async throws -> T {
        var req = URLRequest(url: endpoint.url)
        req.httpMethod = method
        req.setValue("application/json", forHTTPHeaderField: "Content-Type")

        if endpoint.requiresAuth {
             let token = "eyJhbGciOiJFUzI1NiIsImtpZCI6IjRiNDJlNDVmLTZiNzQtNGEyMy1iMTM0LWUzMDRmZjlhNjUyNSIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJodHRwczovL2pmZGZ5b2VsbG1nY3h5Z3Zja2x6LnN1cGFiYXNlLmNvL2F1dGgvdjEiLCJzdWIiOiI1NTliYWFiYi1mNTFhLTQ2NjUtODE2NC04ZWZjNjI5ZjlhZDAiLCJhdWQiOiJhdXRoZW50aWNhdGVkIiwiZXhwIjoxNzgwOTkwNTY5LCJpYXQiOjE3ODA5ODY5NjksImVtYWlsIjoibGluZGFtYWswMUBpY2xvdWQuY29tIiwicGhvbmUiOiIiLCJhcHBfbWV0YWRhdGEiOnsicHJvdmlkZXIiOiJhcHBsZSIsInByb3ZpZGVycyI6WyJhcHBsZSJdfSwidXNlcl9tZXRhZGF0YSI6eyJjdXN0b21fY2xhaW1zIjp7ImF1dGhfdGltZSI6MTc4MDk4Njk2NH0sImVtYWlsIjoibGluZGFtYWswMUBpY2xvdWQuY29tIiwiZW1haWxfdmVyaWZpZWQiOnRydWUsImZhbWlseV9uYW1lIjoiIiwiZnVsbF9uYW1lIjoiIiwiZ2l2ZW5fbmFtZSI6IiIsImlzcyI6Imh0dHBzOi8vYXBwbGVpZC5hcHBsZS5jb20iLCJwaG9uZV92ZXJpZmllZCI6ZmFsc2UsInByb3ZpZGVyX2lkIjoiMDAwOTI3LmI5NmIwM2NjNTljOTRiYjRhODgwY2U1ZjgxYjZkMzU4LjA3MDkiLCJzdWIiOiIwMDA5MjcuYjk2YjAzY2M1OWM5NGJiNGE4ODBjZTVmODFiNmQzNTguMDcwOSJ9LCJyb2xlIjoiYXV0aGVudGljYXRlZCIsImFhbCI6ImFhbDEiLCJhbXIiOlt7Im1ldGhvZCI6Im9hdXRoIiwidGltZXN0YW1wIjoxNzgwOTg2OTY5fV0sInNlc3Npb25faWQiOiJjNzcxYWJjYS05M2I2LTRjZjktYmMzYS0xZTkzMzkzNGFkMDEiLCJpc19hbm9ueW1vdXMiOmZhbHNlfQ.CwaAm-Rr1m9rcTydUj7oQCu6a4OhwMZlLNNVQkXln58ABl2nfXA7rlcyHJ8gPIKgnqMRWKp-pkuXq4WD1H20FQ"
//            else { throw APIError.unauthorized }
            req.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        if let body {
            req.httpBody = try JSONEncoder().encode(body)
        }

        return try await perform(req)
    }

    // ── Multipart request (for image upload) ──────────────────────────────────

    func upload<T: Decodable>(
        _ endpoint: APIConfig.Endpoint,
        imageData: Data,
        filename: String,
        mimeType: String
    ) async throws -> T {
        guard let token = accessToken else { throw APIError.unauthorized }

        let boundary = "Boundary-\(UUID().uuidString)"
        var req = URLRequest(url: endpoint.url)
        req.httpMethod = "POST"
        req.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        req.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        req.httpBody = buildMultipart(imageData: imageData, filename: filename, mimeType: mimeType, boundary: boundary)

        return try await perform(req)
    }

    // ── Core perform ──────────────────────────────────────────────────────────

    private func perform<T: Decodable>(_ req: URLRequest) async throws -> T {
        let (data, response) = try await URLSession.shared.data(for: req)
        let status = (response as? HTTPURLResponse)?.statusCode ?? 0

        guard (200...299).contains(status) else {
            let message = (try? JSONDecoder().decode(APIErrorResponse.self, from: data))?.error ?? "Unknown error"
            switch status {
            case 401: throw APIError.unauthorized
            case 404: throw APIError.notFound(message)
            case 409: throw APIError.conflict(message)
            case 400: throw APIError.badRequest(message)
            case 500: throw APIError.serverError(message)
            default:  throw APIError.unknown(status, message)
            }
        }

        do {
            return try JSONDecoder().decode(T.self, from: data)
        } catch {
            throw APIError.decodingError(error)
        }
    }

    // ── Multipart builder ─────────────────────────────────────────────────────

    private func buildMultipart(
        imageData: Data,
        filename: String,
        mimeType: String,
        boundary: String
    ) -> Data {
        var body = Data()
        let crlf = "\r\n"
        func append(_ string: String) {
            body.append(string.data(using: .utf8)!)
        }
        append("--\(boundary)\(crlf)")
        append("Content-Disposition: form-data; name=\"file\"; filename=\"\(filename)\"\(crlf)")
        append("Content-Type: \(mimeType)\(crlf)\(crlf)")
        body.append(imageData)
        append("\(crlf)--\(boundary)--\(crlf)")
        return body
    }
}
