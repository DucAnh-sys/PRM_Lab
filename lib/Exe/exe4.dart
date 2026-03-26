
class Car {
  final String brand;

  Car(this.brand);

  Car.economy() : brand = "Generic Economy Car";

  String info() {
    return "Car brand: $brand";
  }
}

class ElectricCar extends Car {
  final int batteryPercent;

  ElectricCar(String brand, this.batteryPercent) : super(brand);

  @override
  String info() {
    return "ElectricCar brand: $brand, battery: $batteryPercent%";
  }
}

void Exe4() {

  Car car1 = Car("Toyota");
  Car car2 = Car.economy();
  ElectricCar ecar = ElectricCar("Tesla", 85);

  print(car1.info());
  print(car2.info());
  print(ecar.info());
}
