void Exe3(){
  int mark = 36;

  if(mark <= 3){
    print("Fail");
  } else if(3 < mark && mark <= 7){
    print("Pass");
  } else if ( 7 < mark && mark < 9){
    print("Good");
  } else if( 9 <= mark && mark <=10){
    print("Very good");
  }

  int day = 3;
  switch (day) {
    case 1:
      print("Monday");
      break;
    case 2:
      print("Tuesday");
      break;
    case 3:
      print("Wednesday");
      break;
    case 4:
      print("Thursday");
      break;
    case 5:
      print("Friday");
      break;
    case 6:
      print("Saturday");
      break;
    case 7:
      print("Sunday");
      break;
    default:
      print("Invalid day (must be 1..7)");
  }


  List<String> cars = ["Lamborgini, Ferrari, Buggati, Misumisi"];

  for(int i =0; i < cars.length; i++){
    print("i = $i -> $cars[i]");
  }

  cars.forEach((car){
    print("Car: $car");
  });

  int sum(int a, int b){
    return a + b;
  }

  print("Sum: ${sum(1,2)}");

  int sum2(int a, int b) => a + b;
  print("Sum2: ${sum2(4,5)}");


}