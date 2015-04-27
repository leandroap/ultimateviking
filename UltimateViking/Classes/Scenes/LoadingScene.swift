//
//  LoadingScene.swift
//  CocosSwift
//
//  Created by Thales Toniolo on 10/09/14.
//  Copyright (c) 2014 Flameworks. All rights reserved.
//
import Foundation

// MARK: - Class Definition
class LoadingScene : CCScene {
	// MARK: - Public Objects

	// MARK: - Private Objects
	private let screenSize:CGSize = CCDirector.sharedDirector().viewSize()
    
    private let intro = [
        "Após anos de pilhagem os vikings da ilha de Drifandi ",
        "conquistaram muitos inimigos, a maioria deles piratas.",
        "Porém tinham uma vantagem, apenas os moradores ",
        "desta ilha conheciam sua localização.",
        "Um dia, após pilharem um navio em alto mar, ",
        "o papagaio do capitão, sem ser notado, ",
        "ocultou-se no navio viking, e após chegarem na ilha, ",
        "retornou ao capitão e os guiou até a ilha de Drifandi. ",
        "Chegando sem serem notados, destruíram todos os ",
        "guerreiros e seus suprimentos. ",
        "Apenas o viking mais bravo da ilha sobreviveu,",
        " “Agnar o Guerreiro”. ",
        "Agnar era um méstre na arte do machado, ",
        "e aproveitando tudo que lhe restará ",
        "jurou defender com sua vida o que restou de Drifandi."]
    
    private let title = "The Ultimate Viking"

	// MARK: - Life Cycle
	override init() {
		super.init()

        var posY = self.screenSize.height - 45
        var posX = self.screenSize.width/2
        
        let label:CCLabelTTF = CCLabelTTF(string: self.title, fontName: "Chalkduster", fontSize: 36.0)
        label.color = CCColor.greenColor()
        label.position = CGPointMake(posX, posY)
        label.anchorPoint = CGPointMake(0.5, 0.5)
        self.addChild(label)
        
        posY -= 75
        
		// Label loading
        for (var i:Int = 0; i < self.intro.count; i++){
            
            let label:CCLabelTTF = CCLabelTTF(string: self.intro[i], fontName: "Chalkduster", fontSize: 30.0)
            label.color = CCColor.greenColor()
            label.position = CGPointMake(posX, posY)
            label.anchorPoint = CGPointMake(0.5, 0.5)
            self.addChild(label)
            
            posY -= 40
        }

        let homeButton:CCButton = CCButton(title:"", spriteFrame:CCSprite.spriteWithImageNamed("arrowRight.png").spriteFrame)
        homeButton.block = {_ in StateMachine.sharedInstance.changeScene(StateMachineScenes.GameScene, isFade:true)}
        homeButton.position = CGPointMake(self.screenSize.width - 20, 75)
        homeButton.anchorPoint = CGPointMake(1.0, 1.0)
        homeButton.scale = 0.7
        homeButton.block = {_ in StateMachine.sharedInstance.changeScene(StateMachineScenes.HomeScene, isFade:true)}
        self.addChild(homeButton)
        
		DelayHelper.sharedInstance.callBlock({ _ in
			StateMachine.sharedInstance.changeScene(StateMachineScenes.HomeScene, isFade:true)
		}, withDelay: 50.0)
	}

	override func onEnter() {
		// Chamado apos o init quando entra no director
		super.onEnter()
	}

	// MARK: - Private Methods

	// MARK: - Public Methods

	// MARK: - Delegates/Datasources

	// MARK: - Death Cycle
	override func onExit() {
		// Chamado quando sai do director
		super.onExit()
	}
}
