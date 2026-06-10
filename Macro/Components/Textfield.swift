import SwiftUI

enum TextFieldType: Equatable{
    case standard
    case search
    case email
    case password
    case multiline

}

struct GlassTextField: View {
    @Binding var text: String
    var label: String? = nil
    var hint: String = "Enter text"
    var type: TextFieldType = .standard
    var customIcon: String? = nil                      // override icon if needed
    var isDisabled : Bool = false

    // Derive icon from type unless overridden
    private var resolvedIcon: String? {
        if let custom = customIcon { return custom }
        switch type {
        case .search:   return "magnifyingglass"
        case .email:    return "envelope"
        case .password: return "lock"
        default:        return nil
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            if let labelText = label {
                Text(labelText)
                    .font(.appHeadline)
                    .padding(.leading, 4)
            }

            HStack(alignment: .top, spacing: 12) {  // have icon
                if let icon = resolvedIcon {
                    Image(systemName: icon)
                        .foregroundStyle(.secondary)
                        .padding(.top, 2)  // nudge icon to align with first line
                }
                //password mode
              if type == .password {
                    SecureField(hint, text: $text)
                }
                //multiline mode
                else if type == .multiline {
                    TextField(hint, text: $text, axis: .vertical)
                        .keyboardType(.default)
                        .lineLimit(3...)
                }
                
                else {
                    TextField(hint, text: $text)
                        .keyboardType(type == .email ? .emailAddress : .default)
                        .submitLabel(type == .search ? .search : .done)
                }
            }
            .padding()
            .glassEffect(in: .rect(cornerRadius: 24))
           
                      .disabled(isDisabled)
        }
    }
}

    
#Preview {
    @Previewable @State  var text = ""
    GlassTextField(text: $text, label: "Username", hint:"Enter your username" ,isDisabled: true )
}
