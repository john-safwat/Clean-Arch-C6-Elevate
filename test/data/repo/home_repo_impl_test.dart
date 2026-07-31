import 'dart:async';

import 'package:c6_elevate_clean_arch/core/di/di.dart';
import 'package:c6_elevate_clean_arch/core/network/api_results.dart';
import 'package:c6_elevate_clean_arch/data/api/commerce_api_client.dart';
import 'package:c6_elevate_clean_arch/data/datasource/contract/commerce_local_datasource.dart';
import 'package:c6_elevate_clean_arch/data/mapper/commerce_mapper.dart';
import 'package:c6_elevate_clean_arch/data/models/banners_response.dart';
import 'package:c6_elevate_clean_arch/data/models/categories_response.dart';
import 'package:c6_elevate_clean_arch/data/repo/home_repo_impl.dart';
import 'package:c6_elevate_clean_arch/domain/entities/banner_entity.dart';
import 'package:c6_elevate_clean_arch/domain/entities/category_entity.dart';
import 'package:c6_elevate_clean_arch/domain/repo/home_repo.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'home_repo_impl_test.mocks.dart';

@GenerateMocks([CommerceLocalDatasource, CommerceApiClient, CommerceMapper])
void main() {
  late MockCommerceApiClient apiClient;
  late MockCommerceLocalDatasource localDatasource;
  late MockCommerceMapper commerceMapper;
  late HomeRepo homeRepo;
  setUpAll(() {
    apiClient = MockCommerceApiClient();
    localDatasource = MockCommerceLocalDatasource();
    commerceMapper = MockCommerceMapper();
    getIt.registerSingleton<CommerceApiClient>(apiClient);
    getIt.registerFactory<CommerceLocalDatasource>(() => localDatasource);
    getIt.registerFactory<CommerceMapper>(() => commerceMapper);
    getIt.registerFactory<HomeRepo>(
      () => HomeRepoImpl(getIt(), getIt(), getIt()),
    );
    homeRepo = getIt();
  });

  group("Test Get Banner Function", () {
    test("Verify Get Banners called Correctly", () {
      when(
        localDatasource.getBanners(),
      ).thenAnswer((_) async => BannersResponse());
      when(
        commerceMapper.mapBannersResponseListToBannersEntityList(any),
      ).thenAnswer((_) => <BannerEntity>[]);
      homeRepo.getBanners();
      verify(localDatasource.getBanners());
    });

    test("Get Banners Correctly", () async {
      when(
        localDatasource.getBanners(),
      ).thenAnswer((_) async => BannersResponse());
      when(
        commerceMapper.mapBannersResponseListToBannersEntityList(any),
      ).thenAnswer((_) => <BannerEntity>[]);
      var response = await homeRepo.getBanners();
      verify(localDatasource.getBanners());
      expect(response, isA<Success<List<BannerEntity>>>());
    });

    test("Get Banners Correctly", () async {
      var responseList = List.filled(
        5,
        BannerEntity(
          image: '',
          title: '',
          slogan: '',
          alignment: Alignment.center,
          buttonBackGroundColor: Colors.black,
          buttonForGroundColor: Colors.black,
        ),
      );

      when(
        localDatasource.getBanners(),
      ).thenAnswer((_) async => BannersResponse());
      when(
        commerceMapper.mapBannersResponseListToBannersEntityList(any),
      ).thenAnswer((_) => responseList);
      var response = await homeRepo.getBanners();
      verify(localDatasource.getBanners());
      expect(response.data?.length, 5);
      // expect(response.data, responseList);
    });
  });
  group("Test Get Categories Function", () {
    test("Verify Get Categories called Correctly", () {
      when(apiClient.getCategories(),).thenAnswer((_) async => CategoriesResponse());
      when(commerceMapper.mapCategoryResponseListToCategoryEntityList(any),).thenAnswer((_) => []);
      homeRepo.getCategories();
      verify(apiClient.getCategories());
    });

    test("Verify Get Categories called Correctly", () async{
      when(apiClient.getCategories(),).thenAnswer((_) async => CategoriesResponse());
      when(commerceMapper.mapCategoryResponseListToCategoryEntityList(any),).thenAnswer((_) => []);
      var response = await homeRepo.getCategories();
      expect(response, isA<Success<List<CategoryEntity>>>());
    });

    test("Verify Get Categories called Correctly", () async{
      when(apiClient.getCategories(),).thenThrow(TimeoutException(""));
      when(commerceMapper.mapCategoryResponseListToCategoryEntityList(any),).thenAnswer((_) => []);
      var response = await homeRepo.getCategories();
      expect(response, isA<Failure<List<CategoryEntity>>>());
    });


  });
  group("Test Get Products Function", () {});
}
