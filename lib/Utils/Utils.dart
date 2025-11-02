import 'dart:math';

class Utils {
  static int traerNumeroRandom (int numeroMinimo, int numeroMaximo){
    int numRandom = -1;
    Random random = Random();
    do{
      numRandom = random.nextInt(numeroMaximo)+1;
    }while(numRandom < numeroMinimo || numRandom > numeroMaximo);
    return numRandom;
  }
}