import SwiftUI

struct CompareView: View {
    var car1: Car
    var car2: Car

    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                HStack {
                    VStack {
                        AsyncImage(url: URL(string: car1.image)) { image in
                            image.resizable().scaledToFit()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(height: 150)
                        Text("\(car1.brand) \(car1.model)")
                            .font(.headline)
                    }

                    VStack {
                        AsyncImage(url: URL(string: car2.image)) { image in
                            image.resizable().scaledToFit()
                        } placeholder: {
                            ProgressView()
                        }
                        .frame(height: 150)
                        Text("\(car2.brand) \(car2.model)")
                            .font(.headline)
                    }
                }

                Divider().padding(.vertical)

                VStack(spacing: 10) {
                    ComparisonRow(title: "Motor", left: car1.engine, right: car2.engine)
                    ComparisonRow(title: "HP", left: "\(car1.horsepower)", right: "\(car2.horsepower)")
                    ComparisonRow(title: "Yakıt", left: car1.fuel, right: car2.fuel)
                    ComparisonRow(title: "Yıl", left: "\(car1.year)", right: "\(car2.year)")
                    ComparisonRow(title: "Fiyat", left: "\(car1.price)₺", right: "\(car2.price)₺")
                }
                .padding()
                .background(Color.gray.opacity(0.1))
                .cornerRadius(12)
            }
            .padding()
        }
        .navigationTitle("Karşılaştırma")
        .navigationBarTitleDisplayMode(.inline)
    }
}
