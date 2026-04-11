import 'package:eazifly/presentation/controller/improvement/improvement_cubit.dart';
import 'package:eazifly/presentation/controller/improvement/improvement_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late ImprovementCubit sut;

  setUp(() {
    sut = ImprovementCubit();
  });

  tearDown(() {
    sut.close();
  });

  group('ImprovementCubit Initial State', () {
    test('should have correct initial values', () {
      expect(sut.state, isA<ImprovementInitial>());
      expect(sut.searchCategoryIndex, 0);
      expect(sut.isAllChecked, false);
      expect(sut.checked, isEmpty);
      expect(sut.checkedBoxList.length, 3);
      expect(sut.improvmentBodies.length, 2);
    });
  });

  group('changeSearchCategoryIndex', () {
    test('should change searchCategoryIndex and emit state', () {
      sut.changeSearchCategoryIndex(1);
      expect(sut.searchCategoryIndex, 1);
      expect(sut.state, isA<ChangeCategoryIndexState>());
    });
  });

  group('changeAllCheckedValue', () {
    test('should toggle isAllChecked', () {
      expect(sut.isAllChecked, false);
      sut.changeAllCheckedValue();
      expect(sut.isAllChecked, true);
      expect(sut.state, isA<ChangeIsAllCheckedState>());

      sut.changeAllCheckedValue();
      expect(sut.isAllChecked, false);
    });
  });

  group('changeCheckBoxVal', () {
    test('should toggle checked value at index', () {
      sut.checked = [false, false, false];
      expect(sut.checked[0], false);
      sut.changeCheckBoxVal(0);
      expect(sut.checked[0], true);
      expect(sut.state, isA<CheckBoxValState>());
    });
  });
}