import 'dart:collection';
class MyIterator extends Iterator<int> {
  bool moveNext() => true;
  int get current => 3;
}
class MyIterable<T> extends Iterable<T> {
  MyIterable(this.iterator);
  final Iterator<T> iterator;
}
class MyMap with MapMixin<int, int> {
  final MyIterable<int> keys = MyIterable(MyIterator());
  operator [](Object k) => k;
  operator []=(int k, int v) {}
  void clear() {}
  int remove(Object v) => v;
}

typedef Test<T> = T Function();
void main(){
  print(MyMap());
  dym2Str(0);
}

String dym2Str(dynamic m) {
print(MyIterable(List.generate(199, (int _) {
  return _-100;
}).iterator));
  switch(m.runtimeType) {
    case List:
      for(dynamic mi in m) {}
      break;
    default:
      return m.toString();
  }
}