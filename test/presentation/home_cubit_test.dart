import 'package:c6_elevate_clean_arch/core/base/resources.dart';
import 'package:c6_elevate_clean_arch/core/di/di.dart';
import 'package:c6_elevate_clean_arch/core/network/api_results.dart';
import 'package:c6_elevate_clean_arch/domain/entities/banner_entity.dart';
import 'package:c6_elevate_clean_arch/domain/entities/category_entity.dart';
import 'package:c6_elevate_clean_arch/domain/use_case/get_banners_use_case.dart';
import 'package:c6_elevate_clean_arch/domain/use_case/get_categories_use_case.dart';
import 'package:c6_elevate_clean_arch/presentation/home_cubit.dart';
import 'package:c6_elevate_clean_arch/presentation/home_events.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'home_cubit_test.mocks.dart';

@GenerateMocks([GetCategoriesUseCase, GetBannersUseCase])
void main() {

  late MockGetCategoriesUseCase getCategoriesUseCase;
  late MockGetBannersUseCase getBannersUseCase;
  late HomeBloc homeBloc;

  setUpAll((){
    getBannersUseCase = MockGetBannersUseCase();
    getCategoriesUseCase = MockGetCategoriesUseCase();

    getIt.registerFactory<GetCategoriesUseCase>(()=> getCategoriesUseCase);
    getIt.registerFactory<GetBannersUseCase>(()=> getBannersUseCase);
    getIt.registerFactory<HomeBloc>(()=> HomeBloc(getIt() , getIt()));

  });

  group("This is testing group for load data event", () {
    // banners success , categories success
    // banners success , categories failure
    // banners failure , categories success
    // banners failure , categories failure

    setUp((){
      homeBloc = getIt();
    });

    test("description", ()async {
      // arrange
      expect(homeBloc.state.banners.status, Status.init);
      expect(homeBloc.state.categories.status, Status.init);
      provideDummy<ApiResults<List<BannerEntity>>>(Success([]));
      when(getBannersUseCase.call()).thenAnswer((_) async => Success([]));
      provideDummy<ApiResults<List<CategoryEntity>>>(Success([]));
      when(getCategoriesUseCase.call()).thenAnswer((_) async => Success([]));

      // act
      await homeBloc.doIntent(LoadData());

      // assert
      expect(homeBloc.state.banners.status, Status.success);
      expect(homeBloc.state.categories.status, Status.success);
    });

  });
}
