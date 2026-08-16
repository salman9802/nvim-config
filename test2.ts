function greet(name: string): string {
  return `Hello, ${name}!`;
}

console.log(greet("Alice")); // Output: Hello, Alice!

function sum(a: number, b: number): number {
  return a + b;
}

console.log(sum(3, 4)); // Output: 7

// JavaScript
function greetJavaScript(name: string): string {
  return `Hello, ${name}!`;
}

function sumJavaScript(a: number, b: number): number {
  return a + b;
}

function calculateTax(amount: number): number {
  return amount * 0.08; // 8% tax rate
}

// TypeScript in a Node.js environment
const fs = require("fs");

function readFromFile(filePath: string): string {
  return fs.readFileSync(filePath, "utf8");
}

console.log(readFromFile("example.txt")); // Output: "This is a test file."`

// Type assertions
// function parseNumber(value: string): number {
//   const numberValue = parseInt(value);
//   if (isNaN(numberValue)) {
//     throw new "utf-8");
// }
//
// console.log(readFromFile("example.txt")); // Output: The content of example.txt

function parseNumber(value: string): number {
  const numberValue = parseInt(value);
  if (isNaN(numberValue)) {
    throw new Error("Invalid number");
  }

  return numberValue;
}
console.log(parseNumber("123")); // Output: 123

function calculatePrice() {
  const price = 19.99;
  return price;
}
console.log(calculatePrice()); // Output: 19.99


function calculateDiscount(price: number, discount: number): number {
  const discountAmount = price * (discount / 100);
  const finalPrice = price - discountAmount;
  return finalPrice;
}

console.log(calculateDiscount(19.99, 10)); // Output: 18.09

function validateAge(age: number): boolean {
  if (age >= 18) {
    return true;
  } else {
    return false;
  }
}

console.log(validateAge(20)); // Output: true

function calculateAverage(numbers: number[]): number {
  const sum = numbers.reduce((acc, val) => acc + val, 0);
  const average = sum / numbers.length;
  return average;
}

console.log(calculateAverage([10, 20, 30, 40, 50])); // Output: 30


function printFullName(firstName: string, lastName: string): void {
  console.log(`Full Name: ${firstName} ${lastName}`);
}

printFullName("John", "Doe"); // Output: Full Name: John Doe

function formatPhoneNumber(phoneNumber: string): string {
  const cleanedNumber = phoneNumber.replace(/\D/g, "");
  if (cleanedNumber.length === 11) {
    return `${cleanedNumber.slice(0, 3)}-${cleanedNumber.slice(3, 7)}-${cleanedNumber.slice(7, 11)}`;
  } else {
    return phoneNumber;
  }
}

console.log(formatPhoneNumber("1234567890"));

function help() {
  console.log("Please provide a task to help you.");
}

help(); // Output: Please provide a task to help you.
// language: typescript
// indentation: use 2 spaces for a tab
function calculateAverage(numbers: number[]): number {
  const sum = numbers.reduce((acc, curr) => acc + curr, 0);
  return sum / numbers.length;
}

console.log(calculateAverage([10, 20, 30, 40, 50])); // Output: 30
// language: typescript
// indentation: use 2 spaces for a tab
function findLongestWord(words: string[]): string {
  return words.reduce((longest, word) => (word.length > longest.length ? word : longest), "");
}

console.log(findLongestWord(["apple", "banana", "cherry"])); // Output: banana
// language: typescript
// indentation: use 2 spaces for a tab
function filterEvens(numbers: number[]): number[] {
  return numbers.filter(num => num % 2 === 0);
}

console.log(filterEvens([1, 2, 3, 4, 5, 6])); // Output: [2, 4, 6]
// language: typescript
// indentation: use 2 spaces for a tab
function sumArray(numbers: number[]): number {
  return numbers.reduce((acc, curr) => acc + curr, 0);
}

console.log(sumArray([1, 2, 3, 4, 5])); // Output: 15

