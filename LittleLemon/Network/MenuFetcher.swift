//
//  MenuFetcher.swift
//  LittleLemon
//
//  Created by Diwaan Chandar C S on 24/11/25.
//

import Foundation

class MenuFetcher {
    static func getMenuData() async -> MenuList? {
        PersistenceController.shared.clear()
        
        guard let url = URL(string: "https://raw.githubusercontent.com/Meta-Mobile-Developer-PC/Working-With-Data-API/main/menu.json") else { return nil }
        
        let response = try? await URLSession.shared.data(from: url)
        
        guard let data = response?.0 else {
            return nil
        }
        
        return try? JSONDecoder().decode(MenuList.self, from: data)
    }
}
