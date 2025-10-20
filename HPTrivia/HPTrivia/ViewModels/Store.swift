//
//  Store.swift
//  HPTrivia
//
//  Created by nitin chandrakar on 19/10/25.
//

import StoreKit

@MainActor
@Observable
class Store {
    var products: [Product] = []
    var purchased = Set<String>()
    private var updates: Task<Void, Never>? = nil
    
    init() {
        updates = watchForUpdate()
        Task {
            await checkPurchased()
        }
    }
    
    // Load available products
    func loadProducts() async throws {
        products = try await Product.products(for: ["hp4", "hp5", "hp6", "hp7"])
        products.sort { $0.displayName < $1.displayName }
    }
    
    // Purchase a product
    func purchase(_ product: Product) async throws {
        let result = try await product.purchase()
        
        switch result {
        case .success(let verificationResult):
            switch verificationResult {
            case .verified(let transaction):
                purchased.insert(transaction.productID)
                await transaction.finish()
            case .unverified:
                throw StoreError.failedVerification
            }
        case .userCancelled:
            throw StoreError.userCancelled
        case .pending:
            throw StoreError.pending
        @unknown default:
            throw StoreError.unknown
        }
    }
    
    // Check for purchased products
    private func checkPurchased() async {
        for await result in Transaction.currentEntitlements {
            if case .verified(let transaction) = result {
                purchased.insert(transaction.productID)
            }
        }
    }
    
    // Connect with app store to watch for prucase and transaction update
    private func watchForUpdate() -> Task<Void, Never> {
        Task(priority: .background) {
            for await update in Transaction.updates {
                await checkPurchased()
            }
        }
    }
}

enum StoreError: LocalizedError {
    case failedVerification
    case userCancelled
    case pending
    case unknown
    
    var errorDescription: String? {
        switch self {
        case .failedVerification:
            return "Purchase verification failed"
        case .userCancelled:
            return "Purchase was cancelled"
        case .pending:
            return "Purchase is pending approval"
        case .unknown:
            return "An unknown error occurred"
        }
    }
}
