abstract class IStorage {
  Future<void> save<T>(String key, T value);
  T? read<T>(String key);
  Future<void> remove(String key);
  Future<void> removeItem(String key, bool Function(dynamic) item);
}
