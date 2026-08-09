import processing.serial.*;

Serial myPort;


float angle = 0;
float distance = -1;


ArrayList<Target> targets = new ArrayList<Target>();


void setup(){

  size(1000,650);

  println(Serial.list());


  myPort = new Serial(this,
  "/dev/cu.usbmodem1301",
  9600);


  myPort.bufferUntil('\n');


}



void draw(){

  background(0);


  translate(width/2,height-100);


  drawRadar();


  drawSweep();


  drawTargets();


  drawInfo();


}




// Draw the radar interface

void drawRadar(){


  stroke(0,150,0);

  strokeWeight(2);

  noFill();



  arc(0,0,900,900,PI,TWO_PI);

  arc(0,0,700,700,PI,TWO_PI);

  arc(0,0,500,500,PI,TWO_PI);

  arc(0,0,300,300,PI,TWO_PI);



  line(-450,0,450,0);



  line(
  0,
  0,
  -450*cos(radians(45)),
  -450*sin(radians(45))
  );


  line(
  0,
  0,
  450*cos(radians(45)),
  -450*sin(radians(45))
  );


}



// Draw the rotating green radar sweep


void drawSweep(){


  stroke(0,255,0);

  strokeWeight(4);


  line(
  0,
  0,
  450*cos(radians(angle)),
  -450*sin(radians(angle))
  );


}





// Draw detected targets only


void drawTargets(){


  for(int i=targets.size()-1;i>=0;i--){


    Target t = targets.get(i);



    t.display();



    t.life -=2;



    if(t.life <=0){

      targets.remove(i);

    }


  }



}





// Receive serial data from Arduino


void serialEvent(Serial myPort){


  String data =
  myPort.readStringUntil('\n');



  if(data != null){


    data = trim(data);



    String values[] =
    split(data,',');



    if(values.length==2){


      angle =
      float(values[0]);


      distance =
      float(values[1]);



     // Detect objects within the detection range
      if(distance >0 && distance <=50){


        float x =
        distance*6*
        cos(radians(angle));


        float y =
        -distance*6*
        sin(radians(angle));



        targets.add(
        new Target(x,y)
        );


      }


    }


  }


}





// Display radar information panel

void drawInfo(){


  resetMatrix();


  fill(0,255,0);

  textSize(22);



  text(
  "MILITARY RADAR SYSTEM",
  30,
  40);



  text(
  "ANGLE : "
  +nf(angle,0,0)
  +" deg",
  30,
  80);



  text(
  "DISTANCE : "
  +nf(distance,0,0)
  +" cm",
  30,
  115);



  if(distance>0 && distance<=50){


    fill(255,0,0);


    text(
    "TARGET DETECTED",
    30,
    160);


  }

  else{


    fill(0,255,0);


    text(
    "AREA CLEAR",
    30,
    160);

  }

}



class Target{


 float x;

 float y;

 int life=255;



 Target(float x,float y){

  this.x=x;

  this.y=y;

 }



 void display(){


   noStroke();


   fill(255,0,0,life);



   ellipse(
   x,
   y,
   16,
   16
   );



 }

}
