//
//  responseViewModel.swift
//  ChatterBot
//
//  Created by Sarubala on 26/02/24.
//

import Foundation
import CoreML
import NaturalLanguage

class BotResponse{
    static var shared : BotResponse = BotResponse()
    var mymodel : NLModel?
    
    init(){
        do{
            let mlmodel = try ChatBotTagger(configuration: MLModelConfiguration()).model
            self.mymodel = try NLModel(mlModel: mlmodel)
        }
        catch let error{
            print(error)
        }
    }
    
    
    func receiveResponse(message: String) -> String{
        let msg = message.lowercased()
        if (msg.contains("hello") || msg.contains("hi")){
            return "Hey! how can i help u?"
        }
        
        var result:String = "not found"
        let customTagScheme = NLTagScheme("Fruit")
        let tagger = NLTagger(tagSchemes: [customTagScheme])
        tagger.string = msg
        tagger.setModels([mymodel!], forTagScheme: customTagScheme)
        
        tagger.enumerateTags(in: msg.startIndex..<msg.endIndex, unit: .word,
                             scheme: customTagScheme, options: .omitWhitespace) { tag, tokenRange  in
            if let tag = tag {
                print("\(msg[tokenRange]): \(tag.rawValue)")
                if tag.rawValue == "fruit"{
                    result = findfruit(msg: String(msg[tokenRange]))
                }
            }
            return true
        }
        return result
    }
    
    func findfruit(msg : String)-> String{
            switch msg{
            case "orange":
                return "orange is a citrus fruit. it is round in shape. it is orange in color"
            case "banana":
                return "banana is yellow in color. banana contains nutrients for growth"
            case "apple":
                return "apple is red in color."
            case "papaya":
                return "papaya is orange in color"
            case "kiwi":
                return "kiwi is green in color"
            case "guava":
                return "guava is green in color"
            case "grapes":
                return "grapes are available in 2 colors. namely green and purple"
            default:
                return "sorry information not available for the fruit \(msg). Please give some other fruit"
            }
    }
}
