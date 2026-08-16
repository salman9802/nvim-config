function greet(name: string) {

  console.log(`Hello, ${name}!`);

  return name;
}

const name = greet("Alice");
console.log(`The name you entered is: ${name}`);

function calculatePrice(amount: number, discountRate: number): number {
  const priceAfterDiscount = amount - (amount * discountRate);

  return priceAfterDiscount;
}

const totalCost = calculatePrice(100, 0.2);
console.log(`Total cost after 20% discount is: $${totalCost}`);

function sum(a: number, b: number): number {
  return a + b;
}

const result = sum(5, 7);
console.log(`The sum of 5 and 7 is: ${result}`);

function reverseString(str: string): string {
  return str.split("").reverse().join("");
}

const reversed = reverseString("Hello");
console.log(`Reversed string is: ${reversed}`);

