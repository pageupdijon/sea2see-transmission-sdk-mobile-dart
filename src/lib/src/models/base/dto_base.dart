abstract class DtoBase<T> implements IJSonParseable, IParseableFromJson<T> {}

abstract class IJSonParseable {
  Map<String, dynamic> toJson();
}

abstract class IParseableFromJson<T> {
  T fromJson(Map<String, dynamic> json);
}
