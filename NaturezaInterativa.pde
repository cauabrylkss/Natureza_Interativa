import processing.video.*;
import ddf.minim.*;

Minim minim;
AudioPlayer player;
Movie video;

PImage arvore, sair,Componentes,Contribuicoes,Curiosidades,Funcoes,folhaComp,folhaFunc,folhaMeio,folhaCur,frutoComp,frutoFunc,frutoMeio,frutoCur,raizComp,raizFunc,raizMeio,raizCur,troncoComp,troncoFunc,troncoMeio,troncoCur,tela;
String estado = "inicio";
String proximoEstado = "inicio";

Float atualx = 0.0;
Float atualy = 0.0;
Float atualEscala = 1.0;

Float alvox = 0.0;
Float alvoy = 0.0;
Float alvoEscala = 1.0;

void setup(){
  size(600,800);
  video = new Movie(this, "video.mp4");
  minim = new Minim(this);
  player = minim.loadFile("fundo.mp3");
  player.loop();
  arvore = loadImage("arvore.png");
  sair = loadImage("sair.png");
  Componentes = loadImage("Componentes.png");
  Contribuicoes = loadImage("Contribuicoes.png");
  Curiosidades = loadImage("Curiosidades.png");
  Funcoes = loadImage("Funcoes.png");
  folhaComp = loadImage("CompFolha.png");
  folhaFunc = loadImage("FuncFolha.png");
  folhaMeio = loadImage("ContFolha.png");
  folhaCur = loadImage("CurioFolha.png");
  frutoComp = loadImage("CompFrutos.png");
  frutoFunc = loadImage("FuncFrutos.png");
  frutoMeio = loadImage ("ContFrutos.png");
  frutoCur = loadImage ("CurioFrutos.png");
  raizComp = loadImage("CompRaiz.png");
  raizFunc = loadImage("FuncRaiz.png");
  raizMeio = loadImage("ContRaiz.png");
  raizCur = loadImage("CurioRaiz.png");
  troncoComp = loadImage("CompTronco.png");
  troncoFunc = loadImage("FuncTronco.png");
  troncoMeio = loadImage("ContTronco.png");
  troncoCur = loadImage("CurioTronco.png");
  tela = loadImage("telainicial.png");
  textSize(20);
  fill(0);
}
void draw(){
  background(255);
  
  atualx = lerp(atualx, alvox, 0.1);
  atualy = lerp(atualy, alvoy, 0.1);
  atualEscala = lerp(atualEscala, alvoEscala, 0.1);
  
  pushMatrix();
  translate(atualx, atualy);
  scale(atualEscala);
  image(arvore,0,0,600,800);
  popMatrix();
  image(sair,0,0,50,50);
  
  if (estado == "inicio") {
    image(tela,0,0,600,800);

  
  }else if (estado == "normal") {
    image(arvore,0,0,600,800);//imagem do fundo
    image(sair,0,0,50,50);
    text("clique nas partes da arvore para receber mais informações", 60, 20);
    video.pause();
    video.jump(0);
    player.play();

    
  } else if (estado == "folhas") {
    image(Componentes,200,100,200,100);
    image(Funcoes,200,250,200,100);
    image(Contribuicoes,200,400,200,100);
    image(Curiosidades,200,550,200,100);
  } else if (estado == "folhasComp") {
    image(folhaComp,100,100,400,600);
  }else if (estado == "folhasFunc") {
    image(folhaFunc,100,100,400,600);
  }else if (estado == "folhasMeio") {
    image(folhaMeio,100,100,400,600);
  }else if (estado == "folhasCur") {
    image(folhaCur,100,100,400,600);
    
        
  }else if (estado == "tronco") {
    image(Componentes,200,100,200,100);
    image(Funcoes,200,250,200,100);
    image(Contribuicoes,200,400,200,100);
    image(Curiosidades,200,550,200,100);
  } else if (estado == "troncoComp") {
    image(troncoComp,100,100,400,600);
  }else if (estado == "troncoFunc") {
    image(troncoFunc,100,100,400,600);
  }else if (estado == "troncoMeio") {
    image(troncoMeio,100,100,400,600);
  }else if (estado == "troncoCur") {
    image(troncoCur,100,100,400,600);
    
    
  }else if (estado == "raizes") {
    image(Componentes,200,100,200,100);
    image(Funcoes,200,250,200,100);
    image(Contribuicoes,200,400,200,100);
    image(Curiosidades,200,550,200,100);
  } else if (estado == "raizesComp") {
    image(raizComp,100,100,400,600);
  }else if (estado == "raizesFunc") {
    image(raizFunc,100,100,400,600);
  }else if (estado == "raizesMeio") {
    image(raizMeio,100,100,400,600);
  }else if (estado == "raizesCur") {
    image(raizCur,100,100,400,600);
    
    
  }else if (estado == "maca") {
    image(Componentes,200,100,200,100);
    image(Funcoes,200,250,200,100);
    image(Contribuicoes,200,400,200,100);
    image(Curiosidades,200,550,200,100);
  } else if (estado == "macaComp") {
    image(frutoComp,100,100,400,600);
  }else if (estado == "macaFunc") {
    image(frutoFunc,100,100,400,600);
  }else if (estado == "macaMeio") {
    image(frutoMeio,100,100,400,600);
  }else if (estado == "macaCur") {
    image(frutoCur,100,100,400,600);
  
  }else if (estado == "video") {
    video.play();
    player.pause();  
    image(video,0,200,600,400); 
  }
}

void mousePressed() {
  //ESTADO
  if (estado.equals("normal")) { //FUNCOES TELA PRINCIPAL
    if (mouseX > 50 && mouseX < 550 && mouseY > 30 && mouseY < 270) {
      proximoEstado = "folhas";
    } else if (mouseX > 275 && mouseX < 330 && mouseY > 330 && mouseY < 530) {
      proximoEstado = "tronco";
    } else if (mouseX > 50 && mouseX < 580 && mouseY > 530 && mouseY < 750) {
      proximoEstado = "raizes";
    } else if ((mouseX > 330 && mouseX < 485 && mouseY > 270 && mouseY < 360) || (mouseX > 75 && mouseX < 275 && mouseY > 270 && mouseY < 360)) {
      proximoEstado = "maca";
    } else if (mouseX > 20 && mouseX < 160 && mouseY > 406 && mouseY < 486) {
      proximoEstado = "video";
    } else if (mouseX < 50 && mouseY < 50) {
      proximoEstado = "inicio";
    }
  } else if(estado.equals("folhas")) { //BOTOES PARA O ESTADO FOLHA
    if (mouseX > 200 && mouseX < 400 && mouseY > 100 && mouseY < 200) {
      proximoEstado = "folhasComp";
    } else if (mouseX > 200 && mouseX < 400 && mouseY > 250 && mouseY < 350) {
      proximoEstado = "folhasFunc";
    } else if (mouseX > 200 && mouseX < 400 && mouseY > 400 && mouseY < 500) {
      proximoEstado = "folhasMeio";
    } else if (mouseX > 200 && mouseX < 400 && mouseY > 550 && mouseY < 650) {
      proximoEstado = "folhasCur";
    }else if (mouseX < 50 && mouseY < 50) {
      proximoEstado = "normal";
    }
  } else if (estado.equals("folhasComp") || estado.equals("folhasFunc") || estado.equals("folhasMeio") || estado.equals("folhasCur")) {
    if (mouseX < 50 && mouseY < 50) {
      proximoEstado = "folhas";
    }
  } else if(estado.equals("tronco")) { //BOTOES PARA O ESTADO TRONCO
    if (mouseX > 200 && mouseX < 400 && mouseY > 100 && mouseY < 200) {
      proximoEstado = "troncoComp";
    } else if (mouseX > 200 && mouseX < 400 && mouseY > 250 && mouseY < 350) {
      proximoEstado = "troncoFunc";
    } else if (mouseX > 200 && mouseX < 400 && mouseY > 400 && mouseY < 500) {
      proximoEstado = "troncoMeio";
    } else if (mouseX > 200 && mouseX < 400 && mouseY > 550 && mouseY < 650) {
      proximoEstado = "troncoCur";
    }else if (mouseX < 50 && mouseY < 50) {
      proximoEstado = "normal";
    }
  } else if (estado.equals("troncoComp") || estado.equals("troncoFunc") || estado.equals("troncoMeio") || estado.equals("troncoCur")) {
    if (mouseX < 50 && mouseY < 50) {
      proximoEstado = "tronco";
    }
  } else if(estado.equals("raizes")) { //BOTOES PARA O ESTADO RAIZES
    if (mouseX > 200 && mouseX < 400 && mouseY > 100 && mouseY < 200) {
      proximoEstado = "raizesComp";
    } else if (mouseX > 200 && mouseX < 400 && mouseY > 250 && mouseY < 350) {
      proximoEstado = "raizesFunc";
    } else if (mouseX > 200 && mouseX < 400 && mouseY > 400 && mouseY < 500) {
      proximoEstado = "raizesMeio";
    } else if (mouseX > 200 && mouseX < 400 && mouseY > 550 && mouseY < 650) {
      proximoEstado = "raizesCur";
    }else if (mouseX < 50 && mouseY < 50) {
      proximoEstado = "normal";
    }
  } else if (estado.equals("raizesComp") || estado.equals("raizesFunc") || estado.equals("raizesMeio") || estado.equals("raizesCur")) {
    if (mouseX < 50 && mouseY < 50) {
      proximoEstado = "raizes";
    }
  } else if(estado.equals("maca")) { //BOTOES PARA O ESTADO MACA
    if (mouseX > 200 && mouseX < 400 && mouseY > 100 && mouseY < 200) {
      proximoEstado = "macaComp";
    } else if (mouseX > 200 && mouseX < 400 && mouseY > 250 && mouseY < 350) {
      proximoEstado = "macaFunc";
    } else if (mouseX > 200 && mouseX < 400 && mouseY > 400 && mouseY < 500) {
      proximoEstado = "macaMeio";
    } else if (mouseX > 200 && mouseX < 400 && mouseY > 550 && mouseY < 650) {
      proximoEstado = "macaCur";
    }else if (mouseX < 50 && mouseY < 50) {
      proximoEstado = "normal";
    }
  } else if (estado.equals("macaComp") || estado.equals("macaFunc") || estado.equals("macaMeio") || estado.equals("macaCur")) {
    if (mouseX < 50 && mouseY < 50) {
      proximoEstado = "maca";
    }
  }else if (estado.equals("inicio")) {
    if (mouseX > 94 && mouseX < 486 && mouseY > 374 && mouseY < 497) {
      proximoEstado = "normal";    
    }
  }else if (estado.equals("video")) {
    if (mouseX < 50 && mouseY < 50) {
      proximoEstado = "normal";
  }
}
  
  
  
  
  
  //ESCALAS
  if(proximoEstado.equals("normal")){
   alvox = 0.0;
   alvoy = 0.0;
   alvoEscala = 1.0;
  } else if(proximoEstado.equals("folhas")){
   alvox = -50.0;
   alvoy = -30.0;
   alvoEscala = 2.0;
  }else if(proximoEstado.equals("tronco")){
   alvox = -500.0;
   alvoy = -600.0;
   alvoEscala = 2.5;
  }else if(proximoEstado.equals("raizes")){
   alvox = -50.0;
   alvoy = -1000.0;
   alvoEscala = 2.3;
  }else if(proximoEstado.equals("maca")){
    alvox = -700.0;
    alvoy = -500.0;
    alvoEscala = 2.5;
  }
  estado = proximoEstado;
}

void movieEvent(Movie video) {
  video.read();
}
