import 'package:c6_elevate_clean_arch/core/di/di.dart';
import 'package:c6_elevate_clean_arch/core/utils/decoder.dart';
import 'package:c6_elevate_clean_arch/data/datasource/contract/commerce_local_datasource.dart';
import 'package:c6_elevate_clean_arch/data/datasource/impl/commerce_local_datasource_impl.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'commerce_local_datasource_impl_test.mocks.dart';

@GenerateMocks([AssetBundle , Decoder])
void main() {

  late CommerceLocalDatasource localDatasource;
  late MockAssetBundle assetBundle;
  late MockDecoder jsonCodec;
  Map<String , dynamic> data = {
    "banners" : [
      {
        "image":"assets/images/advertisement_1.png",
        "title" : "Up To \n25% Off",
        "categoryName" : "For all Headphones \n& AirPods",
        "alignment":"end",
        "buttonBackGroundColor" : 4278206850,
        "buttonForGroundColor" : 4294967295
      },
      {
        "image":"assets/images/advertisement_2.png",
        "title" : "Up To \n40% Off",
        "categoryName" : "For all Makeup\n& Skincare",
        "alignment":"start",
        "buttonBackGroundColor" : 4278206850,
        "buttonForGroundColor" : 4294967295
      },
      {
        "image":"assets/images/advertisement_3.png",
        "title" : "Up To \n40% Off",
        "categoryName" : "For Laptops\n& Mobiles",
        "alignment":"end",
        "buttonBackGroundColor" : 4294967295,
        "buttonForGroundColor" : 4278206850
      }

    ]
  };
  setUpAll(() {
    assetBundle = MockAssetBundle();
    jsonCodec = MockDecoder();
    getIt.registerFactory<AssetBundle>(() => assetBundle);
    getIt.registerFactory<Decoder>(() => jsonCodec);
    getIt.registerFactory<CommerceLocalDatasource>(
      () => CommerceLocalDatasourceImpl(getIt() , getIt() ),
    );
    localDatasource = getIt<CommerceLocalDatasource>();
  });
  group("Testing Load Banners Function", () {

    test("Calling read banners function with fail response", () async {
      when(assetBundle.loadString(any)).thenAnswer((_) async => "{}");
      when(jsonCodec.decode(any)).thenAnswer((_)=> {});
      var response = await localDatasource.getBanners();
      expect(response.banners, isNull);
    });

    test("Calling read banners function with success response", () async {
      String result = '{"banners": [{"image": "assets/images/advertisement_1.png", "title": "Up To Off", "categoryName": "For all Headphones & AirPods", "alignment": "end", "buttonBackGroundColor": 4278206850, "buttonForGroundColor": 4294967295}]}';
      when(assetBundle.loadString(any)).thenAnswer((_) async => result);
      when(jsonCodec.decode(any)).thenAnswer((_)=> data);
      var response = await localDatasource.getBanners();
      expect(response.banners, isNotEmpty);
      expect(response.banners?.length, 3);
    });

    test("Calling read banners function with success response to make sure decoding is correct", () async {
      when(assetBundle.loadString(any)).thenAnswer((_) async => "");
      when(jsonCodec.decode(any)).thenAnswer((_)=> data);
      var response = await localDatasource.getBanners();
      expect(response.banners, isNotEmpty);
      expect(response.banners?.length, 3);
    });
  });
}
