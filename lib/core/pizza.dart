class Pizza {
  String type;
  String size;

  String souse;

  bool hasCheese;
  bool hasTomato;
  bool hasOnion;
  bool hasPepper;
  bool hasLettuce;
  bool hasSpinach;

  Pizza(
    this.type,
    this.size,
    this.souse,
    this.hasCheese,
    this.hasTomato,
    this.hasOnion,
    this.hasPepper,
    this.hasLettuce,
    this.hasSpinach,
  );
}

class PizzaBuilder {
  String? type;
  String? size;

  String? souse;

  bool? hasCheese;
  bool? hasTomato;
  bool? hasOnion;
  bool? hasPepper;
  bool? hasLettuce;
  bool? hasSpinach;

  PizzaBuilder();

  PizzaBuilder addType(String type) {
    this.type = type;
    return this;
  }

  PizzaBuilder addSize(String size) {
    this.size = size;
    return this;
  }

  PizzaBuilder addSouse(String souse) {
    this.souse = souse;
    return this;
  }

  PizzaBuilder addHasCheese(bool hasCheese) {
    this.hasCheese = hasCheese;
    return this;
  }

  PizzaBuilder addHasTomato(bool hasTomato) {
    this.hasTomato = hasTomato;
    return this;
  }

  PizzaBuilder addHasOnion(bool hasOnion) {
    this.hasOnion = hasOnion;
    return this;
  }

  PizzaBuilder addHasPepper(bool hasPepper) {
    this.hasPepper = hasPepper;
    return this;
  }

  PizzaBuilder addHasLettuce(bool hasLettuce) {
    this.hasLettuce = hasLettuce;
    return this;
  }

  PizzaBuilder addHasSpinach(bool hasSpinach) {
    this.hasSpinach = hasSpinach;
    return this;
  }

  Pizza build() {
    return Pizza(
      type ?? "",
      size ?? "s",
      souse ?? "",
      hasCheese ?? false,
      hasTomato ?? false,
      hasOnion ?? false,
      hasPepper ?? false,
      hasLettuce ?? false,
      hasSpinach ?? false,
    );
  }
}

void main() {
  Pizza pizza = PizzaBuilder()
      .addType("type")
      .addSize("l")
      .addSouse("souse")
      .build();
}
