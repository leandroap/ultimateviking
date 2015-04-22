//
//  PirataPeixe.swift
//  UltimateViking
//
//  Created by Leandro Pereira on 21/04/15.
//  Copyright (c) 2015 Flameworks. All rights reserved.
//
// MARK: - Class Definition
class PirataPeixe : CCSprite {
    // MARK: - Public Objects
    var life:CGFloat = 3
    let hp:CGFloat = 7
    var speed:CGFloat = 3
    var gameSceneRef:GameScene?
    
    // MARK: - Private Objects
    var actualPirateFrame:Int = 0;
    var pirate:CCSprite = CCSprite();
    
    // MARK: - Life Cycle
    override init() {
        super.init()
        
        // Configuracoes default
        
        CCSpriteFrameCache.sharedSpriteFrameCache().addSpriteFramesWithFile("PirataPeixe-ipadhd.plist",
            textureFilename:"PirataPeixe-ipadhd.png")
        let ccFrameName2:CCSpriteFrame = CCSpriteFrame.frameWithImageNamed("Pirata 20001.png") as! CCSpriteFrame
        let pirateFishSprite:CCSprite = CCSprite.spriteWithSpriteFrame(ccFrameName2) as! CCSprite
        
        self.physicsBody = CCPhysicsBody(rect: CGRectMake(0, 0, pirateFishSprite.contentSize.width, pirateFishSprite.contentSize.height), cornerRadius: 0.0)
        self.physicsBody.type = CCPhysicsBodyType.Kinematic
        self.physicsBody.friction = 1.0
        self.physicsBody.elasticity = 0.1
        self.physicsBody.mass = 100.0
        self.physicsBody.density = 100.0
        self.physicsBody.collisionType = "PirataPeixe"
        self.physicsBody.collisionCategories = ["PirataPeixe"]
        self.physicsBody.collisionMask = ["DeadLine","PlayerShot"]
        
        //self.addChild(pirateOneLegSprite)
    }
    
    override init(CGImage image: CGImage!, key: String!) {
        super.init(CGImage: image, key: key)
    }
    
    override init(spriteFrame: CCSpriteFrame!) {
        super.init(spriteFrame: spriteFrame)
    }
    
    override init(texture: CCTexture!) {
        super.init(texture: texture)
    }
    
    override init(texture: CCTexture!, rect: CGRect) {
        super.init(texture: texture, rect: rect)
    }
    
    override init(texture: CCTexture!, rect: CGRect, rotated: Bool) {
        super.init(texture: texture, rect: rect, rotated: rotated)
    }
    
    override init(imageNamed imageName: String!) {
        super.init(imageNamed: imageName)
    }
    
    override func onEnter() {
        // Chamado apos o init quando entra no director
        super.onEnter()
    }
    
    override func update(delta: CCTime) {
        
        var frame:NSString
        
        switch(self.actualPirateFrame) {
        case 1: frame="Pirata 20001.png"; break;
        case 2: frame="Pirata 20002.png"; break;
        case 3: frame="Pirata 20003.png"; break;
        case 4: frame="Pirata 20004.png"; break;
        case 5: frame="Pirata 20005.png"; break;
        case 6: frame="Pirata 20006.png"; break;
        case 7: frame="Pirata 20007.png"; break;
        case 8: frame="Pirata 20008.png"; break;
        case 9: frame="Pirata 20009.png"; break;
        case 10: frame="Pirata 20010.png"; break;
        case 11: frame="Pirata 20011.png"; break;
        case 12: frame="Pirata 20012.png"; break;
        case 13: frame="Pirata 20013.png"; break;
        case 14: frame="Pirata 20014.png"; break;
        case 15: frame="Pirata 20015.png"; break;
        case 16: frame="Pirata 20016.png"; break;
        case 17: frame="Pirata 20017.png"; break;
        case 18: frame="Pirata 20018.png"; break;
        default:frame="Pirata 20001.png"; break;
        }
        
        self.spriteFrame = CCSprite(imageNamed: frame as String).spriteFrame;
        //stoneWater.scale = 0.5
        self.actualPirateFrame++;
        if(self.actualPirateFrame > 18){
            self.actualPirateFrame = 1;
        }
        
    }
    
    // MARK: - Private Methods
    
    // MARK: - Public Methods
    
    // MARK: - Delegates/Datasources
    
    // MARK: - Death Cycle
    deinit {
        // Chamado no momento de desalocacao
    }
}