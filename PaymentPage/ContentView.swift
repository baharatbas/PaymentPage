import SwiftUI

struct ContentView: View {
    @State private var cardHolder = ""
    @State private var cardNumber = ""
    @State private var expiryMonth = ""
    @State private var expiryYear = ""
    @State private var cvc = ""

    let months = Array(1...12).map { String(format: "%02d", $0) }
    let years = Array(2025...2035).map { String($0) }

    var body: some View {
        VStack(spacing: 20) {
            // Başlık
            VStack {
                Text("LingoPod Yazılım A.Ş.")
                    .font(.title2)
                    .bold()
                Text("Güvenli Ödeme Sayfası")
                    .font(.subheadline)
                    .foregroundColor(.gray)
            }
            .padding(.bottom, 20)

            // Kart sahibi adı
            VStack(alignment: .leading) {
                Text("Kart Sahibinin Adı")
                    .font(.caption)
                    .bold()
                TextField("Kredi Sahibi Adı", text: $cardHolder)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
            }

            // Kart numarası
            VStack(alignment: .leading) {
                Text("Kart Numarası")
                    .font(.caption)
                    .bold()
                TextField("Kredi Kart Numarası (16 Hane)", text: $cardNumber)
                    .keyboardType(.numberPad)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                    .onChange(of: cardNumber){ newValue in
                        let filtered = newValue.filter {"0123456789".contains($0)}
                        if filtered.count > 16{
                            cardNumber = String(filtered.prefix(16))
                        }
                        else{
                            cardNumber = filtered
                        }
                    }
            }

            // AY / YIL / CVC
            HStack {
                VStack(alignment: .leading) {
                    Text("AY").font(.caption).bold()
                    Picker("AY", selection: $expiryMonth) {
                        ForEach(months, id: \.self) { month in
                            Text(month)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                }

                VStack(alignment: .leading) {
                    Text("YIL").font(.caption).bold()
                    Picker("YIL", selection: $expiryYear) {
                        ForEach(years, id: \.self) { year in
                            Text(year)
                        }
                    }
                    .pickerStyle(MenuPickerStyle())
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(8)
                }

                VStack(alignment: .leading) {
                    Text("CVC").font(.caption).bold()
                    TextField("CVC", text: $cvc)
                        .keyboardType(.numberPad)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                        .onChange(of: cvc) { newValue in
                            let filtered = newValue.filter {"0123456789".contains($0)}
                            if filtered.count > 3{
                                cvc = String(filtered.prefix(3))
                            }else{
                                cvc = filtered
                            }
                        }
                }
            }

            // Tutar
            HStack {
                Text("Tutar:")
                    .bold()
                Spacer()
                Text("10.000 ₺")
                    .font(.title3)
                    .bold()
            }
            .padding(.vertical)

            // ÖDE Butonu
            Button(action: {
                print("Ödeme yapılıyor...")
            }) {
                Text("ÖDE")
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .cornerRadius(10)
            }
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
