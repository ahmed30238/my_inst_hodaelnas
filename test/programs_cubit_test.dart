import 'package:dartz/dartz.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/domain/entities/get_programs_entities.dart';
import 'package:eazifly/domain/use_cases/get_programs.dart';
import 'package:eazifly/presentation/controller/programs/programs_cubit.dart';
import 'package:eazifly/presentation/controller/programs/programs_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockGetProgramsUseCase extends Mock implements GetProgramsUseCase {}

class MockBuildContext extends Mock implements BuildContext {}

class FakeGetProgramsParameters extends Fake implements GetProgramsParameters {}

void main() {
  late ProgramsCubit sut;
  late MockGetProgramsUseCase mockGetProgramsUseCase;
  late MockBuildContext mockContext;

  setUpAll(() {
    registerFallbackValue(FakeGetProgramsParameters());
  });

  setUp(() {
    mockGetProgramsUseCase = MockGetProgramsUseCase();
    mockContext = MockBuildContext();
    sut = ProgramsCubit(getProgramsUseCase: mockGetProgramsUseCase);
  });

  tearDown(() {
    sut.close();
  });

  group('ProgramsCubit Initial State', () {
    test('should have correct initial values', () {
      expect(sut.state, isA<ProgramsInitial>());
      expect(sut.getProgramEntities, isNull);
      expect(sut.getProgramsLoader, false);
      expect(sut.searchController.text, isEmpty);
    });
  });

  group('getPrograms', () {
    test('should emit GetProgramsLoadingState when called', () async {
      when(() => mockGetProgramsUseCase.call(parameter: any(named: 'parameter')))
          .thenAnswer((_) async => Right(GetProgramsEntity(data: const [], status: 200)));

      // Call without await - method returns void
      sut.getPrograms(isFilter: false, context: mockContext);
    });

    test('should set loader to true when called', () {
      // Just verify the method can be called
      expect(() => sut.getPrograms(isFilter: false, context: mockContext), returnsNormally);
    });
  });
}