import 'package:c6_elevate_clean_arch/core/di/di.dart';
import 'package:c6_elevate_clean_arch/core/network/api_results.dart';
import 'package:c6_elevate_clean_arch/core/network/app_error.dart';
import 'package:c6_elevate_clean_arch/domain/entities/banner_entity.dart';
import 'package:c6_elevate_clean_arch/domain/entities/category_entity.dart';
import 'package:c6_elevate_clean_arch/domain/repo/home_repo.dart';
import 'package:c6_elevate_clean_arch/domain/use_case/get_banners_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'get_banners_use_case_test.mocks.dart';
@GenerateMocks([HomeRepo])
void main() {

  late MockHomeRepo homeRepo ;
  late GetBannersUseCase getBannersUseCase;

  setUpAll((){
    homeRepo = MockHomeRepo();
    getIt.registerFactory<HomeRepo>(()=> homeRepo);
    getIt.registerFactory<GetBannersUseCase>(()=> GetBannersUseCase(getIt()));
  });

  setUp((){
    getBannersUseCase = getIt();
  });

  test("test get banners use case success state", ()async{

    provideDummy<ApiResults<List<BannerEntity>>>(Success([]));
    when(homeRepo.getBanners()).thenAnswer((_)async=> Success([]));

    var response = await getBannersUseCase.call();

    expect(response, isA<Success<List<BannerEntity>>>());
  });

  test("test get banners use case failure state", ()async{

    provideDummy<ApiResults<List<BannerEntity>>>(Failure("" , IgnoreAppError()));
    when(homeRepo.getBanners()).thenAnswer((_)async=> Failure("" , IgnoreAppError()));

    var response = await getBannersUseCase.call();

    expect(response, isA<Failure<List<BannerEntity>>>());
  });
}