import 'dart:isolate';

// Isolate에서 실행할 함수 (최상위 함수 또는 static 메서드여야 함)
Future<int> computeInIsolate(int n) {
  return Isolate.run(() => _heavyComputation(n));
}

int _heavyComputation(int n) {
  var result = 0;
  for (var i = 0; i < n; i++) {
    result += i;
  }
  return result;
}

void main() async {
  print('메인 Isolate에서 시작');

  // Isolate.run으로 간단하게 비동기 실행
  final futures = List.generate(4, (i) => computeInIsolate(10000000 * (i + 1)));
  final results = await Future.wait(futures);

  for (var i = 0; i < results.length; i++) {
    print('작업 $i 결과: ${results[i]}');
  }

  print('완료');
}
