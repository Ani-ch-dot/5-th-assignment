import UIKit

// 1.შექმენით მასივი `fruits`, რომელიც შეიცავს 5 ხილის სახელს. გამოიყენეთ `forEach` მეთოდი, რომ დაბეჭდოთ თითოეული ხილის სახელი ცალ-ცალკე ხაზზე.


var fruits = ["apple", "peach", "lychee", "banana", "strawberry"]

fruits.forEach { fruits in
    print(fruits)
}

// 2. დაწერეთ ფუნქცია `filterEvenNumbers`, რომელიც იღებს Int-ების მასივს და იყენებს `filter` მეთოდს, რომ დააბრუნოს ახალი მასივი მხოლოდ ლუწი რიცხვებით. გამოიძახეთ ეს ფუნქცია სხვადასხვა მასივებზე და დაბეჭდეთ შედეგები.

let intArray = [1, 3, 4, 6, 8, 9, 13, 65, 77]
let intArraySecond = [3, 5, 76, 87, 223, 5657, 224]

func filterEvenNumbers(numbers: [Int]) -> [Int] {
    return numbers.filter { $0 % 2 == 0 }
}

print(filterEvenNumbers(numbers: intArray))
print(filterEvenNumbers(numbers: intArraySecond))


// 3. დაწერეთ ფუნქცია sumOfUniqueSquares, რომელიც იღებს Int-ების მასივს, გადააქცევს მას Set-ად (რომ მოაშოროს დუბლიკატები), შემდეგ იყენებს map მეთოდს ყველა ელემენტის კვადრატში ასაყვანად, და ბოლოს reduce მეთოდს ჯამის გამოსათვლელად. გამოიძახეთ ეს ფუნქცია სხვადასხვა მასივებზე და დაბეჭდეთ შედეგები.

let someArray = [2, 3, 43, 2, 3, 43, 5, 5, 65, 65, 7, 8]

func sumOfUniqueSquares( numbers: [Int]) -> Int {
    return Array(Set(numbers))
        .map {$0 * $0}
        .reduce(0, +)
}

print(sumOfUniqueSquares(numbers: someArray))



// 4. შექმენით ორი Set fruitsA და fruitsB, რომელებიც შეიცავენ ხილების სახელებს (ზოგიერთი ხილი შეიძლება გვქონდეს ორივე სეტში). გამოიყენეთ Set-ის ოპერაციები (union, intersection, symmetricDifference) და forEach მეთოდი, რომ დაბეჭდოთ: 1) ყველა უნიკალური ხილი ორივე სეტიდან 2) ხილები, რომლებიც ორივე სეტში გვხვდება 3) ხილები, რომლებიც მხოლოდ ერთ სეტშია

var fruitsA:Set = ["apple", "peach", "lychee", "banana", "strawberry"]
var fruitsB:Set = ["peach", "lychee", "banana", "cherry"]

fruitsA.union(fruitsB).forEach { fruit in
    print(fruit)
}
fruitsA.intersection(fruitsB).forEach { fruit in
    print(fruit)
}
fruitsA.symmetricDifference(fruitsB).forEach { fruit in
    print(fruit)
}

// 5. შექმენით ორგანზომილებიანი მასივი `matrix`, რომელიც შეიცავს რამდენიმე Int მასივს. გამოიყენეთ `flatMap` მეთოდი, რომ გადააქციოთ ის ერთგანზომილებიან მასივად. დაბეჭდეთ ორიგინალი მატრიცა და მიღებული ბრტყელი მასივი.
let matrix: [[Int]] = [
    [2, 45, 643, 222],
    [32, 532, 234,22221]
]

let array = matrix.flatMap { $0 }

print(matrix)
print(array)

// 6. დაწერეთ ფუნქცია `processOptionalNumbers`, რომელიც იღებს `[Int?]` ტიპის მასივს (ოფციონალური Int-ების მასივი). გამოიყენეთ `compactMap`, რომ მიიღოთ ახალი მასივი, სადაც ყველა nil მნიშვნელობა მოშორებულია და დანარჩენი რიცხვები გაორმაგებულია. გამოიძახეთ ფუნქცია და დაბეჭდეთ შედეგი.
let numbers :[Int?] = [1, 4, 53, 112, 342, 11, 12, nil]

func processOptionalNumbers(numbers: [Int?]) -> [Int] {
    return numbers.compactMap { $0 != nil ? $0! * 2 : nil }
}

print(processOptionalNumbers(numbers: numbers))

// 7. შექმენით ფუნქცია, რომელიც დაითვლის და დაგვიბრუნებს მასივში არსებული სტრინგებიდან რამდენია პალინდრომი. პალინდრომი არის ტექსტი, რომელიც ორივე მხრიდან ერთნაირად იკითხება. (მაგ.: let array = [“ABA”, “AKKA”, “0101”] ამ მასივში არის ორი პალინდრომი, “ABA” და “AKKA”).

let arrayOfStrings = ["ABBA", "AKA", "0101", "LOKL"]

func funcForStrings(strings: [String]) -> Int {
    var count = 0
    for string in strings {
        if string == String(string.reversed()) {
            count += 1
        }
    }
    return count
}
print(funcForStrings(strings: arrayOfStrings))


/* 8. დაწერეთ ფუნქცია `groupWordsByLength`, რომელიც იღებს String-ების მასივს და იყენებს `reduce` მეთოდს, რომ დააჯგუფოს სიტყვები მათი სიგრძის მიხედვით Dictionary-ში. გამოიძახეთ ეს ფუნქცია სხვადასხვა სიტყვების მასივზე და დაბეჭდეთ შედეგი.

მაგალითად: input: ["apple", "banana", "kiwi", "grape", "strawberry"]

      output: [4: ["kiwi"], 5: ["apple", "grape"], 6: ["banana"], 10: ["strawberry"]] */


