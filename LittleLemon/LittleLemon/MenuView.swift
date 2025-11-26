//
//  MenuView.swift
//  LittleLemon
//
//  Created by Diwaan Chandar C S on 17/11/25.
//

import Foundation
import SwiftUI
import CoreData

struct MenuView: View {
    @Environment(\.managedObjectContext) private var viewContext
    
    @State var menu: MenuList?
    
    @State private var searchText = ""
    
    private func buildSortDescriptors() -> [NSSortDescriptor] {
        [NSSortDescriptor(key: "title", ascending: true, selector: #selector(NSString.localizedStandardCompare))]
    }
    
    private func buildPredicate() -> NSPredicate {
        if searchText.isEmpty {
            NSPredicate(value: true)
        } else {
            NSPredicate(format: "title CONTAINS[cd] %@", searchText)
        }
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            VStack(alignment: .leading, spacing: 5) {
                Text("Little Lemon")
                    .font(.title)
                    .bold()
                Text("Chennai")
                    .font(.title2)
                    .bold()
                Text("a short description of the whole application below the previous two fields")
            }
            .frame(height: 250)
            .padding(.horizontal, 30)
            
            NavigationStack {
                FetchedObjects(predicate: buildPredicate(), sortDescriptors: buildSortDescriptors()) { (dishes: [Dish]) in
                    List {
                        ForEach(dishes) { dish in
                            HStack {
                                VStack(alignment: .leading) {
                                    Text(dish.title!)
                                    Text(dish.price!)
                                }
                                
                                Spacer()
                                
                                AsyncImage(url: URL(string: dish.image ?? "")) {
                                    $0.resizable()
                                } placeholder: {
                                    ProgressView()
                                }
                                .frame(width: 50, height: 50)
                            }
                        }
                    }
                    .listStyle(.plain)
                    .padding(.horizontal, 15)
                    .searchable(text: $searchText, prompt: "Search Menu")
                }
            }
            .onAppear {
                Task.detached {
                    let menu = await MenuFetcher.getMenuData()
                    await update(menu: menu)
                }
            }
        }
    }
    
    func update(menu: MenuList?) {
        self.menu = menu
        
        for item in menu?.menu ?? [] {
            let dish = Dish(context: viewContext)
            dish.title = item.title
            dish.price = item.price
            dish.image = item.image
        }
        
        try? viewContext.save()
    }
}

#Preview {
    MenuView()
}
