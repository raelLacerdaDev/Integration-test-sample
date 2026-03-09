//
//  SwiftDataIntegrationTests.swift
//  testeDeIntegracao
//
//  Created by israel lacerda gomes santos on 08/03/26.
//


import XCTest
import SwiftData
@testable import testeDeIntegracao

@MainActor
final class SwiftDataIntegrationTests: XCTestCase {
    
    // Variáveis para o motor e o espaço de trabalho do banco de dados
    var container: ModelContainer!
    var context: ModelContext!

    override func setUpWithError() throws {
        // 1. Configuração do ambiente antes de CADA teste
        // isStoredInMemoryOnly: true é o segredo aqui para não sujar o banco real
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        
        // Criamos um container temporário focado apenas no model Item
        container = try ModelContainer(for: Item.self, configurations: config)
        context = container.mainContext
    }

    override func tearDownWithError() throws {
        // 2. Limpeza após CADA teste
        container = nil
        context = nil
    }
    
    

    func testAdd_ShouldIncreaseItemCountInDatabase() throws {
        // Arrange (Preparação)
        // Verificamos que o banco começa vazio
        let initialCount = try context.fetchCount(FetchDescriptor<Item>())
        XCTAssertEqual(initialCount, 0, "O banco de dados deve iniciar vazio.")

        // Act (Ação)
        // Criamos e inserimos um novo item
        let newItem = Item(timestamp: Date())
        context.insert(newItem)

        // Assert (Verificação)
        // O número de itens no banco deve ser 1
        let finalCount = try context.fetchCount(FetchDescriptor<Item>())
        XCTAssertEqual(finalCount, 1, "Após a inserção, o banco deve conter 1 item.")
    }

    func testDelete_ShouldRemoveItemFromDatabase() throws {
        // Arrange (Preparação)
        // Inserimos um item no banco de dados temporário
        let itemToInsert = Item(timestamp: Date())
        context.insert(itemToInsert)
        
        // Confirmamos que a inserção deu certo
        var currentCount = try context.fetchCount(FetchDescriptor<Item>())
        XCTAssertEqual(currentCount, 1)

        // Act (Ação)
        // Deletamos o item
        context.delete(itemToInsert)

        // Assert (Verificação)
        // O banco deve voltar a ter 0 itens
        currentCount = try context.fetchCount(FetchDescriptor<Item>())
        XCTAssertEqual(currentCount, 0, "O item deveria ter sido removido do banco de dados.")
    }
}
