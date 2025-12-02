import Foundation

struct CarData {
    static let cars: [Car] = [
        Car(
            id: UUID(),
            brand: "BMW",
            model: "320i",
            year: 2022,
            horsepower: 170,
            engine: "2.0",
            fuel: "Benzin",
            price: 1450000,
            image: "https://via.placeholder.com/150"
        ),
        Car(
            id: UUID(),
            brand: "Mercedes",
            model: "C200",
            year: 2021,
            horsepower: 184,
            engine: "1.5",
            fuel: "Benzin",
            price: 1500000,
            image: "https://via.placeholder.com/150"
        ),
        Car(
            id: UUID(),
            brand: "Toyota",
            model: "Corolla",
            year: 2023,
            horsepower: 140,
            engine: "1.8",
            fuel: "Benzin",
            price: 400000,
            image: "https://via.placeholder.com/150"
        )
    ]
}
