
class DataCache {
  static final Map<String, List<int>> _cache = {};

  // 메모리 누수 예: 캐시가 무한히 증가
  static void store(String key, List<int> data) {
    _cache[key] = data;
  }

  // 올바른 구현: 크기 제한 추가
  static void storeWithLimit(String key, List<int> data, {int maxSize = 100}) {
    if (_cache.length >= maxSize) {
      _cache.remove(_cache.keys.first);
    }
    _cache[key] = data;
  }
}

void main() async {
  // 메모리 누수 시뮬레이션
  for (var i = 0; i < 1000; i++) {
    DataCache.store('key_$i', List.generate(10000, (j) => j));
    await Future.delayed(Duration.zero);
  }
  print('완료');
}
