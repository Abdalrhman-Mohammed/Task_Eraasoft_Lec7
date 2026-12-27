class Animal {
  String name;
  int age;

  Animal(this.name, this.age);

  void eat() {
    print('The animal is eating.');
  }

  void makeSound() {
    print('The animal makes a sound.');
  }
}

class Dog extends Animal {
  Dog(super.name, super.age);

  @override
  void makeSound() {
    print('Woof Woof');
  }
}

class Cat extends Animal {
  Cat(super.name, super.age);

  @override
  void makeSound() {
    print('Meow');
  }
}

class Bird extends Animal {
  Bird(super.name, super.age);

  @override
  void makeSound() {
    print('Tweet Tweet');
  }
}

void main() {
  Dog dog = Dog('Rex', 3);
  Cat cat = Cat('Mimi', 2);
  Bird bird = Bird('Tweety', 1);

  dog.eat();
  dog.makeSound();

  cat.eat();
  cat.makeSound();

  bird.eat();
  bird.makeSound();
}