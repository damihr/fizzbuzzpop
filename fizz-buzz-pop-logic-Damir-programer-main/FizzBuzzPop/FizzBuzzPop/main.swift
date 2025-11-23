//
//  main.swift
//  FizzBuzzPop
//
//  Created by Damir Kamalov on 27.01.2025.
//

import Foundation



func playGame() {
    
    print("""
    Welcome to the FizzBuzzPop!
    Easy rules:
    If the number can be divided by 3 say Fizz
    If the number can be divided by 5 say Buzz
    If the number can be divided by 7 say Pop
    
    Remember, you can also combine Fizz , Buzz and Pop.
    """)
    
    var isgoing = true
    while isgoing {
        
        let randomChoice = Int.random(in: 1...1000)
        print("""
        YOUR NUMBER IS:\(randomChoice)
        YOUR ANSWER :
        """)
        
        var answer = ""
        if (randomChoice%3==0){
            answer=answer+"Fizz"
        }
        
        if (randomChoice%5==0){
            if (answer==""){
            answer="Buzz"
            }
            else {
                answer+=" Buzz"
            }
        }
        if (randomChoice%7==0){
            if (answer==""){
            answer="Pop"
            }
            else { answer+=" Pop"}
        }
        if answer == ""{
            answer="nothing"
        }
        var userans = ""
        userans+=readLine()!
        if (userans==answer){
            print("You are right!")
        }
        else {
            print("Aw, you are wrong :(. The actual answer was: \(answer)")
        }
        
    print("Do you want to play again? Y/N")
        var again=""
        while true {
            let input=readLine()!
            if (input=="Y" || input=="N"){
                again=input
                break
            }
            else {
                print("Please say Y or N")
            }
        }
        if (again=="N"){
            isgoing=false
            print("See you next time then!")
        }
        
    }
}

playGame()
