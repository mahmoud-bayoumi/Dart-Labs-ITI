class Pet {
  String name;
  Pet(this.name);
}

class Dog extends Pet with Walkable, Swimmable {
  Dog(super.name);

  @override
  void walk() {
    print("Dog Walking...");
  }

  @override
  void swim() {
    print("Dog Swimming...");
  }
}

class Cat extends Pet with Walkable, Swimmable {
  Cat(super.name);

  @override
  void walk() {
    print("Cat Walking...");
  }

  @override
  void swim() {
    print("Cat Swimming...");
  }
}

class Parrot extends Pet with Flyable, Talkable {
  Parrot(super.name);

  @override
  void walk() {
    print("Parrot Walking...");
  }

  @override
  void talk() {
    print("Parrot Talking...");
  }
}

mixin Walkable {
  void walk() {
    print("Walking...");
  }
}

mixin Swimmable {
  void swim() {
    print("Swimming...");
  }
}

mixin Flyable {
  void fly() {
    print("Flying...");
  }
}

mixin Talkable {
  void talk() {
    print("Talking...");
  }
}
