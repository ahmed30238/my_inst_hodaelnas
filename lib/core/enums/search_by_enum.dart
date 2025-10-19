enum SearchByEnum { phone, name }

extension SearchByExtension on SearchByEnum {
  String get title => switch (this) {
    SearchByEnum.phone => 'رقم التليفون',
    SearchByEnum.name => "الاسم",
  };

  String get requestValue => switch (this) {
    SearchByEnum.phone => "phone",
    SearchByEnum.name => "name",
  };
}
