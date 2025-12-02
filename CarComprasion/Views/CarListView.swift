import SwiftUI

struct CarListView: View {
    @Binding var isLoggedIn: Bool
    @State private var cars: [Car] = CarData.cars
    @State private var selectedCars: [Car] = []
    @State private var presentCompare: Bool = false

    var body: some View {
        NavigationStack {
            List(cars) { car in
                HStack {
                    AsyncImage(url: URL(string: car.image)) { phase in
                        switch phase {
                        case .empty:
                            ProgressView()
                                .frame(width: 80, height: 60)
                        case .success(let image):
                            image
                                .resizable()
                                .scaledToFill()
                                .frame(width: 80, height: 60)
                                .clipped()
                        case .failure:
                            Color.gray.opacity(0.2)
                                .overlay(Image(systemName: "photo").foregroundColor(.gray))
                                .frame(width: 80, height: 60)
                        @unknown default:
                            Color.gray.opacity(0.2)
                                .frame(width: 80, height: 60)
                        }
                    }
                    .cornerRadius(8)

                    VStack(alignment: .leading) {
                        Text("\(car.brand) \(car.model)")
                            .font(.headline)
                        Text("Fiyat: \(car.price)₺")
                            .font(.subheadline)
                    }

                    Spacer()

                    Button(action: {
                        toggleSelection(car)
                    }) {
                        Image(systemName: selectedCars.contains(where: { $0.id == car.id }) ? "checkmark.square" : "square")
                    }
                    .buttonStyle(.plain)
                }
            }
            .navigationTitle("Araçlar")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Çıkış") {
                        isLoggedIn = false
                    }
                }
                
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Karşılaştır") {
                        presentCompare = selectedCars.count == 2
                    }
                    .disabled(selectedCars.count != 2)
                }
            }
            .navigationDestination(isPresented: $presentCompare) {
                if selectedCars.count == 2 {
                    CompareView(car1: selectedCars[0], car2: selectedCars[1])
                } else {
                    Text("Lütfen 2 araç seçin")
                }
            }
        }
    }

    private func toggleSelection(_ car: Car) {
        if let index = selectedCars.firstIndex(where: { $0.id == car.id }) {
            selectedCars.remove(at: index)
        } else if selectedCars.count < 2 {
            selectedCars.append(car)
        }
    }
}
