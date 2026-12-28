abstract class Transport {
  String name;
  double _speed;

  Transport(this.name, this._speed);

  double get speed => _speed;

  set speed(double value) {
    if (value < 0) {
      print('Скорость не может быть отрицательной');
      return;
    }
    _speed = value;
  }

  void move();

  void showInfo() {
    print('$name, скорость: $_speed км/ч');
  }
}

abstract interface class Refuelable {
  void refuel();
}

class Car extends Transport implements Refuelable {
  String brand;

  Car(String name, double speed, this.brand) : super(name, speed);

  @override
  void move() {
    print('Автомобиль едет по дороге');
  }

  @override
  void refuel() {
    print('Автомобиль заправлен');
  }
}

class Bicycle extends Transport {
  String type;

  Bicycle(String name, double speed, this.type) : super(name, speed);

  @override
  void move() {
    print('Велосипед движется');
  }
}

class Motorcycle extends Transport implements Refuelable {
  Motorcycle(String name, double speed) : super(name, speed);

  @override
  void move() {
    print('Мотоцикл едет по трассе');
  }

  @override
  void refuel() {
    print('Мотоцикл заправлен');
  }
}

void main() {
  final car1 = Car('Седан', 90, 'Toyota');

  final List<Transport> transports = [
    car1,
    Car('Хэтчбек', 70, 'Hyundai'),
    Car('Кроссовер', 110, 'Kia'),
    Bicycle('Городской', 18, 'city'),
    Bicycle('Горный', 25, 'mountain'),
    Motorcycle('Спортбайк', 140),
  ];

  for (final t in transports) {
    t.showInfo();
    t.move();
  }

  print('--- Проверка скорости ---');
  car1.speed = 120;
  car1.speed = -15;
  car1.showInfo();
}