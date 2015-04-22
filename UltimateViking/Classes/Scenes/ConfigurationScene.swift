//
//  ConfigurationScene.swift
//  CocosSwift
//
//  Created by Usuário Convidado on 18/03/15.
//  Copyright (c) 2015 Flameworks. All rights reserved.
//

import Foundation

// MARK: - Class Definition
class ConfigurationScene : CCScene {
    // MARK: - Public Objects
    
    // MARK: - Private Objects
    private let screenSize:CGSize = CCDirector.sharedDirector().viewSize()
    
    // MARK: - Life Cycle
    override init() {
        super.init()
        
        let nomes:String = "46475 - Caio Waquil \n"
                         + "46795 - Daniel Jordão \n"
                         + "47149 - Davis Amaral \n"
                         + "46809 - Leandro Pereira \n"
                         + "47126 - Mauricio Frasson \n"
                         + "46754 - Mozart Falcão"
        
        
        let bg1:CCSprite = CCSprite(imageNamed: "bgCenario-ipadhd.png")
        bg1.position = CGPointMake(0, 0)
        bg1.anchorPoint = CGPointMake(0, 0)
        self.addChild(bg1)

        let logoX:CGFloat = (self.screenSize.width/2) - 160
        let logoY:CGFloat = self.screenSize.height - 95
        let letras = ["C","R","E","D","I","T","S"]
        let achorpoint = CGPointMake(0.5, 0.5)
        
        SceneObjectsHelper.sharedInstance.writeImgLetter(logoX, y: logoY, anchorpoint: anchorPoint, letras: letras, origin: self)
        
        let backButton:CCButton = CCButton(title:"", spriteFrame:CCSprite.spriteWithImageNamed("home.png").spriteFrame)
        backButton.block = {_ in StateMachine.sharedInstance.changeScene(StateMachineScenes.GameScene, isFade:true)}
        backButton.position = CGPointMake(self.screenSize.width - 50, 125)
        backButton.anchorPoint = CGPointMake(1.0, 1.0)
        backButton.scale = 1
        backButton.block = {_ in StateMachine.sharedInstance.changeScene(StateMachineScenes.HomeScene, isFade:true)}
        self.addChild(backButton)
        
        let labelNomes:CCLabelTTF = CCLabelTTF(string: nomes, fontName: "Times New Roman", fontSize: 40.0)
        labelNomes.color = CCColor.brownColor()
        labelNomes.position = CGPointMake(self.screenSize.width/2, logoY - 300)
        labelNomes.anchorPoint = CGPointMake(0.5, 0.5)
        self.addChild(labelNomes)
        
    }
    
    override func onEnter() {
        // Chamado apos o init quando entra no director
        super.onEnter()
    }
    
    // Tick baseado no FPS
    override func update(delta: CCTime) {
        //...
    }
    
    // MARK: - Private Methods
    
    // MARK: - Public Methods
    
    // MARK: - Delegates/Datasources
    override func touchBegan(touch: UITouch!, withEvent event: UIEvent!) {

    }
    // MARK: - Death Cycle
    override func onExit() {
        // Chamado quando sai do director
        super.onExit()
    }
}