//
//  SceneObjectsHelper.swift
//  UltimateViking
//
//  Created by Leandro Pereira on 17/04/15.
//  Copyright (c) 2015 Flameworks. All rights reserved.
//

import Foundation

class SceneObjectsHelper{
    
    // MARK: - Singleton
	class var sharedInstance:SceneObjectsHelper {
	struct Static {
		static var instance: SceneObjectsHelper?
		static var token: dispatch_once_t = 0
		}

		dispatch_once(&Static.token) {
			Static.instance = SceneObjectsHelper()
		}
		return Static.instance!
	}
    
    //LAP - Helper to Writte texts using images
    func writeImgLetter(x:CGFloat, y:CGFloat, anchorpoint:CGPoint, letras:[String], origin:CCScene){
        var posX = x
        var posY = y
        
        for letra in letras {
            
            if (letra == "_"){
                posX += 30
                continue
            }
            
            let imgLetter = "letter" + letra + ".png"
            
            let img:CCSprite = CCSprite(spriteFrame: CCSprite.spriteWithImageNamed(imgLetter).spriteFrame)
            img.position = CGPointMake(posX, posY)
            img.anchorPoint = anchorpoint
            
            origin.addChild(img)
            
            posX = posX + img.contentSize.width + 5
            //posY = (posY == y ? posY - 15 : y)
        }
        
    }
    
    func writeImgLetter(x:CGFloat, y:CGFloat, anchorpoint:CGPoint, letras:[String], origin:CCScene, scale:Float){
        var posX = x
        var posY = y
        
        for letra in letras {
            
            if (letra == "_"){
                posX += 30
                continue
            }
            
            let imgLetter = "letter" + letra + ".png"
            
            let img:CCSprite = CCSprite(spriteFrame: CCSprite.spriteWithImageNamed(imgLetter).spriteFrame)
            img.position = CGPointMake(posX, posY)
            img.anchorPoint = anchorpoint
            img.scale = scale
            
            origin.addChild(img)
            
            posX = posX + img.contentSize.width + 5
            //posY = (posY == y ? posY - 15 : y)
        }
        
    }
}