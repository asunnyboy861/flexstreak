import SwiftUI

struct HabitTemplateView: View {
    @Environment(\.dismiss) private var dismiss
    let onSelect: (HabitTemplate) -> Void
    
    @State private var selectedCategory: HabitTemplateCategory? = nil
    @State private var searchText = ""
    
    private var filteredTemplates: [HabitTemplate] {
        var templates = HabitTemplates.all
        
        if let category = selectedCategory {
            templates = HabitTemplates.byCategory(category)
        }
        
        if !searchText.isEmpty {
            templates = templates.filter {
                $0.name.localizedCaseInsensitiveContains(searchText) ||
                $0.description.localizedCaseInsensitiveContains(searchText)
            }
        }
        
        return templates
    }
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    categorySection
                    
                    if filteredTemplates.isEmpty {
                        emptyState
                    } else {
                        templatesSection
                    }
                }
                .padding()
            }
            .background(Color.brandBackground)
            .navigationTitle("Choose Template")
            .navigationBarTitleDisplayMode(.inline)
            .searchable(text: $searchText, prompt: "Search templates...")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private var categorySection: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                CategoryChip(
                    title: "All",
                    icon: "square.grid.2x2",
                    isSelected: selectedCategory == nil,
                    color: .brandPrimary
                ) {
                    selectedCategory = nil
                }
                
                ForEach(HabitTemplates.categories) { category in
                    CategoryChip(
                        title: category.rawValue,
                        icon: category.icon,
                        isSelected: selectedCategory == category,
                        color: Color(hex: category.color)
                    ) {
                        selectedCategory = category
                    }
                }
            }
            .padding(.horizontal, 4)
        }
    }
    
    private var emptyState: some View {
        VStack(spacing: 16) {
            Image(systemName: "magnifyingglass")
                .font(.system(size: 48))
                .foregroundColor(.brandTextSecondary)
            
            Text("No templates found")
                .font(.titleMedium)
                .foregroundColor(.brandText)
            
            Text("Try a different search or category")
                .font(.bodyMedium)
                .foregroundColor(.brandTextSecondary)
        }
        .padding(.top, 60)
    }
    
    private var templatesSection: some View {
        LazyVStack(spacing: 12) {
            ForEach(filteredTemplates) { template in
                TemplateCard(template: template) {
                    onSelect(template)
                    dismiss()
                }
            }
        }
    }
}

struct CategoryChip: View {
    let title: String
    let icon: String
    let isSelected: Bool
    let color: Color
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 6) {
                Image(systemName: icon)
                    .font(.caption)
                
                Text(title)
                    .font(.captionBold)
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 8)
            .background(isSelected ? color : Color.gray.opacity(0.1))
            .foregroundColor(isSelected ? .white : .brandTextSecondary)
            .cornerRadius(20)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

struct TemplateCard: View {
    let template: HabitTemplate
    let onSelect: () -> Void
    
    var body: some View {
        Button(action: onSelect) {
            HStack(spacing: 16) {
                ZStack {
                    Circle()
                        .fill(Color(hex: template.colorHex).opacity(0.15))
                        .frame(width: 56, height: 56)
                    
                    Image(systemName: template.icon)
                        .font(.title2)
                        .foregroundColor(Color(hex: template.colorHex))
                }
                
                VStack(alignment: .leading, spacing: 4) {
                    HStack {
                        Text(template.name)
                            .font(.titleMedium)
                            .foregroundColor(.brandText)
                        
                        if template.suggestedTime != nil {
                            Image(systemName: "bell.fill")
                                .font(.caption2)
                                .foregroundColor(.brandWarning)
                        }
                    }
                    
                    Text(template.description)
                        .font(.caption)
                        .foregroundColor(.brandTextSecondary)
                        .lineLimit(2)
                    
                    HStack(spacing: 8) {
                        Label(template.category, systemImage: "folder.fill")
                            .font(.caption2)
                            .foregroundColor(Color(hex: template.colorHex))
                        
                        Text("•")
                            .foregroundColor(.brandTextSecondary)
                        
                        Text(template.frequency.displayName)
                            .font(.caption2)
                            .foregroundColor(.brandTextSecondary)
                        
                        if let time = template.suggestedTime {
                            Text("•")
                                .foregroundColor(.brandTextSecondary)
                            
                            Text(time)
                                .font(.caption2)
                                .foregroundColor(.brandWarning)
                        }
                    }
                }
                
                Spacer()
                
                Image(systemName: "plus.circle.fill")
                    .font(.title2)
                    .foregroundColor(.brandPrimary)
            }
            .padding(16)
            .background(Color.brandCard)
            .cornerRadius(16)
            .shadow(color: Color.black.opacity(0.05), radius: 8, x: 0, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

#Preview {
    HabitTemplateView { _ in }
}
