import 'dart:math';

void main() {
  // CPU를 집중적으로 사용하는 코드
  final result = computeExpensive();
  print('결과: $result');
}

double computeExpensive() {
  var sum = 0.0;
  for (var i = 0; i < 10000000; i++) {
    sum += sqrt(i.toDouble());
  }
  return sum;
}
