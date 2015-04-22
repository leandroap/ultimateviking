//
//  PirataPerneta.swift
//  UltimateViking
//
//  Created by Leandro Pereira on 21/04/15.
//  Copyright (c) 2015 Flameworks. All rights reserved.
//
//================================ CCSprite Subclass
// MARK: - Class Definition
class PirataPerneta : CCSprite {
    // MARK: - Public Objects
    var life:CGFloat = 7
    let hp:CGFloat = 3
    var speed:CGFloat = 6
    var gameSceneRef:GameScene?
    
    // MARK: - Private Objects
    var actualPirateFrame:Int = 0;
    var pirate:CCSprite = CCSprite();
    
    // MARK: - Life Cycle
    override init() {
        super.init()
        
        // Configuracoes default

        CCSpriteFrameCache.sharedSpriteFrameCache().addSpriteFramesWithFile("PirataPerneta-ipadhd.plist",
            textureFilename:"PirataPerneta-ipadhd.png")
        let ccFrameName1:CCSpriteFrame = CCSpriteFrame.frameWithImageNamed("Pirata 10001.png") as! CCSpriteFrame
        let pirateOneLegSprite:CCSprite = CCSprite.spriteWithSpriteFrame(ccFrameName1) as! CCSprite
        
        self.physicsBody = CCPhysicsBody(rect: CGRectMake(0, 0, pirateOneLegSprite.contentSize.width, pirateOneLegSprite.contentSize.height), cornerRadius: 0.0)
        self.physicsBody.type = CCPhysicsBodyType.Kinematic
        self.physicsBody.friction = 1.0
        self.physicsBody.elasticity = 0.1
        self.physicsBody.mass = 100.0
        self.physicsBody.density = 100.0
        self.physicsBody.collisionType = "PirataPerneta"
        self.physicsBody.collisionCategories = ["PirataPerneta"]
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
            case 1: frame="Pirata 10001.png"; break;
            case 2: frame="Pirata 10002.png"; break;
            case 3: frame="Pirata 10003.png"; break;
            case 4: frame="Pirata 10004.png"; break;
            case 5: frame="Pirata 10005.png"; break;
            case 6: frame="Pirata 10006.png"; break;
            case 7: frame="Pirata 10007.png"; break;
            case 8: frame="Pirata 10008.png"; break;
            case 9: frame="Pirata 10009.png"; break;
            case 10: frame="Pirata 10010.png"; break;
            case 11: frame="Pirata 10011.png"; break;
            case 12: frame="Pirata 10012.png"; break;
            case 13: frame="Pirata 10013.png"; break;
            case 14: frame="Pirata 10014.png"; break;
            case 15: frame="Pirata 10015.png"; break;
            case 16: frame="Pirata 10016.png"; break;
            case 17: frame="Pirata 10017.png"; break;
            case 18: frame="Pirata 10018.png"; break;
            default:frame="Pirata 10001.png"; break;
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